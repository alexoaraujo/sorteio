#!/usr/bin/env python3
"""Correlate internal VB6 vtable callsites with caller and TypeLib evidence.

The audit is deliberately conservative: a missing TypeLib offset is scoped to
the supplied corpus and never proves a private interface or an ABI.
"""
from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path

EXPECTED_SLOTS = {"0x37C": 1, "0x38C": 12}
FIELDS = [
    "callsite_va", "procedure_name", "form_object", "vtable_offset",
    "receiver_parameter", "receiver_loaded_from_ebp8",
    "typelib_corpus_status", "resolution_status", "evidence",
]


def read_csv(path: str | Path) -> list[dict[str, str]]:
    with Path(path).open(newline="", encoding="utf-8") as stream:
        return list(csv.DictReader(stream))


def audit(procedure_map: str | Path, frames: str | Path,
          sltg_records: str | Path, msvbvm_summary: str | Path) -> dict:
    mapped = {row["callsite_va"].upper(): row for row in read_csv(procedure_map)}
    frame_rows = read_csv(frames)
    sltg = read_csv(sltg_records)
    runtime_summary = read_csv(msvbvm_summary)
    if len(mapped) != 12:
        raise ValueError(f"expected 12 mapped +0x38C callsites, got {len(mapped)}")
    if len(frame_rows) != 13:
        raise ValueError(f"expected 13 frame records, got {len(frame_rows)}")
    if len(sltg) != 37:
        raise ValueError(f"expected 37 SLTG vtblpos records, got {len(sltg)}")
    if len(runtime_summary) != 1:
        raise ValueError("expected exactly one MSVBVM60 TypeLib summary row")

    slots = {}
    rows = []
    frame_sites = set()
    for frame in frame_rows:
        site = frame["callsite_va"].upper()
        if site in frame_sites:
            raise ValueError(f"duplicate frame callsite {site}")
        frame_sites.add(site)
        offset = frame["vtable_offset"].upper()
        slots[offset] = slots.get(offset, 0) + 1
        if offset not in EXPECTED_SLOTS:
            raise ValueError(f"unexpected vtable offset {offset} at {site}")
        if frame["receiver_parameter"] != "[EBP+0x8]" or frame["receiver_loaded_from_ebp8"].lower() != "true":
            raise ValueError(f"receiver evidence mismatch at {site}")

        mapped_row = mapped.get(site)
        if offset == "0X38C":
            if mapped_row is None:
                raise ValueError(f"+0x38C frame missing procedure-map row: {site}")
            if mapped_row["procedure_name"] != frame["procedure_name"]:
                raise ValueError(f"procedure mismatch at {site}")
            if mapped_row["form_object"] != frame["form_object"]:
                raise ValueError(f"form mismatch at {site}")
            if mapped_row["receiver_parameter"] != frame["receiver_parameter"]:
                raise ValueError(f"receiver mismatch at {site}")
        elif mapped_row is not None:
            raise ValueError(f"+0x37C site must not be in +0x38C procedure map: {site}")

        rows.append({
            "callsite_va": site,
            "procedure_name": frame["procedure_name"],
            "form_object": frame["form_object"],
            "vtable_offset": offset.replace("0X", "0x"),
            "receiver_parameter": frame["receiver_parameter"],
            "receiver_loaded_from_ebp8": frame["receiver_loaded_from_ebp8"],
            "typelib_corpus_status": "NO_MATCH_IN_SCANNED_TYPELIB_CORPUS",
            "resolution_status": "CALLER_AND_SLOT_CONFIRMED_TARGET_INTERFACE_AND_ABI_UNRESOLVED",
            "evidence": "AUD-831 caller interval; AUD-832 decoded call frame; AUD-830 TypeLib offset inventory",
        })

    if slots != EXPECTED_SLOTS:
        raise ValueError(f"vtable slot counts differ: {slots}")
    if frame_sites != set(mapped) | {"0049E8A5"}:
        raise ValueError("AUD-832 frame callsites do not match the 12 mapped sites plus 0049E8A5")

    if any(row["is_0x38c_match"].lower() != "false" for row in sltg):
        raise ValueError("unexpected 0x38C match in committed SLTG ledger")
    if any(int(row["vtblpos_hex"], 16) == 0x38C for row in sltg):
        raise ValueError("SLTG vtblpos unexpectedly contains 0x38C")

    summary = runtime_summary[0]
    if (int(summary["typeinfo_count"]) != 29
            or int(summary["vtable_offset_record_count"]) != 238
            or int(summary["max_vtable_offset_hex"], 16) != 0x68
            or int(summary["offset_0x38c_match_count"]) != 0):
        raise ValueError(f"unexpected MSVBVM60 TypeLib summary: {summary}")

    rows.sort(key=lambda row: int(row["callsite_va"], 16))
    return {
        "format": "vb6-aud-836-indirect-vtable-resolution-v1",
        "callsite_count": len(rows),
        "call_count_by_vtable_offset": {"0x37C": slots["0X37C"], "0x38C": slots["0X38C"]},
        "mapped_plus_0x38c_callsite_count": len(mapped),
        "sltg_vtblpos_records_checked": len(sltg),
        "msvbvm60_typeinfo_count": int(summary["typeinfo_count"]),
        "msvbvm60_vtable_offset_records_checked": int(summary["vtable_offset_record_count"]),
        "max_msvbvm60_vtable_offset": summary["max_vtable_offset_hex"],
        "matches_at_0x38c_in_scanned_typelibs": 0,
        "resolved_interface_or_target_count": 0,
        "unresolved_interface_or_target_count": len(rows),
        "rows": rows,
        "conclusion": (
            "All 13 caller-side indirect callsites and their frmProgramacao receiver "
            "are corroborated. No 0x38C member was found in the audited TypeLib corpus. "
            "The callee/interface identity, method signature, dispatch semantics and "
            "callee stack cleanup remain unresolved; absence from this corpus is not proof "
            "that the interface is private or dynamically generated."
        ),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--procedure-map", required=True, type=Path)
    parser.add_argument("--frames", required=True, type=Path)
    parser.add_argument("--sltg-records", required=True, type=Path)
    parser.add_argument("--msvbvm-summary", required=True, type=Path)
    parser.add_argument("--out-dir", required=True, type=Path)
    parser.add_argument("--expected-csv", type=Path)
    args = parser.parse_args()

    report = audit(args.procedure_map, args.frames, args.sltg_records, args.msvbvm_summary)
    args.out_dir.mkdir(parents=True, exist_ok=True)
    csv_path = args.out_dir / "AUD-836-INDIRECT-VTABLE-RESOLUTION-20261231.csv"
    json_path = args.out_dir / "AUD-836-INDIRECT-VTABLE-RESOLUTION-20261231.json"
    with csv_path.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(report["rows"])
    json_path.write_text(json.dumps({k: v for k, v in report.items() if k != "rows"}, indent=2) + "\n", encoding="utf-8")

    if args.expected_csv:
        expected = read_csv(args.expected_csv)
        actual = read_csv(csv_path)
        if expected != actual:
            raise SystemExit("generated AUD-836 CSV differs from committed ledger")
    print(json.dumps({k: v for k, v in report.items() if k != "rows"}, indent=2))


if __name__ == "__main__":
    main()
