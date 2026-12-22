#!/usr/bin/env python3
"""Revision 66: inspect base-vtable methods for initialization of object+A0h."""
import argparse
import json
import pathlib
import struct

import validate_v65 as v65

v64 = v65.v64
v63 = v64.v63
v62 = v63.v62
v61 = v62.v61
v60 = v61.v60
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

    v65.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v65.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    table = 0x6601AC20
    targets = []
    entries = []
    for slot in range(0, 0x40, 4):
        target = struct.unpack("<I", image.read_raw(table+slot,4))[0]
        entries.append({"slot": f"+{slot:02X}h", "target": base.hx(target)})
        if 0x66000000 <= target < 0x66100000 and target not in targets:
            targets.append(target)

    methods = []
    for target in targets:
        end = min(target+0x280,0x660FFFFF)
        cfg = v37.bounded_cfg_listing(image,target,end,instruction_budget=1024)
        hits = [
            row for row in cfg["instructions"]
            if any(token in row["op_str"] for token in ("0xa0","0x28","0x74","0x148"))
        ]
        methods.append({
            "target": base.hx(target),
            "direct_call_xrefs": base.raw_call_xrefs(image,[target]).get(base.hx(target),[]),
            "cfg": cfg,
            "field_hits": hits,
        })

    report["base_vtable_a0_initializer_search_v66"] = {
        "vtable_base": base.hx(table),
        "entries": entries,
        "unique_methods": len(targets),
        "methods": methods,
        "scope": (
            "Static method-body search for writes/reads of +A0h and +28h. "
            "Only RET-bounded CFG instructions are included."
        ),
    }
    (out/"report_v66.json").write_text(
        json.dumps(report,indent=2,sort_keys=True)+"\n",encoding="utf-8"
    )
    print("P0_BASE_VTABLE_A0_INITIALIZER_V66 "+json.dumps(
        report["base_vtable_a0_initializer_search_v66"],sort_keys=True
    ))
    print("P0_REPORT_V66 "+str(out/"report_v66.json"))


if __name__ == "__main__":
    main()
