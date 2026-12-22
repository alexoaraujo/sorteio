#!/usr/bin/env python3
"""Revision 67: inspect nested initializers that may populate object+A0h."""
import argparse
import json
import pathlib

import validate_v66 as v66

v65 = v66.v65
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


def audit(image, address, span=0x300):
    entry = int(address, 16)
    end = min(entry+span,0x660FFFFF)
    cfg = v37.bounded_cfg_listing(image,entry,end,instruction_budget=1536)
    hits = [
        row for row in cfg["instructions"]
        if any(token in row["op_str"] for token in ("0xa0","0x28","0x74","0x148"))
    ]
    writes = [
        row for row in hits
        if row["mnemonic"].startswith(("mov","stos","xchg","or","and"))
        and "[" in row["op_str"].split(",")[0]
    ]
    return {
        "entry": address,
        "linear_listing": v37.linear_listing(image,entry,end),
        "cfg": cfg,
        "direct_call_xrefs": base.raw_call_xrefs(image,[entry]).get(base.hx(entry),[]),
        "field_hits": hits,
        "possible_writes": writes,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v66.main()
    out = args.out.resolve()
    report = json.loads((out/"report_v66.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    targets = [
        "66009AF7", "66009D59", "6605A060", "6605A1CF",
        "6605A34C", "66005887", "6600964D",
    ]
    audits = {target:audit(image,target) for target in targets}
    report["nested_object_a0_initializers_v67"] = {
        "helpers": audits,
        "scope": (
            "Static, RET-terminated helper analysis. Candidate writes are "
            "reported for manual verification; no object type is inferred "
            "from an offset alone."
        ),
    }
    (out/"report_v67.json").write_text(
        json.dumps(report,indent=2,sort_keys=True)+"\n",encoding="utf-8"
    )
    print("P0_NESTED_A0_INITIALIZERS_V67 "+json.dumps(
        report["nested_object_a0_initializers_v67"],sort_keys=True
    ))
    print("P0_REPORT_V67 "+str(out/"report_v67.json"))


if __name__ == "__main__":
    main()
