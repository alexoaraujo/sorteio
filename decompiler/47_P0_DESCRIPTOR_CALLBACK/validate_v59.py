#!/usr/bin/env python3
"""Revision 59: inspect direct callers of 66068595 and widen caller recovery."""
import argparse
import json
import pathlib

import validate_v58 as v58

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


def prologues(image, low, high):
    raw = image.read_raw(low, high - low)
    needle = bytes.fromhex("558bec")
    found = []
    pos = 0
    while True:
        pos = raw.find(needle, pos)
        if pos < 0:
            break
        found.append(base.hx(low + pos))
        pos += 1
    return found


def recover_site(image, site_text, span=0x1000):
    site = int(site_text, 16)
    low = max(0x66000000, site - span)
    candidates = prologues(image, low, site)
    reaching = []
    for candidate in candidates:
        cfg = v37.bounded_cfg_listing(
            image, int(candidate, 16), site + 0x10,
            stop_at=site, instruction_budget=2048,
        )
        if cfg["reached_stop"]:
            tail = [
                row for row in cfg["instructions"]
                if site - 0x50 <= int(row["va"], 16) <= site + 8
            ]
            field_hits = [
                row for row in cfg["instructions"]
                if any(token in row["op_str"] for token in (
                    "0x74", "0x58", "0x80", "0x30", "0x34",
                ))
            ]
            reaching.append({
                "entry": candidate,
                "instruction_count": cfg["instruction_count"],
                "edge_count": len(cfg["edges"]),
                "tail": tail,
                "field_hits": field_hits,
            })
    reaching.sort(key=lambda x: int(x["entry"], 16), reverse=True)
    return {
        "callsite": site_text,
        "call_bytes": image.read_raw(site, 5).hex(),
        "raw_window": image.read_raw(max(0x66000000, site-0x30), 0x40).hex(),
        "candidate_count": len(candidates),
        "reaching_candidates": reaching[:8],
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v58.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v58.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    method_callers = base.raw_call_xrefs(image, [0x66068595]).get("66068595", [])
    assert set(method_callers) == {"6606865B", "66068746", "6606877A", "660687B0"}
    method_caller_audits = [recover_site(image, site, 0x800) for site in method_callers]
    unresolved_sites = ["6604E7B3", "660647DC"]
    widened = [recover_site(image, site, 0x1000) for site in unresolved_sites]

    report["parent_method_callers_and_offset_search_v59"] = {
        "parent_method": "66068595",
        "direct_callers": method_callers,
        "method_caller_audits": method_caller_audits,
        "widened_66032156_callers": widened,
        "conclusion_scope": (
            "The report tracks call arguments and field offsets only. A matching "
            "numeric offset is not treated as an alias without proving the same base."
        ),
    }
    (out / "report_v59.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_PARENT_METHOD_CALLERS_V59 " + json.dumps(
        report["parent_method_callers_and_offset_search_v59"], sort_keys=True
    ))
    print("P0_REPORT_V59 " + str(out / "report_v59.json"))


if __name__ == "__main__":
    main()
