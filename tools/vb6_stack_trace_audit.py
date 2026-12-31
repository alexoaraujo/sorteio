#!/usr/bin/env python3
"""Static, linear-order ESP evidence extractor for VB6 x86 objdump listings.

This tool does not emulate execution or solve control-flow joins. It records
explicit stack instructions and known helper cleanup/allocation effects while
marking unresolved indirect/runtime calls as unknown.
"""
from __future__ import annotations
import argparse
import csv
import json
import re
from pathlib import Path

LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+((?:[0-9a-fA-F]{2}\s+)+)([A-Za-z][A-Za-z0-9.]*)\s*(.*?)\s*$")
IMM = re.compile(r"(?:0x)?([0-9a-fA-F]+)h?$")
IAT_ADDR = re.compile(r"(?:ds:)?(0x[0-9a-fA-F]+)")
KNOWN_CLEANUP = {
    "__vbaObjSet": (8, "MSVBVM60 export epilogue RET 0x08"),
    "__vbaCastObjVar": (8, "MSVBVM60 export epilogue RET 0x08"),
    "__vbaLateIdCallLd": (0, "MSVBVM60 export epilogue plain RET"),
    "__vbaLateIdStAd": (0, "MSVBVM60 export epilogue plain RET"),
    "__vbaLateIdSt": (24, "MSVBVM60 export epilogue RET 0x18"),
    "__vbaFreeObj": (0, "MSVBVM60 export epilogue plain RET; receiver in ECX"),
    "__vbaVarCat": (0, "MSVBVM60 export epilogue plain RET"),
}
TARGETS = {"00494017", "00494440", "0049A4EF"}
VTABLE_TARGETS = {
    "00493E1A", "00493E50", "00493EC8", "00493EFC",
    "00493FE1", "0049440A", "0049501E", "004964CF",
    "0049714A", "0049A4B9", "0049DD40", "0049E8A5", "0049E90B",
}

def parse_imm(text: str) -> int | None:
    match = IMM.search(text.strip())
    return int(match.group(1), 16) if match else None

def load_iat(path: Path) -> dict[int, str]:
    obj = json.loads(path.read_text(encoding="utf-8"))
    return {
        int(item["iat_va"]): item.get("name") or f"ordinal_{item.get('ordinal')}"
        for item in obj.get("iat", [])
    }

