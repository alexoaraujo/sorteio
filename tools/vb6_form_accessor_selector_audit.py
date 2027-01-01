#!/usr/bin/env python3
"""Validate the AUD-940 Enabled semantic candidate against selector and TypeLib ledgers."""
from __future__ import annotations
import argparse, csv, json
from collections import Counter
from pathlib import Path

EXPECTED_CONTROL_COUNTS = {
    "Threed.SSCommand": 35,
    "SSDataWidgets_B_OLEDB.SSOleDBCombo": 3,
    "TDBDate6Ctl.TDBDate": 4,
    "TDBTime6Ctl.TDBTime": 4,
    "TDBNumber6Ctl.TDBNumber": 7,
    "TrueOleDBGrid60.TDBGrid": 1,
}
EXPECTED_VARIANT_COUNTS = {
    "VT_BOOL (0x000B)": 36,
    "VT_BYREF|VT_BOOL (0x400B)": 18,
}
EXPECTED_ENABLED = {
    ("ssa3d30.ocx", "ISSBase"): "FUNCTION_PAIR",
    ("ssdw3bo.ocx", "_DSSDBCombo"): "BOOL_VARIABLE",
    ("tidate6.ocx", "ITDBDate"): "FUNCTION_PAIR",
    ("titime6.ocx", "ITDBTime"): "FUNCTION_PAIR",
    ("tinumb6.ocx", "ITDBNumber"): "FUNCTION_PAIR",
    ("todg6.ocx", "ITrueDBGridCtrl"): "BOOL_VARIABLE",
}

def _rows(path: Path):
    with Path(path).open(newline="", encoding="utf-8-sig") as f:
        return list(csv.DictReader(f))

def _dispid(value: str | None):
    text = (value or "").strip().lower()
    if not text:
        return None
    try:
        return int(text, 0)
    except ValueError:
        try:
            return int(text, 16)
        except ValueError:
            return None

def build(selector_csv: Path, typelib_csvs: list[Path]):
    selector = _rows(selector_csv)
    if len(selector) != 54:
        raise ValueError(f"AUD-940 selector row count changed: expected 54, got {len(selector)}")
    if any((r.get("selector_value") or "").strip().lower().removeprefix("0x") != "8001000d" for r in selector):
        raise ValueError("AUD-940 contains a selector other than 0x8001000D")
    if any(r.get("helper") != "__vbaLateIdSt" for r in selector):
        raise ValueError("AUD-940 contains a helper other than __vbaLateIdSt")
    if any(r.get("semantic_candidate") != "Enabled (strong, unconfirmed)" for r in selector):
        raise ValueError("AUD-940 semantic-candidate label drifted")

    control_counts = Counter(r.get("designer_type", "") for r in selector)
    if dict(control_counts) != EXPECTED_CONTROL_COUNTS:
        raise ValueError(f"designer control counts changed: {dict(control_counts)}")
    variant_counts = Counter(r.get("variant_type", "") for r in selector)
    if dict(variant_counts) != EXPECTED_VARIANT_COUNTS:
        raise ValueError(f"Variant type counts changed: {dict(variant_counts)}")

    members = []
    source_rows = []
    for path in typelib_csvs:
        current = _rows(path)
        source_rows.append({"path": str(path), "row_count": len(current)})
        members.extend(current)

    if any(_dispid(r.get("dispid")) == 0x8001000D for r in members):
        raise ValueError("0x8001000D unexpectedly appears as a TypeLib member DISPID")

    enabled_mappings = []
    for (binary, typeinfo), shape in EXPECTED_ENABLED.items():
        found = [r for r in members if r.get("binary_name") == binary
                 and r.get("typeinfo") == typeinfo and r.get("member") == "Enabled"
                 and _dispid(r.get("dispid")) == 0xFFFFFDFE]
        if shape == "FUNCTION_PAIR":
            kinds = {r.get("invkind_name") for r in found}
            if not {"PROPERTYGET", "PROPERTYPUT"}.issubset(kinds):
                raise ValueError(f"missing Enabled getter/setter for {binary}:{typeinfo}: {kinds}")
        else:
            if not any(r.get("record_kind") == "VARIABLE" and r.get("datatype") == "BOOL" for r in found):
                raise ValueError(f"missing BOOL Enabled VARDESC for {binary}:{typeinfo}")
        enabled_mappings.append({"binary_name": binary, "typeinfo": typeinfo,
                                 "dispid": "0xFFFFFDFE", "shape": shape})

    return {
        "format": "vb6-aud-940-form-accessor-selector-enabled-candidate-v1",
        "status": "ENABLED_STRONG_CANDIDATE_NOT_CONFIRMED",
        "selector_value": "0x8001000D",
        "selector_callsite_count": len(selector),
        "helper": "__vbaLateIdSt",
        "variant_type_counts": dict(variant_counts),
        "designer_control_counts": dict(control_counts),
        "enabled_typelib_mappings": enabled_mappings,
        "typelib_source_rows": source_rows,
        "limitations": [
            "0x8001000D is passed to a form accessor, not directly as DISPID 0xFFFFFDFE.",
            "The accessor/wrapper translation from selector to the Enabled member is not decoded.",
            "Enabled is the strongest common Boolean-property candidate, not a confirmed source-level property name.",
        ],
    }

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--selector-csv", required=True, type=Path)
    ap.add_argument("--typelib-members", required=True, action="append", type=Path)
    ap.add_argument("--out", required=True, type=Path)
    args = ap.parse_args()
    report = build(args.selector_csv, args.typelib_members)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"status": report["status"], "selector_calls": report["selector_callsite_count"],
                      "variant_types": report["variant_type_counts"],
                      "enabled_interfaces": len(report["enabled_typelib_mappings"])}, indent=2))

if __name__ == "__main__":
    main()
