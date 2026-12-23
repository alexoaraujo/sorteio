#!/usr/bin/env python3
"""Revision 44: reconcile the wrapper with the IDispatch::Invoke ABI."""
import argparse
import json
import pathlib
import uuid

import validate_v43 as v43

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

    v43.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v43.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    locks = {
        "entry_prologue": (0x660675C2, "558bec83ec14"),
        "riid_argument_load": (0x660675CD, "8b7510"),
        "iid_compare": (0x660675E7, "f3a6"),
        "dispparams_argument_load": (0x66067631, "8b751c"),
        "delegated_invoke": (0x6606771A, "ff5118"),
        "ret_cleanup": (0x6606762E, "c22400"),
        "wrapper_arg3_push": (0x6606773C, "56"),
        "wrapper_call": (0x6606773D, "e828020000"),
    }
    for name, (address, encoding) in locks.items():
        assert image.read_raw(address, len(bytes.fromhex(encoding))) == bytes.fromhex(encoding), name

    iid_bytes = image.read_raw(0x6601AB38, 16)
    iid_guid = str(uuid.UUID(bytes_le=iid_bytes)).upper()
    iid_null = "00000000-0000-0000-C000-000000000046"
    cfg = report["dispatch_wrapper_caller_audit"]["candidate_scan"]["nearest_reaching_candidates"][0]["cfg"]
    key_addresses = {
        0x660676FC, 0x66067702, 0x66067705, 0x6606770A, 0x6606770D,
        0x6606770E, 0x66067711, 0x66067714, 0x66067717, 0x66067719,
        0x6606771A, 0x66067728, 0x6606772D, 0x66067733, 0x66067736,
        0x66067739, 0x6606773C, 0x6606773D,
    }
    call_context = [row for row in cfg["instructions"] if int(row["va"], 16) in key_addresses]

    report["dispatch_wrapper_signature_audit"] = {
        "candidate_function_entry": "660675C2",
        "candidate_function_ret": "6606762E",
        "ret_cleanup_bytes": "c22400",
        "argument_layout": {
            "[EBP+08h]": "this / dispatch object pointer",
            "[EBP+0Ch]": "DISPID",
            "[EBP+10h]": "REFIID",
            "[EBP+14h]": "LCID",
            "[EBP+18h]": "wFlags",
            "[EBP+1Ch]": "DISPPARAMS*",
            "[EBP+20h]": "VARIANT* pVarResult",
            "[EBP+24h]": "EXCEPINFO*",
            "[EBP+28h]": "UINT* puArgErr",
        },
        "iid_validation": {
            "source_va": "6601AB38",
            "bytes": iid_bytes.hex(),
            "guid": iid_guid,
            "matches_IID_NULL": iid_guid == iid_null,
            "comparison": "ESI loaded from [EBP+10h], EDI loaded with 0x6601AB38, then REP CMPSB compares 16 bytes.",
        },
        "delegated_dispatch": {
            "callsite": "6606771A",
            "vtable_slot": "+18h (IDispatch::Invoke slot)",
            "callsite_context": call_context,
            "scope": "The observed call uses the IDispatch vtable slot +18h; the caller's full stack layout matches the IDispatch::Invoke ABI.",
        },
        "wrapper_callsite": {
            "callsite": "6606773D",
            "target": "6606796A",
            "push_sequence": [
                "[EBP+28h] -> wrapper arg3 = UINT* puArgErr",
                "[EBP+20h] -> wrapper arg2 = VARIANT* pVarResult",
                "ESI=[EBP+1Ch] -> wrapper arg1 = DISPPARAMS*",
            ],
            "result": "The wrapper receives the original DISPPARAMS*, pVarResult, and puArgErr from the outer IDispatch::Invoke frame.",
        },
        "corrected_disp_get_param_contract": (
            "DispGetParam's fifth parameter is UINT* puArgErr, not EXCEPINFO*. "
            "The wrapper's third argument [EBP+10h] is forwarded as puArgErr."
        ),
        "scope": (
            "ABI and static call-chain reconciliation only. No DISPPARAMS contents, "
            "ProgID text, CLSID result, or runtime COM object identity is inferred."
        ),
    }
    report["progid_dispatch_source_audit"]["conclusion"] = (
        "Confirmed static path: the IDispatch::Invoke-shaped caller forwards its "
        "original DISPPARAMS* to wrapper 6606796A. DispGetParam retrieves argument "
        "index 0 as VT_BSTR into VARIANT [EBP-1Ch]; its BSTR union [EBP-14h] is "
        "length-checked and forwarded to CLSIDFromProgIDEx, with CLSIDFromProgID "
        "as fallback. The DispGetParam fifth parameter is UINT* puArgErr."
    )

    (out / "report_v44.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_DISPATCH_INVOKE_ABI_V44 " + json.dumps(
        report["dispatch_wrapper_signature_audit"], sort_keys=True
    ))
    print("P0_REPORT_V44 " + str(out / "report_v44.json"))


if __name__ == "__main__":
    main()
