#!/usr/bin/env python3
"""Correlate lexical procedure addresses with FORM_METHODLINKS_V4.csv.

Exact-address correlation only. A match is static evidence, not runtime proof.
"""
from __future__ import annotations
import argparse
import csv
import json
from collections import defaultdict
from pathlib import Path


def norm(value: str | None) -> str:
    return (value or "").strip().upper().removeprefix("0X").zfill(8)


def correlate(listing: dict, methodlinks_rows: list[dict]) -> dict:
    by_address: dict[str, list[dict]] = defaultdict(list)
    for proc in listing.get("procedures", []):
        address = norm(proc.get("address"))
        if address:
            by_address[address].append(proc)

    rows = []
    for link in methodlinks_rows:
        target = norm(link.get("target_va"))
        if norm(link.get("kind")) != "NATIVE_JMP" or not target:
            continue
        matches = by_address.get(target, [])
        if matches:
            for proc in matches:
                rows.append({
                    "status": "EXACT_ADDRESS_MATCH",
                    "target_va": target,
                    "form": link.get("form", ""),
                    "slot_candidate": link.get("slot_candidate", ""),
                    "manifest_name": link.get("manifest_name", ""),
                    "basis": link.get("basis", ""),
                    "procedure_object": proc.get("object") or "",
                    "procedure_signature": proc.get("signature", ""),
                    "address_source": proc.get("address_source", ""),
                    "listing_line": proc.get("line_start", ""),
                })
        else:
            rows.append({
                "status": "UNMATCHED_METHODLINK_TARGET",
                "target_va": target,
                "form": link.get("form", ""),
                "slot_candidate": link.get("slot_candidate", ""),
                "manifest_name": link.get("manifest_name", ""),
                "basis": link.get("basis", ""),
                "procedure_object": "",
                "procedure_signature": "",
                "address_source": "",
                "listing_line": "",
            })

    linked_targets = {norm(r.get("target_va")) for r in methodlinks_rows
                      if norm(r.get("kind")) == "NATIVE_JMP" and norm(r.get("target_va"))}
    listing_only = []
    for address, procs in sorted(by_address.items()):
        if address not in linked_targets:
            for proc in procs:
                listing_only.append({
                    "status": "LISTING_ADDRESS_WITHOUT_METHODLINK",
                    "target_va": address,
                    "form": "",
                    "slot_candidate": "",
                    "manifest_name": "",
                    "basis": "",
                    "procedure_object": proc.get("object") or "",
                    "procedure_signature": proc.get("signature", ""),
                    "address_source": proc.get("address_source", ""),
                    "listing_line": proc.get("line_start", ""),
                })
    all_rows = rows + listing_only
    counts = {}
    for row in all_rows:
        counts[row["status"]] = counts.get(row["status"], 0) + 1
    return {
        "format": "vb6-methodlinks-exact-address-correlation",
        "policy": "Only exact normalized address equality; no name or slot inference.",
        "statistics": {
            "listing_unique_addresses": len(by_address),
            "methodlink_native_jmp_rows": sum(
                1 for r in methodlinks_rows
                if norm(r.get("kind")) == "NATIVE_JMP" and norm(r.get("target_va"))),
            "exact_match_rows": counts.get("EXACT_ADDRESS_MATCH", 0),
            "unmatched_methodlink_rows": counts.get("UNMATCHED_METHODLINK_TARGET", 0),
            "listing_only_rows": counts.get("LISTING_ADDRESS_WITHOUT_METHODLINK", 0),
        },
        "rows": all_rows,
        "limitations": [
            "Generated procedure-name addresses are heuristic labels, not proven entrypoints.",
            "Exact address equality does not prove runtime invocation or semantic equivalence.",
            "No COM object, DLL, OCX, EXE, or database is loaded or executed.",
        ],
    }


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("listing_json", type=Path)
    ap.add_argument("methodlinks_csv", type=Path)
    ap.add_argument("--out", type=Path, default=Path("methodlinks-correlation"))
    args = ap.parse_args()
    listing = json.loads(args.listing_json.read_text(encoding="utf-8"))
    with args.methodlinks_csv.open(encoding="utf-8-sig", newline="") as f:
        methodlinks = list(csv.DictReader(f))
    result = correlate(listing, methodlinks)
    args.out.mkdir(parents=True, exist_ok=True)
    (args.out / "correlation.json").write_text(
        json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    fields = ["status", "target_va", "form", "slot_candidate", "manifest_name",
              "basis", "procedure_object", "procedure_signature",
              "address_source", "listing_line"]
    with (args.out / "correlation.csv").open("w", encoding="utf-8-sig", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fields)
        writer.writeheader()
        writer.writerows(result["rows"])
    print(json.dumps(result["statistics"], ensure_ascii=False))


if __name__ == "__main__":
    main()
