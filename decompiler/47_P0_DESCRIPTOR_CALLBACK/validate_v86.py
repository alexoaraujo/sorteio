#!/usr/bin/env python3
"""Revision 86: recover the direct caller and first stack argument for 6605B67C."""
import argparse
import json
import pathlib

import validate_v85 as v85

base = v85.base
v37 = v85.v37
ENTRY = 0x6605B67C


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()
    v85.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v85.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    sites = base.raw_call_xrefs(image, [ENTRY]).get(base.hx(ENTRY), [])
    candidates = report["four_register_owner_hypothesis_v85"]["candidates"]
    caller_paths = []
    for site_text in sites:
        site = int(site_text, 16)
        nearby = []
        for candidate in candidates:
            start = int(candidate["entry"], 16)
            if start >= site or site - start > 0x10000:
                continue
            cfg = v37.bounded_cfg_listing(
                image, start, site + 5, stop_at=site, instruction_budget=4096
            )
            if cfg["reached_stop"]:
                nearby.append({
                    "caller_entry_candidate": base.hx(start),
                    "cfg_instruction_count": cfg["instruction_count"],
                    "cfg_tail": cfg["instructions"][-48:],
                })

        caller_contexts = []
        for owner in nearby:
            owner_entry = int(owner["caller_entry_candidate"], 16)
            context = v37.linear_listing(image, owner_entry, site + 5)
            callsite_rows = [
                row for row in context if int(row["va"], 16) >= site - 0x20
            ]
            preceding_pushes = [
                row for row in callsite_rows
                if int(row["va"], 16) < site and row["mnemonic"] == "push"
            ]
            caller_contexts.append({
                "caller_entry": base.hx(owner_entry),
                "last_0x20_bytes_instructions": callsite_rows,
                "pushes_in_callsite_window": preceding_pushes,
                "candidate_first_argument": preceding_pushes[-1] if preceding_pushes else None,
            })
        caller_paths.append({
            "callsite": base.hx(site),
            "target": base.hx(ENTRY),
            "caller_entry_candidates_reaching_callsite": nearby,
            "caller_contexts": caller_contexts,
        })

    report["direct_caller_and_first_argument_v86"] = {
        "callee_entry": base.hx(ENTRY),
        "callee_entry_bytes": [
            "6605B67C: 53 PUSH EBX",
            "6605B67D: 55 PUSH EBP",
            "6605B67E: 56 PUSH ESI",
            "6605B67F: 57 PUSH EDI",
            "6605B680: 8B 7C 24 14 MOV EDI,[ESP+14h]",
        ],
        "direct_call_xrefs": sites,
        "caller_contexts": caller_paths,
        "conclusion": (
            "The callee entry and stack offset are proven by bytes and a bounded CFG. "
            "The caller's actual first argument is promoted only after its callsite "
            "and the reaching stack-push sequence are reviewed; the nearest PUSH in "
            "the linear window is a candidate, not a complete dataflow proof."
        ),
        "scope": (
            "Static PE-only analysis. No original executable or DLL is run. This "
            "report does not infer the semantic identity of the receiver."
        ),
    }
    (out / "report_v86.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    print("P0_DIRECT_CALLER_FIRST_ARGUMENT_V86 " + json.dumps(
        report["direct_caller_and_first_argument_v86"], sort_keys=True
    ))
    print("P0_REPORT_V86 " + str(out / "report_v86.json"))


if __name__ == "__main__":
    main()
