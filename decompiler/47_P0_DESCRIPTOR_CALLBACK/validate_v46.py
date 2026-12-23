#!/usr/bin/env python3
"""Revision 46: prove the DISPID/dispatch-flag gate for ProgID extraction."""
import argparse
import json
import pathlib

import validate_v45 as v45

v44 = v45.v44
v43 = v44.v43
v42 = v43.v42
v41 = v42.v41
v40 = v41.v40
v39 = v40.v39
v37 = v39.v37
base = v39.base


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v45.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v45.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    locks = {
        "dispid_load": (0x66067664, "8b450c"),
        "dispid_test": (0x66067667, "85c0"),
        "nonzero_branch": (0x66067669, "0f85b9000000"),
        "dispid_compare": (0x66067728, "83f807"),
        "dispid_skip": (0x6606772B, "7524"),
        "flags_test": (0x6606772D, "f6451801"),
        "flags_skip": (0x66067731, "7461"),
        "dispparams_load": (0x66067631, "8b751c"),
        "push_puargerr": (0x66067733, "ff7528"),
        "push_pvarresult": (0x66067739, "ff7520"),
        "push_dispparams": (0x6606773C, "56"),
        "wrapper_call": (0x6606773D, "e828020000"),
    }
    for name, (address, encoding) in locks.items():
        assert image.read_raw(address, len(bytes.fromhex(encoding))) == bytes.fromhex(encoding), name

    caller_cfg = report["dispatch_wrapper_caller_audit"]["candidate_scan"]["nearest_reaching_candidates"][0]["cfg"]
    addresses = {address for address, _ in locks.values()}
    branch_context = [row for row in caller_cfg["instructions"] if int(row["va"], 16) in addresses]

    report["progid_dispatch_gate_audit"] = {
        "dispatch_implementation": "660675C2",
        "DISPID_source": "[EBP+0Ch]",
        "DISPID_test": "66067664 MOV EAX,[EBP+0Ch]; 66067667 TEST EAX,EAX",
        "required_DISPID": 7,
        "comparison": "66067728 CMP EAX,7; JNE 66067751",
        "required_wFlags_bit": "bit 0 at [EBP+18h]",
        "flag_test": "6606772D TEST BYTE PTR [EBP+18h],1; JE 66067794",
        "flag_meaning": "DISPATCH_METHOD (0x1)",
        "wrapper_callsite": "6606773D -> 6606796A",
        "argument_forwarding": {
            "wrapper_arg1": "ESI, loaded from [EBP+1Ch] = original DISPPARAMS*",
            "wrapper_arg2": "[EBP+20h] = pVarResult",
            "wrapper_arg3": "[EBP+28h] = puArgErr",
        },
        "branch_context": branch_context,
        "conclusion": (
            "The BSTR extraction wrapper 0x6606796A is reached on the observed "
            "branch only when the outer IDispatch::Invoke DISPID equals 7 and "
            "wFlags bit 0 (DISPATCH_METHOD) is set. It receives the original "
            "DISPPARAMS* and DispGetParam extracts index 0 as VT_BSTR."
        ),
        "limits": [
            "The semantic method name associated with DISPID 7 is not resolved.",
            "The concrete BSTR text is not present in the static PE evidence.",
            "No equivalence with the startup descriptor CLSID or child+74h object is inferred.",
            "No license-key BSTR is read or reconstructed.",
        ],
        "scope": "Byte-asserted branch conditions and bounded intraprocedural CFG only.",
    }
    (out / "report_v46.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_PROGID_DISPATCH_GATE_V46 " + json.dumps(
        report["progid_dispatch_gate_audit"], sort_keys=True
    ))
    print("P0_REPORT_V46 " + str(out / "report_v46.json"))


if __name__ == "__main__":
    main()
