#!/usr/bin/env python3
"""Revision 89: search broader caller prologues for direct calls to 66059C7D."""
import argparse
import json
import pathlib

import capstone as cs
import validate_v85 as v85
import validate_v86 as v86

base = v85.base
v37 = v85.v37
TARGET = 0x66059C7D
PATTERNS = {
    "push_ebp_mov_ebp_esp": bytes.fromhex("558bec"),
    "hotpatch_push_ebp": bytes.fromhex("8bff558bec"),
    "push_ebx_ebp_esi_edi": bytes.fromhex("53555657"),
    "push_esi_mov_esi_ecx": bytes.fromhex("568bf1"),
    "push_edi_esi_ebx": bytes.fromhex("575653"),
    "push_ebx_esi_edi": bytes.fromhex("535657"),
}


def pattern_candidates(image, low, high):
    found = {}
    for section in v85.v84.v83.v82.v81.v80.v79.v78.v77.v76.v75.v74.v73.v72.v71.v70.v69.executable_sections(image):
        raw = section["raw"]
        base_va = section["va"]
        for label, pattern in PATTERNS.items():
            offset = raw.find(pattern)
            while offset >= 0:
                va = base_va + offset
                if low <= va < high:
                    found.setdefault(va, set()).add(label)
                offset = raw.find(pattern, offset + 1)
    return [{"entry": va, "patterns": sorted(labels)} for va, labels in sorted(found.items(), reverse=True)]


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

    sites = base.raw_call_xrefs(image, [TARGET]).get(base.hx(TARGET), [])
    low = max(0x66000000, TARGET - args.window)
    candidates = pattern_candidates(image, low, TARGET)[:64]
    upstream = []
    for site_text in sites:
        site = int(site_text, 16)
        owners = []
        for candidate in candidates:
            start = candidate["entry"]
            if start >= site:
                continue
            cfg = v37.bounded_cfg_listing(
                image, start, site + 5, stop_at=site, instruction_budget=4096
            )
            if not cfg["reached_stop"]:
                continue
            listing = v37.linear_listing(image, start, site + 5)
            tail = [row for row in listing if int(row["va"], 16) >= site - 0x30]
            pushes = [
                row for row in tail
                if int(row["va"], 16) < site and row["mnemonic"] == "push"
            ]
            owners.append({
                "entry": base.hx(start),
                "prologue_patterns": candidate["patterns"],
                "cfg_instruction_count": cfg["instruction_count"],
                "callsite_context": tail,
                "pushes_before_call": pushes,
                "candidate_argument": pushes[-1] if pushes else None,
            })
        upstream.append({
            "callsite": base.hx(site),
            "target": base.hx(TARGET),
            "owner_candidates_reaching_callsite": owners,
            "raw_window_before_call": image.read_raw(max(low, site - 32), 37).hex(),
        })

    report["broad_upstream_callers_66059C7D_v89"] = {
        "target_function": base.hx(TARGET),
        "search_window": {"low": base.hx(low), "high_exclusive": base.hx(TARGET)},
        "prologue_candidate_count": len(candidates),
        "direct_call_xrefs": sites,
        "upstream_callsites": upstream,
        "conclusion": (
            "Only a prologue candidate with a bounded CFG path to the direct CALL "
            "is considered a caller owner. If none reaches a callsite, the direct "
            "xref is proven but its containing function remains unresolved."
        ),
        "scope": "Static PE-only analysis; no original executable or DLL is run.",
    }
    (out / "report_v89.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    print("P0_BROAD_UPSTREAM_CALLERS_66059C7D_V89 " + json.dumps(
        report["broad_upstream_callers_66059C7D_v89"], sort_keys=True
    ))
    print("P0_REPORT_V89 " + str(out / "report_v89.json"))


if __name__ == "__main__":
    main()
