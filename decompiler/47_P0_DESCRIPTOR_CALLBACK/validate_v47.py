#!/usr/bin/env python3
"""Revision 47: census references and receiver layout for the Invoke implementation."""
import argparse
import json
import pathlib

import validate_v46 as v46

v45 = v46.v45
v44 = v45.v44
v43 = v44.v43
v42 = v43.v42
v41 = v42.v41
v40 = v41.v40
v39 = v40.v39
v37 = v39.v37
base = v39.base


def contexts(image, refs):
    result = []
    for site in refs:
        address = int(site, 16)
        start = max(0x66000000, address - 8)
        result.append({
            "site": site,
            "bytes": image.read_raw(start, 20).hex(),
            "window_start": base.hx(start),
        })
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v46.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v46.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    invoke_entry = 0x660675C2
    wrapper_entry = 0x6606796A
    invoke_refs = base.raw_refs(image, invoke_entry)
    wrapper_refs = base.raw_refs(image, wrapper_entry)
    invoke_calls = base.raw_call_xrefs(image, [invoke_entry]).get(base.hx(invoke_entry), [])
    wrapper_calls = base.raw_call_xrefs(image, [wrapper_entry]).get(base.hx(wrapper_entry), [])

    caller_cfg = report["dispatch_wrapper_signature_audit"]
    report["invoke_receiver_reference_audit"] = {
        "invoke_entry": base.hx(invoke_entry),
        "invoke_direct_call_xrefs": invoke_calls,
        "invoke_absolute_reference_sites": invoke_refs,
        "invoke_reference_contexts": contexts(image, invoke_refs),
        "wrapper_entry": base.hx(wrapper_entry),
        "wrapper_direct_call_xrefs": wrapper_calls,
        "wrapper_absolute_reference_sites": wrapper_refs,
        "wrapper_reference_contexts": contexts(image, wrapper_refs),
        "receiver_adjustment": {
            "entry": "660675C2",
            "this_load": "660675C8 MOV EAX,[EBP+8]",
            "base_adjustment": "660675D0 LEA EBX,[EAX-84h]",
            "observed_fields": [
                "base+34h (loaded into [EBP-4])",
                "base+22h (bit 3 tested)",
                "subobject+0Ch/+04h/+08h via ESI=[EBP+10h] in the earlier branch",
            ],
            "scope": "Field/adjustment observations only; no class name or ownership semantics assigned.",
        },
        "dispatch_gate": report["progid_dispatch_gate_audit"],
        "scope": (
            "Static direct-call and absolute-reference census. This does not prove "
            "the runtime class of the receiver or identify the semantic name of DISPID 7."
        ),
    }
    (out / "report_v47.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_INVOKE_RECEIVER_REFERENCE_V47 " + json.dumps(
        report["invoke_receiver_reference_audit"], sort_keys=True
    ))
    print("P0_REPORT_V47 " + str(out / "report_v47.json"))


if __name__ == "__main__":
    main()