def parse_listing(path: Path, iat: dict[int, str]) -> tuple[list[dict], dict]:
    rows = []
    cumulative = 0
    unknown_calls = 0
    stack_probe_calls = 0
    first_stack_probe_eax = None
    last_eax_imm = None
    seen_targets = set()
    seen_vtable_targets = set()
    for raw in path.read_text(encoding="utf-8", errors="replace").splitlines():
        match = LINE.match(raw)
        if not match:
            continue
        va, _bytes, mnemonic, operands = match.groups()
        va = va.upper().zfill(8)
        mn = mnemonic.lower()
        op = operands.strip()
        effect = 0
        source = "no net ESP effect modeled"
        kind = "instruction"
        helper = ""
        confidence = "none"
        if mn.startswith("push"):
            effect, source, kind, confidence = -4, "explicit PUSH", "push", "known"
        elif mn.startswith("pop"):
            effect, source, kind, confidence = 4, "explicit POP", "pop", "known"
        elif mn == "sub" and re.match(r"esp\s*,", op, re.I):
            value = parse_imm(op.split(",", 1)[1])
            effect = -value if value is not None else None
            source, kind = "explicit SUB ESP", "sub_esp"
            confidence = "known" if effect is not None else "unknown"
        elif mn == "add" and re.match(r"esp\s*,", op, re.I):
            effect = parse_imm(op.split(",", 1)[1])
            source, kind = "explicit ADD ESP", "add_esp"
            confidence = "known" if effect is not None else "unknown"
        elif mn == "lea" and re.match(r"esp\s*,", op, re.I):
            adjustment = re.search(r"\[esp\s*([+-])\s*(0x[0-9a-f]+|[0-9]+)\]", op, re.I)
            if adjustment:
                amount = int(adjustment.group(2), 0)
                effect = amount if adjustment.group(1) == "+" else -amount
                source, kind, confidence = "ESP-relative LEA", "lea_esp", "known"
            else:
                effect, source, kind, confidence = None, "nontrivial LEA ESP", "lea_esp", "unknown"
        elif mn == "call":
            kind = "call"
            address = IAT_ADDR.search(op)
            iat_va = int(address.group(1), 16) if address else None
            if iat_va is not None and iat_va in iat:
                helper = iat[iat_va]
            elif "0x40c690" in op.lower():
                helper = "__vbaChkstk_thunk"
            if helper in KNOWN_CLEANUP:
                effect, source = KNOWN_CLEANUP[helper]
                confidence = "known"
            elif helper in {"__vbaChkstk_thunk", "__vbaChkstk"}:
                stack_probe_calls += 1
                if first_stack_probe_eax is None:
                    first_stack_probe_eax = last_eax_imm
                effect = -last_eax_imm if last_eax_imm is not None else None
                source = (
                    f"__vbaChkstk allocates EAX={last_eax_imm:#x}"
                    if last_eax_imm is not None else "stack-probe EAX value unresolved"
                )
                confidence = "known" if effect is not None else "unknown"
            else:
                effect, source, confidence = None, "callee cleanup/stack effect not statically established", "unknown"
            if confidence == "unknown":
                unknown_calls += 1
            last_eax_imm = None
        elif mn == "ret":
            value = parse_imm(op) if op else 0
            effect = value
            source, kind, confidence = ("procedure RET immediate" if value else "procedure RET"), "ret", "known"
        elif mn == "leave":
            effect, source, kind, confidence = None, "LEAVE resets ESP from EBP; linear delta cannot be continued", "leave", "unknown"
        elif mn.startswith("j"):
            kind, source = "control_flow", "branch; linear listing is not an execution path"

        if re.match(r"(?:mov|movzx|movsx|lea|xor|add|sub|and|or|pop|inc|dec)\s+eax\b", f"{mn} {op}", re.I):
            last_eax_imm = (
                parse_imm(op.split(",", 1)[1])
                if mn == "mov" and re.match(r"eax\s*,", op, re.I) else None
            )
        if kind != "instruction" or confidence != "none":
            if effect is not None:
                cumulative += effect
            if va in TARGETS:
                seen_targets.add(va)
            if va in VTABLE_TARGETS and kind == "call":
                seen_vtable_targets.add(va)
            rows.append({
                "procedure_file": path.name,
                "va": va,
                "kind": kind,
                "mnemonic": mn,
                "operands": op,
                "helper_or_iat": helper,
                "esp_delta_bytes": "" if effect is None else effect,
                "cumulative_known_delta_bytes_linear_only": cumulative,
                "unresolved_call_count_cumulative": unknown_calls,
                "effect_confidence": confidence,
                "effect_source": source,
                "control_flow_note": "linear listing only; branches/joins not simulated",
            })
    summary = {
        "procedure_file": path.name,
        "record_count": len(rows),
        "target_callsites_found": sorted(seen_targets),
        "target_callsites_missing_in_this_procedure": sorted(TARGETS - seen_targets),
        "vtable_callsites_found": sorted(seen_vtable_targets),
        "vtable_callsites_missing_in_this_procedure": sorted(VTABLE_TARGETS - seen_vtable_targets),
        "unresolved_calls_in_listing": unknown_calls,
        "stack_probe_calls": stack_probe_calls,
        "first_stack_probe_eax": first_stack_probe_eax,
        "linear_known_delta_bytes_at_end_not_runtime_ESP": cumulative,
        "limitations": [
            "Cumulative delta is a linear-order accounting aid, not an execution-path ESP value.",
            "Conditional branches, loops, exception edges, and control-flow joins are not simulated.",
            "Calls without a proven helper ABI are marked unknown; this includes COM/vtable calls.",
            "The tool does not infer COM method signatures or argument ownership from callsite shape.",
        ],
    }
    return rows, summary

def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--imports", required=True, type=Path)
    parser.add_argument("--listing", action="append", required=True, type=Path)
    parser.add_argument("--out-csv", required=True, type=Path)
    parser.add_argument("--out-json", required=True, type=Path)
    args = parser.parse_args()
    iat = load_iat(args.imports)
    all_rows, summaries = [], []
    for listing in args.listing:
        rows, summary = parse_listing(listing, iat)
        all_rows.extend(rows)
        summaries.append(summary)
    found = {va for summary in summaries for va in summary["target_callsites_found"]}
    missing = sorted(TARGETS - found)
    if missing:
        raise SystemExit(f"required AUD-828 target callsite missing from all listings: {missing}")
    found_vtable = {va for summary in summaries for va in summary["vtable_callsites_found"]}
    missing_vtable = sorted(VTABLE_TARGETS - found_vtable)
    if missing_vtable:
        raise SystemExit(f"required AUD-831 vtable callsite missing from all listings: {missing_vtable}")
    args.out_csv.parent.mkdir(parents=True, exist_ok=True)
    with args.out_csv.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(all_rows[0]))
        writer.writeheader()
        writer.writerows(all_rows)
    result = {
        "format": "vb6-static-esp-evidence-linear-audit",
        "iat_entries": len(iat),
        "procedures": summaries,
        "known_helper_cleanup": {
            name: {"bytes": value[0], "evidence": value[1]}
            for name, value in KNOWN_CLEANUP.items()
        },
        "interpretation": "Unknown indirect calls prevent a complete ESP balance; this artifact records proven effects without inventing ABI contracts.",
    }
    args.out_json.parent.mkdir(parents=True, exist_ok=True)
    args.out_json.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(result, indent=2))

if __name__ == "__main__":
    main()
