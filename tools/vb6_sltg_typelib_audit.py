#!/usr/bin/env python3
"""Decode extracted MSFT/SLTG TypeLib resources with Wine's static winedump parser."""
from __future__ import annotations
import argparse
import csv
import json
import re
import subprocess
from pathlib import Path

OFFSET_FIELD = re.compile(r"(vtblpos|vtableoffset)\s*=\s*(?:0x)?([0-9a-fA-F]+)h?\b", re.I)
TYPEINFO_COUNT = re.compile(r"(?:typeinfo count|ntypeinfos)\s*=\s*(\d+)", re.I)
TYPEKIND = re.compile(r"typekind\s*=\s*([0-9a-fA-F]+)h?", re.I)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--winedump", default="winedump-stable")
    parser.add_argument("--input", action="append", default=[], type=Path)
    parser.add_argument("--input-dir", action="append", default=[], type=Path,
                        help="directory containing extracted .sltg/.msft resources; repeatable")
    parser.add_argument("--out-dir", required=True, type=Path)
    args = parser.parse_args()

    inputs = list(args.input)
    for input_dir in args.input_dir:
        inputs.extend(sorted([*input_dir.glob("*.sltg"), *input_dir.glob("*.msft")]))
    if not inputs:
        parser.error("provide --input or --input-dir with at least one TypeLib resource")

    args.out_dir.mkdir(parents=True, exist_ok=True)
    outputs = []
    all_matches = []
    for source in inputs:
        completed = subprocess.run(
            [args.winedump, "dump", str(source)],
            capture_output=True, text=True, errors="replace", timeout=120,
        )
        stem = source.name
        stdout_path = args.out_dir / f"{stem}.winedump.txt"
        stderr_path = args.out_dir / f"{stem}.winedump.stderr.txt"
        stdout_path.write_text(completed.stdout, encoding="utf-8", errors="replace")
        stderr_path.write_text(completed.stderr, encoding="utf-8", errors="replace")

        lines = completed.stdout.splitlines()
        matches = []
        current_typeinfo = None
        current_function = None
        for index, line in enumerate(lines):
            typeinfo_header = re.match(r"\s*TypeInfo\s+(\d+)\s*\{", line)
            if typeinfo_header:
                current_typeinfo = int(typeinfo_header.group(1))
                current_function = None
            function_header = re.match(r"\s*FuncRecord\s+(\d+)\s*\{", line)
            if function_header:
                current_function = int(function_header.group(1))
            match = OFFSET_FIELD.search(line)
            if not match:
                continue
            field_name = match.group(1).lower()
            value = int(match.group(2), 16)
            item = {
                "source": str(source),
                "line_number": index + 1,
                "typeinfo_index": current_typeinfo,
                "function_index": current_function,
                "field_name": field_name,
                "vtblpos_hex": f"0x{value:X}",
                "is_0x38c": value == 0x38C,
                "context": " | ".join(lines[max(0, index - 8):index + 1]),
            }
            matches.append(item)
            if item["is_0x38c"]:
                all_matches.append(item)

        typeinfo_match = TYPEINFO_COUNT.search(completed.stdout)
        vtable_values = [int(x["vtblpos_hex"], 16) for x in matches if x["field_name"] == "vtableoffset"]
        sltg_values = [int(x["vtblpos_hex"], 16) for x in matches if x["field_name"] == "vtblpos"]
        typekinds = {}
        for typekind_match in TYPEKIND.finditer(completed.stdout):
            kind = int(typekind_match.group(1), 16)
            typekinds[str(kind)] = typekinds.get(str(kind), 0) + 1

        outputs.append({
            "source": str(source),
            "exit_code": completed.returncode,
            "stdout_path": str(stdout_path),
            "stderr_path": str(stderr_path),
            "typeinfo_count": int(typeinfo_match.group(1)) if typeinfo_match else None,
            "typekind_counts": typekinds,
            "vtblpos_records": sum(x["field_name"] == "vtblpos" for x in matches),
            "vtable_offset_records": len(vtable_values),
            "max_vtable_offset_hex": f"0x{max(vtable_values):X}" if vtable_values else None,
            "max_vtblpos_hex": f"0x{max(sltg_values):X}" if sltg_values else None,
            "offset_0x38c_matches": sum(x["is_0x38c"] for x in matches),
            "matches": matches,
        })

    result = {
        "format": "wine-winedump-static-typelib-audit",
        "winedump": args.winedump,
        "inputs": outputs,
        "total_vtblpos_records": sum(x["vtblpos_records"] for x in outputs),
        "total_vtable_offset_records": sum(x["vtable_offset_records"] for x in outputs),
        "total_offset_0x38c_matches": len(all_matches),
        "offset_0x38c_matches": all_matches,
        "limitations": [
            "winedump output is a structural decode, not proof of runtime interface identity.",
            "Only explicit SLTG vtblpos and MSFT VtableOffset fields are compared with the x86 call displacement.",
            "Nonzero parser exit codes are preserved for review; no heuristic fallback is applied.",
        ],
    }
    records = [record for output in outputs for record in output["matches"]]
    with (args.out_dir / "sltg-vtblpos-records.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=["source", "line_number", "typeinfo_index", "function_index", "field_name", "vtblpos_hex", "is_0x38c", "context"])
        writer.writeheader()
        writer.writerows(records)
    (args.out_dir / "sltg-vtable-audit.json").write_text(
        json.dumps(result, indent=2) + "\n", encoding="utf-8"
    )
    print(json.dumps({
        "inputs": len(outputs),
        "nonzero_exit_codes": sum(x["exit_code"] != 0 for x in outputs),
        "vtblpos_records": result["total_vtblpos_records"],
        "vtable_offset_records": result["total_vtable_offset_records"],
        "offset_0x38c_matches": result["total_offset_0x38c_matches"],
    }, indent=2))


if __name__ == "__main__":
    main()
