#!/usr/bin/env python3
"""AUD-866: bounded instruction-level CFG check for FS:0 restoration before RET."""
from __future__ import annotations
import argparse
import json
import re
import sys
from collections import deque
from pathlib import Path

LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
TARGET = re.compile(r"(?:short\s+)?(?:0x)?([0-9a-fA-F]+)\s*$", re.I)
CONDITIONAL = {"ja", "jae", "jb", "jbe", "jc", "jcxz", "jecxz", "je", "jg", "jge", "jl", "jle", "jna", "jnae", "jnb", "jnbe", "jnc", "jne", "jng", "jnge", "jnl", "jnle", "jno", "jnp", "jns", "jnz", "jo", "jp", "jpe", "jpo", "js", "jz", "loop", "loope", "loopne"}
UNCONDITIONAL = {"jmp"}

def parse(source: str):
    rows = []
    for raw in source.splitlines():
        match = LINE.match(raw)
        if match:
            rows.append({"va": int(match.group(1), 16), "mnemonic": match.group(2).lower(),
                         "operands": match.group(3).strip().lower(), "raw": raw.strip()})
    return sorted(rows, key=lambda row: row["va"])

def audit(source: str, start: int, end: int, restore_va: int):
    rows = [row for row in parse(source) if start <= row["va"] < end]
    by_va = {row["va"]: row for row in rows}
    addresses = [row["va"] for row in rows]
    next_va = {va: addresses[i + 1] for i, va in enumerate(addresses[:-1])}
    restore_row = by_va.get(restore_va)
    restore_found = bool(restore_row and restore_row["mnemonic"] == "mov" and
                         restore_row["operands"].startswith("dword ptr fs:0x0,"))
    unresolved = []
    reachable_returns = {}
    visited = set()
    if start in by_va:
        queue = deque([(start, False)])
    else:
        queue = deque()
        unresolved.append({"source": f"0x{start:08X}", "reason": "entry_not_decoded_inside_range"})
    while queue:
        va, restored = queue.popleft()
        state = (va, restored)
        if state in visited:
            continue
        visited.add(state)
        row = by_va[va]
        restored = restored or (va == restore_va and restore_found)
        mnemonic = row["mnemonic"]
        if mnemonic.startswith("ret"):
            reachable_returns.setdefault(va, set()).add(restored)
            continue
        successors = []
        if mnemonic in UNCONDITIONAL or mnemonic in CONDITIONAL:
            match = TARGET.search(row["operands"])
            target = int(match.group(1), 16) if match else None
            if target is None:
                reason = "indirect_jump_unresolved" if mnemonic in UNCONDITIONAL else "branch_target_not_directly_decoded"
                unresolved.append({"source": f"0x{va:08X}", "reason": reason,
                                   "instruction": row["raw"]})
            elif target in by_va:
                successors.append(target)
            else:
                unresolved.append({"source": f"0x{va:08X}", "target": f"0x{target:08X}",
                                   "reason": "branch_target_outside_decoded_range", "instruction": row["raw"]})
            if mnemonic in CONDITIONAL:
                if va in next_va:
                    successors.append(next_va[va])
                else:
                    unresolved.append({"source": f"0x{va:08X}", "reason": "conditional_fallthrough_outside_range"})
        elif mnemonic.startswith("jmp"):
            unresolved.append({"source": f"0x{va:08X}", "reason": "indirect_jump_unresolved",
                               "instruction": row["raw"]})
        elif va in next_va:
            successors.append(next_va[va])
        else:
            unresolved.append({"source": f"0x{va:08X}", "reason": "fallthrough_outside_range",
                               "instruction": row["raw"]})
        for successor in successors:
            queue.append((successor, restored))
    return_events = []
    for va, states in sorted(reachable_returns.items()):
        return_events.append({"va": f"0x{va:08X}", "restored_before_return": all(states),
                              "reachable_state_count": len(states)})
    before = [item for item in return_events if not item["restored_before_return"]]
    return {
        "format": "AUD-866-bounded-fs-restore-before-return-cfg-v1",
        "status": "BOUNDED_FS_RESTORE_CFG_AUDIT_COMPLETED",
        "range": {"start": f"0x{start:X}", "end_exclusive": f"0x{end:X}"},
        "entry_va": f"0x{start:08X}",
        "instruction_count": len(rows),
        "restore_va": f"0x{restore_va:08X}",
        "restore_instruction_found": restore_found,
        "reachable_state_count": len(visited),
        "reachable_return_count": len(return_events),
        "returns_before_restore_count": len(before),
        "all_reachable_returns_restore": bool(return_events) and not before and not unresolved and restore_found,
        "returns": return_events,
        "unresolved_edge_count": len(unresolved),
        "unresolved_edges": unresolved,
        "limitations": [
            "Instruction-level bounded CFG follows decoded direct conditional/unconditional branches and sequential fallthrough only.",
            "Indirect jumps and branch targets outside the selected interval are unresolved and prevent a complete all-returns conclusion.",
            "CALL instructions are modeled as returning to the next instruction; exceptions, non-returning callees, and external control transfers are not modeled.",
            "The analysis does not execute code, model memory aliases, or prove runtime SEH semantics."
        ]
    }

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--start", required=True, type=lambda value: int(value, 0))
    parser.add_argument("--end", required=True, type=lambda value: int(value, 0))
    parser.add_argument("--restore-va", required=True, type=lambda value: int(value, 0))
    parser.add_argument("--out-json", required=True, type=Path)
    args = parser.parse_args()
    if args.end <= args.start:
        raise SystemExit("end must be greater than start")
    report = audit(sys.stdin.read(), args.start, args.end, args.restore_va)
    args.out_json.parent.mkdir(parents=True, exist_ok=True)
    args.out_json.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({key: report[key] for key in ("status", "instruction_count", "reachable_return_count",
                                                   "returns_before_restore_count", "unresolved_edge_count",
                                                   "all_reachable_returns_restore")}, indent=2))
    if not report["instruction_count"]:
        raise SystemExit("AUD-866 found no instructions in requested range")

if __name__ == "__main__":
    main()
