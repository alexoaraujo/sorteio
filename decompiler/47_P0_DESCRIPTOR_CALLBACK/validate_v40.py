#!/usr/bin/env python3
"""Revision 40: identify the COM dispatch source of the ProgID BSTR.

Builds on v39. The audit is static, byte-asserted, and bounded; it does not
execute the target or inspect any license-key BSTR.
"""
import argparse
import json
import pathlib

import validate_v39 as v39

v38 = v39.v38
v37 = v39.v37
base = v39.base


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v39.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v39.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    imports = {
        "66001A10": base.import_at(image, 0x66001A10),
        "660019DC": base.import_at(image, 0x660019DC),
        "660019E0": base.import_at(image, 0x660019E0),
        "66001224": base.import_at(image, 0x66001224),
        "660019D4": base.import_at(image, 0x660019D4),
    }
    # Exact argument-push sequences for DispGetParam at three DISPIDs/indices.
    expected_calls = {
        "660679AC": "ff75108b3d101a00668d45e4506a086a0053ffd7",
        "660679C6": "ff75108d45d4506a086a0153ffd7",
        "660679E4": "ff75108d45c4506a096a0253ffd7",
    }
    for site, encoding in expected_calls.items():
        assert image.read_raw(int(site, 16), len(bytes.fromhex(encoding))) == bytes.fromhex(encoding)

    caller_cfg = report["progid_argument_handoff_audit"]["caller_frame_candidates"]["nearest_reaching_candidates"][0]["cfg"]
    listing = caller_cfg["instructions"]
    local_refs = [
        row for row in listing
        if any(token in row["op_str"] for token in (
            "ebp - 0x14", "ebp - 0x24", "ebp - 0x1c",
            "ebp - 0x2c", "ebp - 0x3c",
        ))
    ]
    caller = report["progid_argument_handoff_audit"]["caller_handoff_66067B6A_to_66067B7E"]
    helper = report["progid_argument_handoff_audit"]["helper_66071147"]["listing"]

    report["progid_dispatch_source_audit"] = {
        "iat_imports": {
            address: list(value) if value else None for address, value in imports.items()
        },
        "dispatch_wrapper_entry": "6606796A",
        "dispatch_wrapper_cfg": caller_cfg,
        "dispatch_wrapper_instruction_listing": listing,
        "local_variant_field_refs": local_refs,
        "disp_get_param_call_contracts": {
            "660679AC": {
                "bytes": expected_calls["660679AC"],
                "stack_order": [
                    "arg5 = [EBP+10h] (UINT *puArgErr)",
                    "arg4 = &[EBP-1Ch] (VARIANT output)",
                    "arg3 = 8 (VT_BSTR)",
                    "arg2 = 0 (DISPPARAMS argument index)",
                    "arg1 = EBX = [EBP+8] (DISPPARAMS*)",
                ],
                "variant_bstr_union": "[EBP-14h] = ([EBP-1Ch] + 8)",
            },
            "660679C6": {
                "bytes": expected_calls["660679C6"],
                "stack_order": [
                    "arg5 = [EBP+10h] (UINT *puArgErr)",
                    "arg4 = &[EBP-2Ch] (VARIANT output)",
                    "arg3 = 8 (VT_BSTR)",
                    "arg2 = 1 (DISPPARAMS argument index)",
                    "arg1 = EBX = [EBP+8] (DISPPARAMS*)",
                ],
                "variant_bstr_union": "[EBP-24h] = ([EBP-2Ch] + 8)",
            },
            "660679E4": {
                "bytes": expected_calls["660679E4"],
                "stack_order": [
                    "arg5 = [EBP+10h] (UINT *puArgErr)",
                    "arg4 = &[EBP-3Ch] (VARIANT output)",
                    "arg3 = 9 (VT_DISPATCH)",
                    "arg2 = 2 (DISPPARAMS argument index)",
                    "arg1 = EBX = [EBP+8] (DISPPARAMS*)",
                ],
                "variant_dispatch_union": "[EBP-34h] = ([EBP-3Ch] + 8)",
            },
        },
        "bstr_validation_and_forwarding": {
            "length_call": "66067AEB pushes [EBP-14h] and calls IAT 660019D4; the returned length is compared with 0x27 (39).",
            "forwarding": [
                "66067B48 loads EAX=[EBP-14h].",
                "66067B6C pushes [EBP-14h] as the first argument to 66071147.",
                "66067B70 calls 66071147; that helper returns its first argument unchanged in EAX.",
                "66067B79 pushes that EAX as arg3 to 6605AA98.",
                "6605AA98 forwards its arg3 to 6605C3AC as the input string consumed by 6607009A.",
            ],
            "caller_handoff_window": caller,
            "helper_66071147_listing": helper,
        },
        "conclusion": (
            "The observed ProgID input is sourced from DISPPARAMS argument index 0: "
            "DispGetParam requests VT_BSTR into VARIANT [EBP-1Ch], whose BSTR union "
            "field is [EBP-14h]. The wrapper checks its BSTR length and forwards the "
            "same BSTR through 66071147/6605AA98 to the ProgID-to-CLSID resolver."
        ),
        "limits": [
            "The concrete text value supplied by the external IDispatch caller is not present in this static trace.",
            "The callsite does not prove that this BSTR equals the descriptor CLSID text or a specific ProgID.",
            "The second BSTR (DISPPARAMS index 1) remains a separate input and is not conflated with the ProgID.",
            "No RequestLicKey BSTR is read or inspected.",
            "No executable or DLL is run or modified.",
        ],
    }

    (out / "report_v40.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_PROGID_DISPATCH_SOURCE_V40 " + json.dumps(
        report["progid_dispatch_source_audit"], sort_keys=True
    ))
    print("P0_REPORT_V40 " + str(out / "report_v40.json"))


if __name__ == "__main__":
    main()
