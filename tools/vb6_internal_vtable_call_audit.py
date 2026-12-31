#!/usr/bin/env python3
"""Audit static caller frames for VB6 internal vtable slots +0x37C and +0x38C."""
from __future__ import annotations
import argparse
import csv
import json
import re
from collections import Counter
from pathlib import Path

INSN = re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)\s*([a-z][a-z0-9.]*)\s*(.*)$")
VTABLE_CALL = re.compile(r"DWORD PTR\s+\[(e[a-z]{2})\+0x(37c|38c)\]", re.I)
ESP_BASE = re.compile(r"mov\s+(e[a-z]{2}),esp$", re.I)
STORE = re.compile(r"DWORD PTR\s+\[(e[a-z]{2})(?:\+0x([0-9a-fA-F]+))?\]", re.I)
PUSH_IMM = re.compile(r"^(?:0x[0-9a-fA-F]+|[0-9]+)$", re.I)
MOV_EAX_10 = re.compile(r"mov\s+eax,0x10$", re.I)
ME_LOAD = re.compile(r"mov\s+(e[a-z]{2}),DWORD PTR\s+\[ebp\+0x8\]$", re.I)


def parse_instructions(text: str):
    result = []
    for line in text.splitlines():
        match = INSN.match(line)
        if match:
            result.append({
                "address": int(match.group(1), 16),
                "mnemonic": match.group(2).lower(),
                "operands": match.group(3).strip(),
                "line": line.strip(),
            })
    return result


