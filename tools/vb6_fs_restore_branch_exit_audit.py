#!/usr/bin/env python3
"""AUD-865: bounded branch/exit inventory around a correlated FS:0 restore."""
from __future__ import annotations
import argparse
import json
import re
import sys
from pathlib import Path

LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
TARGET = re.compile(r"(?:short\s+)?(?:0x)?([0-9a-fA-F]+)\s*$", re.I)
BRANCHES = {"jmp", "ja", "jae", "jb", "jbe", "jc", "jcxz", "je", "jecxz", "jg", "jge", "jl", "jle", "jna", "jnae", "jnb", "jnbe", "jnc", "jne", "jng", "jnge", "jnl", "jnle", "jno", "jnp", "jns", "jnz", "jo", "jp", "jpe", "jpo", "js", "jz"}

def parse(source: str):
    rows = []
    for raw in source.splitlines():
        match = LINE.match(raw)
        if match:
            rows.append({"va": int(match.group(1), 16), "mnemonic": match.group(2).lower(),
                         "operands": match.group(3).strip().lower(), "raw": raw.strip()})
    return rows

def audit(source: str, start: int, end: int, restore_va: int | None = None):
    rows = [row for row in parse(source) if start <= row["va"] < end]
    fs_zero_writes = [row for row in rows if row["mnemonic"] == "mov" and
                      row["operands"].startswith("dword ptr fs:0x0,")]
    if restore_va is None and fs_zero_writes:
        restore_va = fs_zero_writes[-1]["va"]
    restore_instruction_found = any(row["va"] == restore_va for row in fs_zero_writes)
    events = []
    for row in rows:
        mnemonic = row["mnemonic"]
        if mnemonic in BRANCHES:
            match = TARGET.search(row["operands"])
            target = int(match.group(1), 16) if match else None
            relation = "unknown"
            if target is not None and restore_va is not None:
                source_side = "before" if row["va"] < restore_va else "at_or_after"
                target_side = "before" if target < restore_va else "at_or_after"
                relation = "crosses_restore_boundary" if source_side != target_side else "same_side_of_restore"
            events.append({"kind": "branch", "va": f"0x{row['va']:08X}",
                           "mnemonic": mnemonic, "target": None if target is None else f"0x{target:08X}",
                           "restore_relation": relation, "instruction": row["raw"]})
        elif mnemonic.startswith("ret"):
            immediate = row["operands"].strip()
            cleanup = int(immediate, 0) if immediate else 0
            events.append({"kind": "return", "va": f"0x{row['va']:08X}",
                           "cleanup_bytes": cleanup, "instruction": row["raw"]})
    return {
        "format": "AUD-865-bounded-fs-restore-branch-exit-inventory-v1",
        "status": "BOUNDED_FS_RESTORE_BRANCH_EXIT_INVENTORY_COMPLETED",
        "instruction_count": len(rows),
        "range": {"start": f"0x{start:X}", "end_exclusive": f"0x{end:X}"},
        "restore_va": None if restore_va is None else f"0x{restore_va:08X}",
        "fs_zero_write_count": len(fs_zero_writes),
        "restore_instruction_count": 1 if restore_instruction_found else 0,
        "restore_instruction_found": restore_instruction_found,
        "event_count": len(events),
        "events": events,
        "limitations": [
            "This is a linear, address-bounded inventory of direct branch operands and RET instructions.",
            "It does not build a control-flow graph, prove reachability, resolve indirect branches, or establish that every exit restores FS:0.",
            "A branch crossing the restore address boundary is a review candidate, not proof of a bypass.",
            "RET cleanup bytes are encoded values and do not identify source-level parameters or calling convention."
        ]
    }

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--start", required=True, type=lambda value: int(value, 0))
    parser.add_argument("--end", required=True, type=lambda value: int(value, 0))
    parser.add_argument("--restore-va", type=lambda value: int(value, 0))
    parser.add_argument("--out-json", required=True, type=Path)
    args = parser.parse_args()
    if args.end <= args.start:
        raise SystemExit("end must be greater than start")
    report = audit(sys.stdin.read(), args.start, args.end, args.restore_va)
    args.out_json.parent.mkdir(parents=True, exist_ok=True)
    args.out_json.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({key: report[key] for key in ("status", "instruction_count", "restore_va", "event_count")}, indent=2))
    if not report["instruction_count"]:
        raise SystemExit("AUD-865 found no instructions in requested range")

if __name__ == "__main__":
    main()
