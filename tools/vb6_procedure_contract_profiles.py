#!/usr/bin/env python3
"""Build conservative six-procedure VB6 contract profiles from AUD-832/834/835."""
from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path

FIELDS = [
    "procedure_name", "listing_file", "procedure_start_va", "procedure_end_exclusive_va",
    "prologue_probe_eax", "trace_record_count", "stack_probe_count",
    "cfg_basic_blocks", "cfg_edges", "cfg_reachable_blocks", "cfg_unreachable_direct_blocks",
    "cfg_join_blocks", "cfg_stack_conflict_blocks", "indirect_vtable_calls",
    "slot_37c_calls", "slot_38c_calls", "receiver_ebp8_confirmed_calls",
    "unresolved_callsites", "target_lateid_calls", "procedure_name_status",
    "parameter_signature_status", "callee_abi_status", "evidence_scope",
]


def read(path):
    with Path(path).open(newline="", encoding="utf-8") as stream:
        return list(csv.DictReader(stream))


def build(esp_path, cfg_path, frames_path):
    esp_rows = read(esp_path)
    cfg_rows = read(cfg_path)
    frame_rows = read(frames_path)
    if len(esp_rows) != 6 or len(cfg_rows) != 6:
        raise ValueError("AUD-834 and AUD-835 must each contain exactly six procedures")
    esp = {r["procedure_name"]: r for r in esp_rows}
    cfg = {r["procedure_name"]: r for r in cfg_rows}
    if esp.keys() != cfg.keys():
        raise ValueError("AUD-834/AUD-835 procedure inventories differ")

    frames_by_proc = {}
    for row in frame_rows:
        frames_by_proc.setdefault(row["procedure_name"], []).append(row)

    output = []
    for name in sorted(esp):
        e, c = esp[name], cfg[name]
        if e["listing_file"] != c["listing_file"]:
            raise ValueError(f"listing mismatch for {name}")
        for field in ("vtable_call_count", "unresolved_call_count"):
            other = "vtable_calls" if field == "vtable_call_count" else "unknown_callsites"
            if int(e[field]) != int(c[other]):
                raise ValueError(f"{name}: AUD-834 {field} differs from AUD-835 {other}")
        proc_frames = frames_by_proc.get(name, [])
        if len(proc_frames) != int(e["vtable_call_count"]):
            raise ValueError(f"{name}: frame count differs from AUD-834 vtable call count")
        slot37c = sum(r["vtable_offset"].lower() == "0x37c" for r in proc_frames)
        slot38c = sum(r["vtable_offset"].lower() == "0x38c" for r in proc_frames)
        receiver_count = sum(r["receiver_parameter"] == "[EBP+0x8]" and r["receiver_loaded_from_ebp8"].lower() == "true" for r in proc_frames)
        if slot37c + slot38c != len(proc_frames):
            raise ValueError(f"{name}: unexpected vtable slot in caller frames")
        if receiver_count != len(proc_frames):
            raise ValueError(f"{name}: not all indirect-call receivers are confirmed")

        output.append({
            "procedure_name": name,
            "listing_file": e["listing_file"],
            "procedure_start_va": e["procedure_start"],
            "procedure_end_exclusive_va": e["procedure_end"],
            "prologue_probe_eax": e["prologue_probe_eax"],
            "trace_record_count": e["trace_record_count"],
            "stack_probe_count": e["stack_probe_count"],
            "cfg_basic_blocks": c["basic_blocks"],
            "cfg_edges": c["edges"],
            "cfg_reachable_blocks": c["reachable_blocks"],
            "cfg_unreachable_direct_blocks": c["unreachable_blocks"],
            "cfg_join_blocks": c["join_blocks"],
            "cfg_stack_conflict_blocks": c["stack_conflict_blocks"],
            "indirect_vtable_calls": e["vtable_call_count"],
            "slot_37c_calls": str(slot37c),
            "slot_38c_calls": str(slot38c),
            "receiver_ebp8_confirmed_calls": str(receiver_count),
            "unresolved_callsites": e["unresolved_call_count"],
            "target_lateid_calls": e["target_lateid_call_count"],
            "procedure_name_status": "NATIVE_BOUNDARY_AND_DECOMPILER_NAME_MAPPED",
            "parameter_signature_status": "NOT_RECOVERED_FROM_AVAILABLE_LISTING_METADATA",
            "callee_abi_status": "PARTIAL_KNOWN_HELPERS; INDIRECT_VTABLE_TARGETS_UNRESOLVED",
            "evidence_scope": "AUD-832 caller frames; AUD-834 linear ESP; AUD-835 direct CFG",
        })

    return {
        "format": "vb6-aud-837-six-procedure-contract-profiles-v1",
        "procedure_count": len(output),
        "trace_record_count": sum(int(r["trace_record_count"]) for r in output),
        "stack_probe_count": sum(int(r["stack_probe_count"]) for r in output),
        "basic_block_count": sum(int(r["cfg_basic_blocks"]) for r in output),
        "direct_edge_count": sum(int(r["cfg_edges"]) for r in output),
        "indirect_vtable_call_count": sum(int(r["indirect_vtable_calls"]) for r in output),
        "unresolved_callsite_count": sum(int(r["unresolved_callsites"]) for r in output),
        "parameter_signatures_recovered": 0,
        "rows": output,
        "limitations": [
            "Procedure labels and boundaries are mapped, but source-level parameter signatures are not recovered by these ledgers.",
            "CFG reachability covers direct edges only; an unreachable-direct block is not classified as dead code.",
            "Known helper ABI contracts are partial; indirect vtable callee identity and cleanup remain unresolved.",
            "No argument type, semantic role, or runtime call behavior is inferred from stack counts.",
        ],
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--esp-summary", required=True, type=Path)
    ap.add_argument("--cfg-summary", required=True, type=Path)
    ap.add_argument("--vtable-frames", required=True, type=Path)
    ap.add_argument("--out-dir", required=True, type=Path)
    ap.add_argument("--expected-csv", type=Path)
    args = ap.parse_args()
    result = build(args.esp_summary, args.cfg_summary, args.vtable_frames)
    args.out_dir.mkdir(parents=True, exist_ok=True)
    csv_path = args.out_dir / "AUD-837-SIX-PROCEDURE-CONTRACT-PROFILES-20261231.csv"
    json_path = args.out_dir / "AUD-837-SIX-PROCEDURE-CONTRACT-PROFILES-20261231.json"
    with csv_path.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(result["rows"])
    json_path.write_text(json.dumps({k:v for k,v in result.items() if k != "rows"}, indent=2) + "\n", encoding="utf-8")
    if args.expected_csv and read(args.expected_csv) != read(csv_path):
        raise SystemExit("generated AUD-837 CSV differs from committed ledger")
    print(json.dumps({k:v for k,v in result.items() if k != "rows"}, indent=2))


if __name__ == "__main__":
    main()
