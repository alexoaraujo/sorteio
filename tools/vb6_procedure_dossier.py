#!/usr/bin/env python3
"""Create traceable pseudocode dossiers for the six AUD-837 priority procedures."""
from __future__ import annotations
import argparse, csv, json, re
from pathlib import Path

def norm(value):
    return (value or "").strip().upper().removeprefix("0X").zfill(8)

def safe_name(value):
    return re.sub(r"[^A-Za-z0-9_.-]+", "_", value)

def build(listing: dict, profiles: list[dict]) -> dict:
    procedures = listing.get("procedures", [])
    rows = []
    for profile in profiles:
        start = norm(profile.get("procedure_start_va"))
        matches = [p for p in procedures if norm(p.get("address")) == start]
        if len(matches) != 1:
            raise ValueError(f"{profile.get('procedure_name')}: expected one listing match at {start}, got {len(matches)}")
        proc = matches[0]
        if proc.get("object") != "frmProgramacao":
            raise ValueError(f"{profile['procedure_name']}: unexpected object {proc.get('object')}")
        if proc.get("address_source") not in {"signature_comment", "procedure_name"}:
            raise ValueError(f"{profile['procedure_name']}: unknown address provenance")
        if profile.get("procedure_name") not in proc.get("signature", ""):
            raise ValueError(f"{profile['procedure_name']}: signature label does not corroborate listing match")
        rows.append({
            "procedure_name": profile["procedure_name"], "object": proc.get("object", ""),
            "native_start_va": start, "native_end_exclusive_va": profile.get("procedure_end_exclusive_va", ""),
            "listing_signature": proc.get("signature", ""), "listing_address_source": proc.get("address_source", ""),
            "listing_line_start": proc.get("line_start", ""), "listing_line_end": proc.get("line_end", ""),
            "label_count": len(proc.get("labels", [])), "call_name_count": len(proc.get("calls", {})),
            "temporary_variable_count": len(proc.get("temporary_variables", [])), "body": proc.get("body", ""),
            "calls": proc.get("calls", {}), "labels": proc.get("labels", []),
            "temporary_variables": proc.get("temporary_variables", []),
            "parameter_signature_status": profile.get("parameter_signature_status", ""),
            "callee_abi_status": profile.get("callee_abi_status", ""),
            "reconstruction_status": "DECOMPILER_PSEUDOCODE_PRESERVED_NOT_CANONICAL_VB6",
            "confidence": {
                "native_boundary": "HIGH_CORRELATED_WITH_AUD-834_AND_AUD-835",
                "object_association": "HIGH_LISTING_OBJECT_LABEL",
                "procedure_name": "MEDIUM_ADDRESS_MATCH_AND_DECOMPILER_LABEL",
                "parameter_types": "UNRESOLVED", "COM_ABI": "PARTIAL_OR_UNRESOLVED",
                "business_semantics": "NOT_ASSERTED",
            },
        })
    return {
        "format": "vb6-aud-839-procedure-dossiers-v1", "procedure_count": len(rows),
        "source_listing_format": listing.get("format", ""),
        "source_listing_statistics": listing.get("statistics", {}), "rows": rows,
        "limitations": [
            "The body is preserved decompiler pseudocode, not canonical or compiler-verified VB6 source.",
            "A procedure-name address embedded in a decompiler-generated name remains heuristic even when it matches the audited native boundary.",
            "No missing parameters, types, event names, COM interfaces or call targets are invented.",
            "Dossiers are evidence bundles for reconstruction, not implementation files for the VB6 project.",
        ],
    }

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--listing-json", required=True, type=Path)
    ap.add_argument("--profiles-csv", required=True, type=Path)
    ap.add_argument("--out-dir", required=True, type=Path)
    args = ap.parse_args()
    listing = json.loads(args.listing_json.read_text(encoding="utf-8-sig"))
    with args.profiles_csv.open(newline="", encoding="utf-8") as stream:
        profiles = list(csv.DictReader(stream))
    result = build(listing, profiles)
    args.out_dir.mkdir(parents=True, exist_ok=True)
    index_rows = []
    for row in result["rows"]:
        filename = safe_name(row["procedure_name"]) + ".md"
        document = (
            f"# {row['procedure_name']} — pseudocode dossier\n\n"
            f"- Object: {row['object']}\n"
            f"- Native interval: {row['native_start_va']}–{row['native_end_exclusive_va']}\n"
            f"- Listing address provenance: {row['listing_address_source']}\n"
            f"- Listing lines: {row['listing_line_start']}–{row['listing_line_end']}\n"
            f"- Labels: {row['label_count']}; call names: {row['call_name_count']}; temporaries: {row['temporary_variable_count']}\n"
            f"- Parameter signature: {row['parameter_signature_status']}\n"
            f"- Callee ABI: {row['callee_abi_status']}\n"
            f"- Reconstruction status: {row['reconstruction_status']}\n\n"
            "## Confidence and limitations\n\n"
            + "\n".join(f"- {key}: {value}" for key, value in row["confidence"].items())
            + "\n\n## Decompiled body (preserved verbatim)\n\nPSEUDOCODE START\n\n"
            + row["body"] + "\n\nPSEUDOCODE END\n"
        )
        (args.out_dir / filename).write_text(document, encoding="utf-8")
        index_rows.append({k: row[k] for k in (
            "procedure_name","object","native_start_va","native_end_exclusive_va",
            "listing_address_source","listing_line_start","listing_line_end",
            "label_count","call_name_count","temporary_variable_count","reconstruction_status"
        )} | {"file": filename})
    summary = {k:v for k,v in result.items() if k != "rows"}
    summary["dossiers"] = index_rows
    (args.out_dir / "AUD-839-PROCEDURE-DOSSIER-INDEX.json").write_text(
        json.dumps(summary, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(summary, ensure_ascii=False, indent=2))

if __name__ == "__main__":
    main()