def audit(disassembly: str, procedure_csv: str):
    instructions = parse_instructions(disassembly)
    procedures = {}
    with Path(procedure_csv).open(newline="", encoding="utf-8") as stream:
        for row in csv.DictReader(stream):
            procedures[int(row["callsite_va"], 16)] = row
    # AUD-485 independently maps this adjacent +0x37C call to Proc_10_17.
    procedures.setdefault(0x0049E8A5, {
        "procedure_name": "Proc_10_17_49E0A0",
        "form_object": "frmProgramacao",
        "receiver_parameter": "[EBP+0x8]",
    })

    rows = []
    for index, ins in enumerate(instructions):
        if ins["mnemonic"] != "call":
            continue
        target = VTABLE_CALL.search(ins["operands"])
        if not target:
            continue
        base_register = target.group(1).lower()
        offset = int(target.group(2), 16)
        previous_calls = [i for i in range(index) if instructions[i]["mnemonic"] == "call"]
        previous_call_index = previous_calls[-1] if previous_calls else -1
        segment = instructions[previous_call_index + 1:index]
        previous_call = instructions[previous_call_index] if previous_call_index >= 0 else None

        pushes = [x for x in segment if x["mnemonic"] == "push"]
        receiver_push = pushes[-1] if pushes else None
        explicit_pushes = pushes[:-1] if pushes else []
        receiver_register = receiver_push["operands"].lower() if receiver_push else ""
        receiver_loaded = any(
            x["mnemonic"] == "mov"
            and (m := ME_LOAD.fullmatch(f'{x["mnemonic"]} {x["operands"]}'))
            and m.group(1).lower() == receiver_register
            for x in segment[-8:]
        )

        probe_request = None
        probe_call = None
        pre_probe_pushes = []
        if previous_call and "0x40c690" in previous_call["operands"].lower():
            probe_call = previous_call
            for candidate in instructions[max(0, previous_call_index - 4):previous_call_index]:
                if candidate["mnemonic"] == "mov" and MOV_EAX_10.fullmatch(f'{candidate["mnemonic"]} {candidate["operands"]}'):
                    probe_request = 16
            earlier_calls = [i for i in range(previous_call_index) if instructions[i]["mnemonic"] == "call"]
            pre_probe_start = earlier_calls[-1] + 1 if earlier_calls else 0
            pre_probe_pushes = [x["operands"] for x in instructions[pre_probe_start:previous_call_index] if x["mnemonic"] == "push"]

        esp_register = None
        for x in segment:
            if x["mnemonic"] == "mov":
                m = ESP_BASE.fullmatch(f'{x["mnemonic"]} {x["operands"]}')
                if m:
                    esp_register = m.group(1).lower()
        store_offsets = set()
        if esp_register:
            for x in segment:
                if x["mnemonic"] != "mov":
                    continue
                m = STORE.search(x["operands"])
                if m and m.group(1).lower() == esp_register:
                    store_offsets.add(int(m.group(2), 16) if m.group(2) else 0)

        procedure = procedures.get(ins["address"], {})
        explicit_values = []
        for x in explicit_pushes:
            value = x["operands"]
            explicit_values.append(value)
        dispid = any(value.lower() == "0x8001000d" for value in explicit_values)
        row = {
            "callsite_va": f'{ins["address"]:08X}',
            "procedure_name": procedure.get("procedure_name", "UNMAPPED"),
            "form_object": procedure.get("form_object", ""),
            "vtable_offset": f"0x{offset:X}",
            "vtable_base_register": base_register,
            "receiver_push": receiver_push["line"] if receiver_push else "",
            "receiver_parameter": procedure.get("receiver_parameter", ""),
            "receiver_loaded_from_ebp8": receiver_loaded,
            "previous_call_va": f'{previous_call["address"]:08X}' if previous_call else "",
            "stack_probe_request_bytes": probe_request if probe_request is not None else "",
            "stack_probe_call_va": f'{probe_call["address"]:08X}' if probe_call else "",
            "pre_probe_push_count": len(pre_probe_pushes),
            "pre_probe_push_values": ";".join(pre_probe_pushes),
            "four_dword_block": store_offsets == {0, 4, 8, 12},
            "four_dword_store_offsets": ";".join(f"0x{x:X}" for x in sorted(store_offsets)),
            "explicit_push_count": len(explicit_pushes),
            "explicit_push_values": ";".join(explicit_values),
            "contains_0x8001000d": dispid,
        }
        rows.append(row)

    by_offset = Counter(row["vtable_offset"] for row in rows)
    plus38c = [row for row in rows if row["vtable_offset"] == "0x38C"]
    plus37c = [row for row in rows if row["vtable_offset"] == "0x37C"]
    result = {
        "format": "vb6-internal-vtable-call-audit-v1",
        "call_count": len(rows),
        "call_count_by_vtable_offset": dict(by_offset),
        "plus_0x38c_count": len(plus38c),
        "plus_0x37c_count": len(plus37c),
        "plus_0x37c_receiver_ebp8_count": sum(x["receiver_loaded_from_ebp8"] for x in plus37c),
        "plus_0x38c_receiver_ebp8_count": sum(x["receiver_loaded_from_ebp8"] for x in plus38c),
        "plus_0x38c_stack_probe_count": sum(bool(x["stack_probe_call_va"]) for x in plus38c),
        "plus_0x38c_four_dword_block_count": sum(x["four_dword_block"] for x in plus38c),
        "plus_0x38c_pre_probe_push_distribution": dict(sorted(Counter(str(x["pre_probe_push_count"]) for x in plus38c).items())),
        "plus_0x38c_argument_push_distribution": dict(sorted(Counter(str(x["explicit_push_count"]) for x in plus38c).items())),
        "plus_0x38c_dispid_0x8001000d_count": sum(x["contains_0x8001000d"] for x in plus38c),
        "plus_0x37c_dispid_0x8001000d_count": sum(x["contains_0x8001000d"] for x in plus37c),
        "rows": rows,
        "limitations": [
            "Caller-frame shape does not establish callee cleanup or method signature.",
            "The four-DWORD block is not assigned a semantic structure without independent evidence.",
            "Only statically decoded instructions in the supplied range are considered.",
        ],
    }
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--disassembly", required=True, type=Path)
    parser.add_argument("--procedure-map", required=True, type=Path)
    parser.add_argument("--out-dir", required=True, type=Path)
    args = parser.parse_args()
    args.out_dir.mkdir(parents=True, exist_ok=True)
    result = audit(args.disassembly.read_text(encoding="utf-8", errors="replace"), str(args.procedure_map))
    csv_path = args.out_dir / "AUD-832-VTABLE-38C-ARGUMENT-FRAMES-20261231.csv"
    json_path = args.out_dir / "AUD-832-VTABLE-38C-ARGUMENT-FRAMES-20261231.json"
    fields = [
        "callsite_va", "procedure_name", "form_object", "vtable_offset",
        "vtable_base_register", "receiver_push", "receiver_parameter",
        "receiver_loaded_from_ebp8", "previous_call_va", "stack_probe_request_bytes",
        "stack_probe_call_va", "pre_probe_push_count", "pre_probe_push_values",
        "four_dword_block", "four_dword_store_offsets",
        "explicit_push_count", "explicit_push_values", "contains_0x8001000d",
    ]
    with csv_path.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=fields)
        writer.writeheader()
        writer.writerows(result["rows"])
    json_path.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({k: v for k, v in result.items() if k != "rows"}, indent=2))


if __name__ == "__main__":
    main()
