#!/usr/bin/env python3
"""Revision 88: trace direct callers of 66059C7D and their stack argument."""
import argparse
import json
import pathlib

import validate_v85 as v85
import validate_v86 as v86

base = v85.base
v37 = v85.v37
CALLER = 0x66059C7D


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    parser.add_argument("--window", type=lambda x: int(x, 0), default=0x40000)
    args = parser.parse_args()
    v86.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v86.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    sites = base.raw_call_xrefs(image, [CALLER]).get(base.hx(CALLER), [])
    low = max(0x66000000, CALLER - args.window)
    candidates = v85.stack_save_candidates(image, low, CALLER)
    candidates.sort(key=lambda item: int(item["entry"], 16), reverse=True)
    candidates = candidates[:128]
    upstream = []
    for site_text in sites:
        site = int(site_text, 16)
        owners = []
        for candidate in candidates:
            start = int(candidate["entry"], 16)
            cfg = v37.bounded_cfg_listing(
                image, start, site + 5, stop_at=site, instruction_budget=4096
            )
            if not cfg["reached_stop"]:
                continue
            listing = v37.linear_listing(image, start, site + 5)
            tail = [row for row in listing if int(row["va"], 16) >= site - 0x20]
            pushes = [
                row for row in tail
                if int(row["va"], 16) < site and row["mnemonic"] == "push"
            ]
            owners.append({
                "candidate_entry": base.hx(start),
                "cfg_instruction_count": cfg["instruction_count"],
                "callsite_context": tail,
                "pushes_before_call": pushes,
                "candidate_argument": pushes[-1] if pushes else None,
            })
        upstream.append({
            "callsite": base.hx(site),
            "target_caller_entry": base.hx(CALLER),
            "owner_candidates_reaching_callsite": owners,
        })

    report["upstream_callers_of_66059C7D_v88"] = {
        "target_function": base.hx(CALLER),
        "search_window": {"low": base.hx(low), "high_exclusive": base.hx(CALLER)},
        "direct_call_xrefs": sites,
        "upstream_callsites": upstream,
        "conclusion": (
            "Only a direct callsite with a bounded CFG from a candidate owner is "
            "accepted. The last PUSH before the call is a candidate argument; its "
            "dataflow and object identity must be reviewed separately."
        ),
        "scope": "Static PE-only analysis; no original executable or DLL is run.",
    }
    (out / "report_v88.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    print("P0_UPSTREAM_CALLERS_66059C7D_V88 " + json.dumps(
        report["upstream_callers_of_66059C7D_v88"], sort_keys=True
    ))
    print("P0_REPORT_V88 " + str(out / "report_v88.json"))


if __name__ == "__main__":
    main()
