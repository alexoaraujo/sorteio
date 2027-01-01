#!/usr/bin/env python3
"""AUD-864: correlate the bounded FS:0 save/install/restore sequence."""
from __future__ import annotations
import argparse
import json
import re
import sys
from pathlib import Path

LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
FS_READ = re.compile(r"^([a-z][a-z0-9]*),\s*fs:0x0$", re.I)
FS_WRITE = re.compile(r"^dword ptr fs:0x0,\s*([a-z][a-z0-9]*|esp)$", re.I)
EBP_SLOT = re.compile(r"^([a-z][a-z0-9]*),\s*dword ptr \[ebp\s*([+-])\s*(0x[0-9a-f]+|\d+)\]$", re.I)

def parse(source: str):
    rows = []
    for raw in source.splitlines():
        match = LINE.match(raw)
        if match:
            rows.append({
                "va": int(match.group(1), 16),
                "mnemonic": match.group(2).lower(),
                "operands": match.group(3).strip().lower(),
                "raw": raw.strip(),
            })
    return rows

def audit(source: str, start: int, end: int, slot: int = -0x14):
    rows = [row for row in parse(source) if start <= row["va"] < end]
    setup = None
    restore = None
    for i, row in enumerate(rows):
        read = FS_READ.match(row["operands"]) if row["mnemonic"] == "mov" else None
        if read and i + 2 < len(rows):
            reg = read.group(1)
            push = rows[i + 1]
            install = rows[i + 2]
            write = FS_WRITE.match(install["operands"]) if install["mnemonic"] == "mov" else None
            if push["mnemonic"] == "push" and push["operands"] == reg and write and write.group(1) == "esp":
                setup = {"read": row["raw"], "save": push["raw"], "install": install["raw"],
                         "read_va": f"0x{row['va']:08X}", "save_va": f"0x{push['va']:08X}",
                         "install_va": f"0x{install['va']:08X}", "saved_register": reg}
                break
    for i, row in enumerate(rows):
        ref = EBP_SLOT.match(row["operands"]) if row["mnemonic"] == "mov" else None
        if ref:
            displacement = int(ref.group(3), 0) * (1 if ref.group(2) == "+" else -1)
            if displacement != slot or i + 1 >= len(rows):
                continue
            reg = ref.group(1)
            # Allow intervening register-preserving epilogue instructions (e.g. POP EDI/ESI),
            # but reject any explicit write to the loaded register before FS:0 is restored.
            for j in range(i + 1, min(i + 9, len(rows))):
                candidate = rows[j]
                write = FS_WRITE.match(candidate["operands"]) if candidate["mnemonic"] == "mov" else None
                if write and write.group(1) == reg:
                    restore = {"load": row["raw"], "restore": candidate["raw"],
                               "load_va": f"0x{row['va']:08X}", "restore_va": f"0x{candidate['va']:08X}",
                               "restored_register": reg, "ebp_slot": slot,
                               "intervening_instructions": [item["raw"] for item in rows[i + 1:j]]}
                    break
                destination = candidate["operands"].split(",", 1)[0].strip()
                writes_register = candidate["mnemonic"] in {
                    "mov", "pop", "lea", "xor", "and", "or", "add", "sub",
                    "inc", "dec", "imul", "not", "neg", "shl", "shr", "sar"
                }
                if writes_register and destination == reg:
                    break
            if restore:
                break
    return {
        "format": "AUD-864-bounded-fs-zero-save-install-restore-v1",
        "status": "BOUNDED_FS_CHAIN_SEQUENCE_AUDIT_COMPLETED",
        "instruction_count": len(rows),
        "range": {"start": f"0x{start:X}", "end_exclusive": f"0x{end:X}"},
        "tracked_ebp_slot": slot,
        "setup_sequence_found": setup is not None,
        "restore_sequence_found": restore is not None,
        "complete_correlated_sequence": setup is not None and restore is not None,
        "setup": setup,
        "restore": restore,
        "limitations": [
            "The result correlates instruction order and register operands in a bounded disassembly window only.",
            "It does not identify the pushed constant as a handler, establish handler semantics, or prove runtime exception behavior.",
            "It does not perform control-flow, alias, or path-sensitive analysis; the EBP slot correlation is limited to the selected displacement.",
        ],
    }

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--start", required=True, type=lambda value: int(value, 0))
    parser.add_argument("--end", required=True, type=lambda value: int(value, 0))
    parser.add_argument("--slot", type=lambda value: int(value, 0), default=-0x14)
    parser.add_argument("--out-json", required=True, type=Path)
    args = parser.parse_args()
    if args.end <= args.start:
        raise SystemExit("end must be greater than start")
    report = audit(sys.stdin.read(), args.start, args.end, args.slot)
    args.out_json.parent.mkdir(parents=True, exist_ok=True)
    args.out_json.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({key: report[key] for key in ("status", "instruction_count", "complete_correlated_sequence")}, indent=2))
    if not report["instruction_count"]:
        raise SystemExit("AUD-864 found no instructions in requested range")

if __name__ == "__main__":
    main()
