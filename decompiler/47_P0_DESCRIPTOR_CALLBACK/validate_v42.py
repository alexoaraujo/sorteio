#!/usr/bin/env python3
"""Revision 42: census static entry references to the dispatch wrapper."""
import argparse
import json
import pathlib

import validate_v41 as v41

v40 = v41.v40
v39 = v40.v39
v37 = v39.v37
base = v39.base


def context_bytes(image, address, before=12, after=12):
    start = max(0x66000000, address - before)
    return {
        "start": base.hx(start),
        "target": base.hx(address),
        "bytes_hex": image.read_raw(start, before + after).hex(),
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v41.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v41.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    wrapper = 0x6606796A
    direct_calls = base.raw_call_xrefs(image, [wrapper]).get(base.hx(wrapper), [])
    absolute_refs = base.raw_refs(image, wrapper)
    call_aa98 = base.raw_call_xrefs(image, [0x6605AA98]).get("6605AA98", [])
    call_helper = base.raw_call_xrefs(image, [0x66071147]).get("66071147", [])

    report["dispatch_wrapper_entry_reference_audit"] = {
        "entry": base.hx(wrapper),
        "entry_bytes": image.read_raw(wrapper, 16).hex(),
        "direct_rel32_call_xrefs": direct_calls,
        "absolute_va_reference_sites": absolute_refs,
        "absolute_reference_contexts": [
            context_bytes(image, int(site, 16), before=8, after=8)
            for site in absolute_refs
        ],
        "related_call_xrefs": {
            "6605AA98": call_aa98,
            "66071147": call_helper,
        },
        "interpretation": (
            "This is a static reference census only. Direct E8 rel32 calls and "
            "absolute VA references are enumerated separately. A zero count does "
            "not exclude indirect dispatch, runtime registration, relocation, "
            "or a reference in another module."
        ),
        "scope": (
            "No runtime invocation is simulated. The caller's DISPPARAMS content "
            "and the concrete BSTR remain unavailable from static bytes."
        ),
    }
    (out / "report_v42.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_DISPATCH_ENTRY_REFERENCE_V42 " + json.dumps(
        report["dispatch_wrapper_entry_reference_audit"], sort_keys=True
    ))
    print("P0_REPORT_V42 " + str(out / "report_v42.json"))


if __name__ == "__main__":
    main()
