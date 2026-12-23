#!/usr/bin/env python3
"""Revision 54: inspect both direct callers of the HeapAlloc object allocator."""
import argparse
import json
import pathlib

import validate_v53 as v53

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


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v53.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v53.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    allocator = 0x6600993D
    callsites = base.raw_call_xrefs(image, [allocator]).get(base.hx(allocator), [])
    assert set(callsites) == {"66009924", "6603227F"}
    audits = []
    for site_text in callsites:
        site = int(site_text, 16)
        low = max(0x66000000, site - 0x600)
        candidates = prologues(image, low, site)
        reaching = []
        for candidate in candidates:
            cfg = v37.bounded_cfg_listing(
                image, int(candidate, 16), site + 0x10,
                stop_at=site, instruction_budget=1536,
            )
            if cfg["reached_stop"]:
                tail = [
                    row for row in cfg["instructions"]
                    if site - 0x60 <= int(row["va"], 16) <= site + 8
                ]
                related = [
                    row for row in cfg["instructions"]
                    if any(token in row["op_str"] for token in (
                        "66031f20", "660327d8", "66032855",
                        "6605aa98", "6605c3ac", "6605c433",
                    ))
                ]
                reaching.append({
                    "candidate_entry": candidate,
                    "instruction_count": cfg["instruction_count"],
                    "edge_count": len(cfg["edges"]),
                    "tail": tail,
                    "related_address_operands": related,
                    "cfg": cfg,
                })
        reaching.sort(key=lambda x: int(x["candidate_entry"], 16), reverse=True)
        audits.append({
            "callsite": site_text,
            "call_bytes": image.read_raw(site, 5).hex(),
            "raw_window": image.read_raw(max(0x66000000, site-0x30), 0x40).hex(),
            "candidate_count": len(candidates),
            "reaching_candidates": reaching[:6],
        })

    report["invoke_receiver_allocator_callers_audit"] = {
        "allocator": base.hx(allocator),
        "callers": audits,
        "descriptor_related_targets": {
            "selector_table": "66031F20",
            "serialized_reader": "660327D8",
            "word_length_helper": "66032855",
            "dispatch_wrapper": "6606796A",
            "progid_resolver_caller": "6605C3AC",
            "class_factory_helper": "6605C433",
        },
        "scope": (
            "Bounded caller CFGs and byte windows only. A caller's proximity to "
            "descriptor code is not sufficient to prove that it creates the same "
            "object used by the descriptor callback."
        ),
    }
    (out / "report_v54.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_INVOKE_RECEIVER_ALLOCATOR_CALLERS_V54 " + json.dumps(
        report["invoke_receiver_allocator_callers_audit"], sort_keys=True
    ))
    print("P0_REPORT_V54 " + str(out / "report_v54.json"))


if __name__ == "__main__":
    main()
