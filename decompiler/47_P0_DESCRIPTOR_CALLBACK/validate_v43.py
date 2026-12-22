#!/usr/bin/env python3
"""Revision 43: recover the direct caller and argument setup for the dispatch wrapper."""
import argparse
import json
import pathlib

import validate_v42 as v42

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

    v42.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v42.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    callsite = 0x6606773D
    assert image.read_raw(callsite, 5) == bytes.fromhex("e828020000")
    candidates = prologues(image, 0x66066000, callsite)
    reaching = []
    for candidate in candidates:
        cfg = v37.bounded_cfg_listing(
            image, int(candidate, 16), callsite + 0x20,
            stop_at=callsite, instruction_budget=1024,
        )
        if cfg["reached_stop"]:
            tail = [
                row for row in cfg["instructions"]
                if callsite - 0x50 <= int(row["va"], 16) <= callsite + 8
            ]
            reaching.append({
                "candidate_entry": candidate,
                "instruction_count": cfg["instruction_count"],
                "edge_count": len(cfg["edges"]),
                "tail_before_dispatch_call": tail,
                "cfg": cfg,
            })

    nearest = sorted(reaching, key=lambda x: int(x["candidate_entry"], 16), reverse=True)
    report["dispatch_wrapper_caller_audit"] = {
        "dispatch_wrapper": "6606796A",
        "direct_callsite": base.hx(callsite),
        "call_bytes": image.read_raw(callsite, 5).hex(),
        "candidate_scan": {
            "range": ["66066000", base.hx(callsite)],
            "prologue_pattern": "55 8B EC",
            "candidate_count": len(candidates),
            "reaching_count": len(reaching),
            "nearest_reaching_candidates": nearest[:8],
        },
        "argument_contract_of_callee": {
            "arg1": "[EBP+8] consumed as DISPPARAMS* by DispGetParam",
            "arg2": "[EBP+0Ch] role unresolved in this wrapper",
            "arg3": "[EBP+10h] passed as UINT *puArgErr to DispGetParam",
            "callee_cleanup": "RET 0Ch",
        },
        "scope": (
            "The candidate caller is established only by byte-pattern scan plus "
            "bounded intraprocedural reachability. The stack/register values are "
            "reported as observed instructions; no semantic identity or runtime "
            "argument contents are inferred."
        ),
    }
    (out / "report_v43.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_DISPATCH_WRAPPER_CALLER_V43 " + json.dumps(
        report["dispatch_wrapper_caller_audit"], sort_keys=True
    ))
    print("P0_REPORT_V43 " + str(out / "report_v43.json"))


if __name__ == "__main__":
    main()
