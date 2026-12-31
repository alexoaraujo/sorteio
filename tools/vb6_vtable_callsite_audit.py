#!/usr/bin/env python3
"""Inventory x86 objdump calls through a selected vtable byte offset.

Input is objdump text on stdin. Context is documentary only; no ABI or control
flow is inferred from adjacent instructions.
"""
import argparse
import csv
import json
import re
import sys
from pathlib import Path

LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+((?:[0-9a-fA-F]{2}\s+)+)([A-Za-z][A-Za-z0-9.]*)\s*(.*?)\s*$")

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--offset", default="0x38c")
    parser.add_argument("--out-csv", required=True, type=Path)
    parser.add_argument("--out-json", required=True, type=Path)
    args = parser.parse_args()
    offset = args.offset.lower()
    instructions = []
    for raw in sys.stdin:
        match = LINE.match(raw)
        if match:
            va, _bytes, mnemonic, operands = match.groups()
            instructions.append({
                "va": va.upper().zfill(8),
                "mnemonic": mnemonic.lower(),
                "operands": operands.strip(),
                "raw": raw.rstrip(),
            })
    hits = []
    for index, instruction in enumerate(instructions):
        operands = instruction["operands"].lower()
        if instruction["mnemonic"] != "call" or offset not in operands:
            continue
        if not re.search(r"\[[a-z]{2,3}\+" + re.escape(offset) + r"\]", operands):
            continue
        before = instructions[max(0, index - 12):index]
        after = instructions[index + 1:index + 13]
        hits.append({
            "call_va": instruction["va"],
            "operands": instruction["operands"],
            "preceding_12_instructions": " | ".join(x["raw"].strip() for x in before),
            "following_12_instructions": " | ".join(x["raw"].strip() for x in after),
            "preceding_push_count": sum(x["mnemonic"].startswith("push") for x in before),
            "following_add_esp": ";".join(
                x["va"] for x in after
                if x["mnemonic"] == "add" and re.match(r"esp\s*,", x["operands"], re.I)
            ),
            "classification": "indirect vtable call candidate; ABI and cleanup not inferred",
        })
    args.out_csv.parent.mkdir(parents=True, exist_ok=True)
    fields = list(hits[0]) if hits else [
        "call_va", "operands", "preceding_12_instructions",
        "following_12_instructions", "preceding_push_count",
        "following_add_esp", "classification",
    ]
    with args.out_csv.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=fields)
        writer.writeheader()
        writer.writerows(hits)
    result = {
        "format": "vb6-vtable-callsite-context-inventory",
        "offset": offset,
        "instruction_count": len(instructions),
        "candidate_call_count": len(hits),
        "candidate_calls": [item["call_va"] for item in hits],
        "limitations": [
            "objdump -D may decode embedded data as instructions; candidates require manual confirmation.",
            "The surrounding linear window is not a control-flow path.",
            "No COM/interface identity, callee cleanup, or ABI is inferred.",
        ],
    }
    args.out_json.parent.mkdir(parents=True, exist_ok=True)
    args.out_json.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(result, indent=2))

if __name__ == "__main__":
    main()
