#!/usr/bin/env python3
"""Static ABI/stack-cleanup audit for selected VB6 runtime helpers.

This tool reads PE bytes and an existing callsite-context CSV. It never loads
DLLs, executes the target program, invokes COM, or modifies source binaries.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import struct
from pathlib import Path

try:
    from tools.vb6_pe_export_inventory import parse_exports
except ModuleNotFoundError:  # direct script execution from the tools/ directory
    from vb6_pe_export_inventory import parse_exports


EXPECTED_EXPORTS = {
    "__vbaChkstk": {
        "ordinal": 182,
        "rva": 0x0F576A,
        "prologue": bytes.fromhex("51 57 50 3D 00 10 00 00"),
        "epilogue_offset": 0x54,
        "epilogue": bytes.fromhex("5F 59 C3"),
        "callee_cleanup": 0,
        "epilogue_text": "pop edi; pop ecx; ret",
        "stack_adjust_offset": 0x28,
        "stack_adjust": bytes.fromhex("8D 61 F0"),
        "stack_adjust_text": "lea esp, [ecx-0x10] (EAX-sized stack allocation)",
    },
    "__vbaLateIdStAd": {
        "ordinal": 291,
        "rva": 0x108BE6,
        "prologue": bytes.fromhex("6A 08 8D 44 24 14 FF 74 24 10"),
        "epilogue_offset": 0x18,
        "epilogue": bytes.fromhex("C3"),
        "callee_cleanup": 0,
        "epilogue_text": "ret",
    },
    "__vbaLateIdSt": {
        "ordinal": 290,
        "rva": 0x108B84,
        "prologue": bytes.fromhex("6A 04 8D 44 24 10 6A 00"),
        "epilogue_offset": 0x16,
        "epilogue": bytes.fromhex("C2 18 00"),
        "callee_cleanup": 24,
        "epilogue_text": "ret 0x18",
    },
    "__vbaFreeObj": {
        "ordinal": 129,
        "rva": 0x0D9A27,
        "prologue": bytes.fromhex("56 8B F1 8B 06 85 C0 74 09"),
        "epilogue_offset": 0x12,
        "epilogue": bytes.fromhex("5E C3"),
        "callee_cleanup": 0,
        "epilogue_text": "pop esi; ret",
    },
    "__vbaObjSet": {
        "ordinal": 349,
        "rva": 0x0D9A69,
        "prologue": bytes.fromhex("56 8B 74 24 08"),
        "epilogue_offset": 0x13,
        "epilogue": bytes.fromhex("5E C2 08 00"),
        "callee_cleanup": 8,
        "epilogue_text": "pop esi; ret 0x08",
    },
    "__vbaCastObjVar": {
        "ordinal": 179,
        "rva": 0x0D9BF3,
        "prologue": bytes.fromhex("56 8B 74 24 08 66 8B 06"),
        "epilogue_offset": 0x2A,
        "epilogue": bytes.fromhex("5E C2 08 00"),
        "callee_cleanup": 8,
        "epilogue_text": "pop esi; ret 0x08",
    },
    "__vbaVarCat": {
        "ordinal": 452,
        "rva": 0x0E5E41,
        "prologue": bytes.fromhex("55 8B EC 83 EC 20 53 56 57"),
        "epilogue_offset": 0xE4,
        "epilogue": bytes.fromhex("8B 45 08 5F 5E 5B C9 C2 0C 00"),
        "callee_cleanup": 12,
        "epilogue_text": "mov eax,[ebp+8]; pop edi; pop esi; pop ebx; leave; ret 0x0C",
    },
    "__vbaLateIdCallLd": {
        "ordinal": 283,
        "rva": 0x108B65,
        "prologue": bytes.fromhex("55 8B EC FF 75 08 8D 45 18"),
        "epilogue_offset": 0x1A,
        "epilogue": bytes.fromhex("8B 45 08 5D C3"),
        "callee_cleanup": 0,
        "epilogue_text": "mov eax,[ebp+8]; pop ebp; ret",
    },
}
EXPECTED_COUNTS = {"__vbaVarCat": 20, "__vbaLateIdCallLd": 53}


class AuditError(ValueError):
    """Raised when source evidence does not match the audited assumptions."""


def _rva_to_offset(data: bytes, rva: int, size: int = 1) -> int:
    pe = struct.unpack_from("<I", data, 0x3C)[0]
    nsec = struct.unpack_from("<H", data, pe + 6)[0]
    opt_size = struct.unpack_from("<H", data, pe + 20)[0]
    sec_off = pe + 24 + opt_size
    for i in range(nsec):
        off = sec_off + i * 40
        virtual_size, va, raw_size, raw = struct.unpack_from("<IIII", data, off + 8)
        span = max(virtual_size, raw_size)
        if va <= rva and rva + size <= va + span:
            delta = rva - va
            if delta + size > raw_size or raw + delta + size > len(data):
                raise AuditError(f"RVA 0x{rva:X} is not backed by raw bytes")
            return raw + delta
    raise AuditError(f"RVA 0x{rva:X} is outside PE sections")


def inspect_exports(data: bytes) -> dict:
    inventory = parse_exports(data)
    if inventory["pe_bits"] != 32 or inventory["machine"] != 0x14C:
        raise AuditError("MSVBVM60 input is not PE32 x86")
    if inventory["image_base"] != 0x66000000:
        raise AuditError("unexpected MSVBVM60 image base")
    by_name = {item["name"]: item for item in inventory["exports"]}
    result = {}
    for name, expected in EXPECTED_EXPORTS.items():
        item = by_name.get(name)
        if item is None:
            raise AuditError(f"missing export {name}")
        if (item["ordinal"], item["function_rva"]) != (expected["ordinal"], expected["rva"]):
            raise AuditError(f"export identity mismatch for {name}: {item}")
        start = _rva_to_offset(data, item["function_rva"], len(expected["prologue"]))
        epilogue = start + expected["epilogue_offset"]
        if data[start:start + len(expected["prologue"])] != expected["prologue"]:
            raise AuditError(f"entry-byte signature mismatch for {name}")
        if data[epilogue:epilogue + len(expected["epilogue"])] != expected["epilogue"]:
            raise AuditError(f"epilogue-byte signature mismatch for {name}")
        if "stack_adjust_offset" in expected:
            adjust = start + expected["stack_adjust_offset"]
            if data[adjust:adjust + len(expected["stack_adjust"])] != expected["stack_adjust"]:
                raise AuditError(f"stack-adjustment byte signature mismatch for {name}")
        result[name] = {
            "ordinal": item["ordinal"],
            "rva": item["function_rva"],
            "va": item["function_va"],
            "entry_prefix_hex": expected["prologue"].hex(" ").upper(),
            "epilogue_offset": expected["epilogue_offset"],
            "epilogue_hex": expected["epilogue"].hex(" ").upper(),
            "epilogue": expected["epilogue_text"],
            "callee_cleanup_bytes": expected["callee_cleanup"],
            "stack_adjustment": expected.get("stack_adjust_text"),
        }
    return {
        "binary_size": len(data),
        "binary_sha256": hashlib.sha256(data).hexdigest(),
        "image_base": inventory["image_base"],
        "exports": result,
    }


def read_callsites(path: Path) -> list[dict]:
    with path.open(newline="", encoding="utf-8-sig") as stream:
        rows = list(csv.DictReader(stream))
    if not rows:
        raise AuditError("callsite CSV is empty")
    seen = set()
    counts = {name: 0 for name in EXPECTED_COUNTS}
    for row in rows:
        helper = row.get("helper", "")
        if helper not in EXPECTED_COUNTS:
            raise AuditError(f"unexpected helper in callsite CSV: {helper}")
        site = row.get("callsite_va", "").upper()
        if not site or site in seen:
            raise AuditError(f"missing or duplicate callsite VA: {site}")
        seen.add(site)
        counts[helper] += 1
        if helper == "__vbaVarCat":
            if row.get("caller_cleanup_bytes", "").strip():
                raise AuditError(f"unexpected caller cleanup for {site}")
            if row.get("post_call_cleanup_status") != "no_immediate_add_esp_observed":
                raise AuditError(f"unexpected VarCat cleanup classification at {site}")
        else:
            if row.get("caller_cleanup_bytes", "").strip() not in {"16", "32"}:
                raise AuditError(f"unsupported LateId caller cleanup at {site}")
            if row.get("post_call_cleanup_status") != "immediate_add_esp":
                raise AuditError(f"missing immediate caller cleanup at {site}")
    if counts != EXPECTED_COUNTS:
        raise AuditError(f"callsite counts differ from audited baseline: {counts}")
    return rows


def build_audit_rows(callsites: list[dict], exports: dict) -> list[dict]:
    out = []
    for source in callsites:
        helper = source["helper"]
        callee = exports["exports"][helper]["callee_cleanup_bytes"]
        caller_text = source.get("caller_cleanup_bytes", "").strip()
        caller = int(caller_text) if caller_text else 0
        if helper == "__vbaVarCat" and caller != 0:
            raise AuditError("VarCat caller cleanup conflicts with source classification")
        if helper == "__vbaLateIdCallLd" and callee != 0:
            raise AuditError("LateId export epilogue unexpectedly pops arguments")
        out.append({
            "helper": helper,
            "callsite_va": source["callsite_va"],
            "export_ordinal": exports["exports"][helper]["ordinal"],
            "export_va": f'0x{exports["exports"][helper]["va"]:08X}',
            "cleanup_owner": "callee" if callee else "caller",
            "callee_cleanup_bytes": callee,
            "post_call_stack_adjustment_bytes": caller,
            "observed_stack_adjustment_bytes": callee + caller,
            "post_call_stack_instruction": (
                "none-immediate" if not caller else f"ADD ESP,0x{caller:X}"
            ),
            "adjustment_scope": "callee_epilogue" if callee else "post_call_caller_adjustment",
            "post_call_cleanup_status": source["post_call_cleanup_status"],
            "evidence": (
                f'export epilogue {exports["exports"][helper]["epilogue_hex"]}'
                if callee else
                f'immediate post-call ADD ESP,0x{caller:X}; may include pending stack from preceding helper calls'
            ),
        })
    return out


def write_csv(path: Path, rows: list[dict]) -> None:
    fields = list(rows[0])
    with path.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=fields, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)


def summarize(rows: list[dict], exports: dict) -> dict:
    summary = {}
    for helper in EXPECTED_COUNTS:
        subset = [r for r in rows if r["helper"] == helper]
        by_cleanup = {}
        for row in subset:
            key = str(row["observed_stack_adjustment_bytes"])
            by_cleanup[key] = by_cleanup.get(key, 0) + 1
        summary[helper] = {
            "callsites": len(subset),
            "cleanup_owner": subset[0]["cleanup_owner"],
            "observed_stack_adjustment_bytes_distribution": by_cleanup,
            "export": exports["exports"][helper],
        }
    return summary


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--binary", required=True, type=Path)
    parser.add_argument("--callsites", required=True, type=Path)
    parser.add_argument("--out-csv", required=True, type=Path)
    parser.add_argument("--out-json", type=Path)
    args = parser.parse_args()
    binary = args.binary.read_bytes()
    exports = inspect_exports(binary)
    callsites = read_callsites(args.callsites)
    rows = build_audit_rows(callsites, exports)
    write_csv(args.out_csv, rows)
    result = {
        "format": "vb6-runtime-helper-abi-cleanup-audit",
        "input": {
            "binary": str(args.binary),
            "binary_size": exports["binary_size"],
            "binary_sha256": exports["binary_sha256"],
            "callsites_csv": str(args.callsites),
            "callsites_sha256": hashlib.sha256(args.callsites.read_bytes()).hexdigest(),
        },
        "callsite_total": len(rows),
        "summary": summarize(rows, exports),
        "export_abi_inventory": exports["exports"],
        "limitations": [
            "Stack ownership is derived from the recorded native export epilogues and callsite cleanup observations.",
            "This audit does not infer Variant argument semantics, return-value ownership, or full helper behavior.",
            "A post-call ADD ESP size is not assumed to equal only the formal argument area of the immediately preceding helper; nested helper calls can leave pending stack values.",
            "Raw byte signatures are checked here; CI objdump output independently verifies the decoded RET instructions.",
        ],
    }
    payload = json.dumps(result, ensure_ascii=False, indent=2) + "\n"
    if args.out_json:
        args.out_json.write_text(payload, encoding="utf-8")
    print(payload, end="")


if __name__ == "__main__":
    main()
