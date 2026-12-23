#!/usr/bin/env python3
"""Revision 65: trace the +A0 subobject used to populate EBX+74h."""
import argparse
import json
import pathlib
import struct

import validate_v64 as v64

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
    end = min(entry + span, 0x660FFFFF)
    cfg = v37.bounded_cfg_listing(image, entry, end, instruction_budget=1024)
    return {
        "entry": address,
        "linear_listing": v37.linear_listing(image, entry, end),
        "cfg": cfg,
        "direct_call_xrefs": base.raw_call_xrefs(image, [entry]).get(base.hx(entry), []),
        "field_hits": [
            row for row in cfg["instructions"]
            if any(token in row["op_str"] for token in ("0xa0", "0x28", "0x74", "0x148"))
        ],
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v64.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v64.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    helpers = {
        "66009BD3": audit(image, "66009BD3"),
        "66009BF6": audit(image, "66009BF6"),
        "66009C70": audit(image, "66009C70"),
        "66009CF3": audit(image, "66009CF3"),
        "66009A5E": audit(image, "66009A5E", 0x180),
        "660099B4": audit(image, "660099B4", 0x180),
    }
    table = 0x6601AC20
    table_entries = []
    for slot in range(0, 0x40, 4):
        target = struct.unpack("<I", image.read_raw(table+slot,4))[0]
        table_entries.append({"slot": f"+{slot:02X}h", "cell": base.hx(table+slot), "target": base.hx(target)})

    report["dispatch_object_a0_subobject_audit"] = {
        "initialization_helpers": helpers,
        "base_vtable": {
            "address": base.hx(table),
            "reference_sites": base.raw_refs(image, table),
            "entries": table_entries,
        },
        "field_assignment_site": {
            "check": "66032385 CMP DWORD PTR [EBX+74h],0",
            "source_load": "66032382 MOV EAX,[EBP+14h]; 66032389 MOV EDI,[EAX+A0h]",
            "value_load": "66032391 MOV EAX,[EDI+28h]",
            "store": "66032394 MOV [EBX+74h],EAX",
        },
        "scope": (
            "This maps initialization paths and the base vtable of the 0x104-byte "
            "dispatch object. It does not decode or expose license BSTR content."
        ),
    }
    (out / "report_v65.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_DISPATCH_OBJECT_A0_SUBOBJECT_V65 " + json.dumps(
        report["dispatch_object_a0_subobject_audit"], sort_keys=True
    ))
    print("P0_REPORT_V65 " + str(out / "report_v65.json"))


if __name__ == "__main__":
    main()
