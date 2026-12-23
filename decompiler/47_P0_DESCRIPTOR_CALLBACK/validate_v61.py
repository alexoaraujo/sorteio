#!/usr/bin/env python3
"""Revision 61: inspect methods in the shared interface table for object-field offsets."""
import argparse
import json
import pathlib
import struct

import validate_v60 as v60

v59 = v60.v59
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


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v60.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v60.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    table = 0x6602818C
    entries = []
    targets = []
    for slot in range(0, 0x60, 4):
        target = struct.unpack("<I", image.read_raw(table + slot, 4))[0]
        entries.append({"slot": f"+{slot:02X}h", "cell": base.hx(table+slot), "target": base.hx(target)})
        if 0x66000000 <= target < 0x66100000 and target not in targets:
            targets.append(target)

    methods = []
    for target in targets:
        end = min(target + 0x180, 0x660FFFFF)
        listing = v37.linear_listing(image, target, end)
        cfg = v37.bounded_cfg_listing(image, target, end, instruction_budget=384)
        offset_hits = [
            row for row in cfg["instructions"]
            if any(token in row["op_str"] for token in (
                "0x58", "0x74", "0x80", "0x30", "0x34",
            ))
        ]
        methods.append({
            "target": base.hx(target),
            "direct_call_xrefs": base.raw_call_xrefs(image, [target]).get(base.hx(target), []),
            "absolute_pointer_refs": base.raw_refs(image, target),
            "cfg_instruction_count": cfg["instruction_count"],
            "offset_hits": offset_hits,
            "listing": listing,
        })

    report["shared_interface_method_offset_audit"] = {
        "table_base": base.hx(table),
        "table_reference_sites": base.raw_refs(image, table),
        "entries": entries,
        "unique_method_count": len(targets),
        "methods": methods,
        "offset_search_scope": ["+58h", "+74h", "+80h", "+30h", "+34h"],
        "scope": (
            "The table is a candidate shared interface table based on aligned "
            "code pointers and repeated references. Field offsets are not mapped "
            "to child objects without a proven receiver base."
        ),
    }
    (out / "report_v61.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_SHARED_INTERFACE_METHOD_OFFSETS_V61 " + json.dumps(
        report["shared_interface_method_offset_audit"], sort_keys=True
    ))
    print("P0_REPORT_V61 " + str(out / "report_v61.json"))


if __name__ == "__main__":
    main()
