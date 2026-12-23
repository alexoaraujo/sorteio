#!/usr/bin/env python3
"""Revision 58: trace the parent receiver behind EBX=[parent+30h]->[+58h]."""
import argparse
import json
import pathlib
import struct

import validate_v57 as v57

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


def pointer_window(image, site, before=0x20, after=0x20):
    start = site - before
    rows = []
    for address in range(start, site + after, 4):
        value = struct.unpack("<I", image.read_raw(address, 4))[0]
        rows.append({
            "cell": base.hx(address),
            "value": base.hx(value),
            "looks_like_runtime_va": 0x66000000 <= value < 0x66100000,
        })
    return rows


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v57.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v57.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    parent_method = 0x66068595
    refs = base.raw_refs(image, parent_method)
    direct_calls = base.raw_call_xrefs(image, [parent_method]).get(base.hx(parent_method), [])
    method_cfg = v37.bounded_cfg_listing(
        image, parent_method, 0x66068680, instruction_budget=768
    )
    method_listing = v37.linear_listing(image, parent_method, 0x66068680)
    offset_hits = [
        row for row in method_cfg["instructions"]
        if any(token in row["op_str"] for token in (
            "0x74", "0x58", "0x30", "0x34", "0xce", "0x80",
        ))
    ]
    ref_windows = [
        {"site": site, "pointer_window": pointer_window(image, int(site, 16))}
        for site in refs
    ]

    other_sites = ["6604E7B3", "660647DC"]
    other_contexts = [
        {
            "site": site,
            "bytes": image.read_raw(int(site, 16)-0x30, 0x40).hex(),
        }
        for site in other_sites
    ]

    report["parent_receiver_offset_audit"] = {
        "parent_method_candidate": base.hx(parent_method),
        "direct_call_xrefs": direct_calls,
        "absolute_pointer_reference_sites": refs,
        "reference_pointer_windows": ref_windows,
        "method_linear_listing": method_listing,
        "method_cfg": method_cfg,
        "offset_accesses": offset_hits,
        "known_parent_child_flow": [
            "66068595: EDI=ECX (parent receiver).",
            "660685C5: EAX=[EDI+30h].",
            "660685CE: ESI=[EAX+34h].",
            "660685D7: pushes [EAX+2Ch] as arg1 to 66032156.",
            "660685D4: pushes [EAX+58h] as arg2 to 66032156; this becomes EBX in 66032196.",
            "66032196: accesses [EBX+80h], where the 0x434-byte helper object is stored.",
        ],
        "other_66032156_caller_contexts": other_contexts,
        "scope": (
            "The base relation EAX=[EDI+30h] and EBX=[EAX+58h] is byte-backed. "
            "No relation to child+74h is asserted unless a matching base-pointer "
            "adjustment or field alias is found."
        ),
    }
    (out / "report_v58.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_PARENT_RECEIVER_OFFSET_V58 " + json.dumps(
        report["parent_receiver_offset_audit"], sort_keys=True
    ))
    print("P0_REPORT_V58 " + str(out / "report_v58.json"))


if __name__ == "__main__":
    main()
