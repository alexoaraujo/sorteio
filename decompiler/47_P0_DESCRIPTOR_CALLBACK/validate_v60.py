#!/usr/bin/env python3
"""Revision 60: identify the vtable slot and neighboring methods for wrapper 660687A4."""
import argparse
import json
import pathlib
import struct

import validate_v59 as v59

v58 = v59.v58
v57 = v58.v57
v56 = v57.v56
v55 = v56.v55
v54 = v55.v54
v53 = v54.v53
v52 = v53.v52
v51 = v52.v51
v50 = v51.v50
v49 = v50.v49
v48 = v49.v48
v47 = v48.v47
v46 = v47.v46
v45 = v46.v45
v44 = v45.v44
v43 = v44.v43
v42 = v43.v42
v41 = v42.v41
v40 = v41.v40
v39 = v40.v39
v37 = v39.v37
base = v39.base


def window(image, site, before=0x30, after=0x30):
    rows = []
    for address in range(site-before, site+after, 4):
        value = struct.unpack("<I", image.read_raw(address, 4))[0]
        rows.append({"cell": base.hx(address), "value": base.hx(value),
                     "runtime_va": 0x66000000 <= value < 0x66100000})
    return rows


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v59.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v59.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    entry = 0x660687A4
    refs = base.raw_refs(image, entry)
    calls = base.raw_call_xrefs(image, [entry]).get(base.hx(entry), [])
    listing = v37.linear_listing(image, entry, 0x66068880)
    cfg = v37.bounded_cfg_listing(image, entry, 0x66068880, instruction_budget=768)
    ref_windows = [
        {"site": site, "pointer_window": window(image, int(site, 16))}
        for site in refs
    ]

    report["subobject_wrapper_vtable_audit"] = {
        "wrapper_entry": base.hx(entry),
        "direct_call_xrefs": calls,
        "absolute_reference_sites": refs,
        "reference_windows": ref_windows,
        "linear_listing": listing,
        "cfg": cfg,
        "scope": (
            "The wrapper's -14h adjustment is byte-backed. Any table association "
            "is based on absolute pointer cells and adjacent entries; no class "
            "identity is inferred from a method pointer alone."
        ),
    }
    (out / "report_v60.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_SUBOBJECT_WRAPPER_VTABLE_V60 " + json.dumps(
        report["subobject_wrapper_vtable_audit"], sort_keys=True
    ))
    print("P0_REPORT_V60 " + str(out / "report_v60.json"))


if __name__ == "__main__":
    main()
