#!/usr/bin/env python3
"""Classify object/procedure labels from vb6_listing_parser output without inferring dispatch."""
from __future__ import annotations

import argparse
import csv
import json
import re
from collections import Counter
from pathlib import Path

EVENT_SUFFIX = re.compile(
    r"(?:_(?:Click|DblClick|KeyPress|KeyDown|KeyUp|Change|GotFocus|LostFocus|"
    r"MouseDown|MouseUp|MouseMove|Timer|Load|Unload|Activate|Resize|"
    r"Initialize|CloseUp|AfterDelete|HeadClick)|^Form_(?:Load|Unload|Activate|Resize))$",
    re.IGNORECASE,
)
FIELDS = [
    "object", "object_kind_candidate", "signature", "address", "address_source",
    "line_start", "line_end", "classification", "dispatch_status",
]


def classify_object(name: str) -> str:
    low = (name or "").lower()
    if low.startswith("frm"):
        return "form_candidate"
    if low.startswith("bas"):
        return "standard_module_candidate"
    if low.startswith("mod"):
        return "module_candidate"
    if low.startswith("env"):
        return "environment_object_unresolved"
    if low.startswith("qry"):
        return "query_object_unresolved"
    return "object_kind_unresolved"


def classify_procedure(signature: str) -> str:
    name = (signature or "").split(" Address:", 1)[0].strip()
    name = re.sub(r"^(?:(?:Public|Private|Friend|Static)\s+)*(?:Sub|Function|Property\s+(?:Get|Let|Set))\s+", "", name, flags=re.IGNORECASE)
    name = re.sub(r"\s*\(.*$", "", name).strip()
    if "_UnknownEvent_" in name:
        return "unknown_event_placeholder"
    if EVENT_SUFFIX.search(name):
        return "event_like_procedure_label"
    return "ordinary_or_helper_procedure"


def inventory(listing: dict) -> dict:
    procedures = listing.get("procedures", [])
    objects = listing.get("objects", [])
    rows = []
    by_object = Counter()
    for proc in procedures:
        obj = proc.get("object") or ""
        by_object[obj] += 1
        rows.append({
            "object": obj,
            "object_kind_candidate": classify_object(obj),
            "signature": proc.get("signature", ""),
            "address": proc.get("address") or "",
            "address_source": proc.get("address_source") or "",
            "line_start": proc.get("line_start", ""),
            "line_end": proc.get("line_end", ""),
            "classification": classify_procedure(proc.get("signature", "")),
            "dispatch_status": "NOT_PROVEN_STATIC_LABEL_ONLY",
        })
    classes = Counter(row["classification"] for row in rows)
    object_kinds = Counter(classify_object(obj) for obj in objects)
    return {
        "format": "vb6-object-event-inventory-v1",
        "object_count": len(objects),
        "procedure_count": len(rows),
        "object_kind_candidates": dict(sorted(object_kinds.items())),
        "procedure_counts_by_object": dict(sorted(by_object.items())),
        "procedure_classifications": dict(sorted(classes.items())),
        "unknown_event_placeholder_count": classes.get("unknown_event_placeholder", 0),
        "event_like_procedure_label_count": classes.get("event_like_procedure_label", 0),
        "rows": rows,
        "limitations": [
            "Object prefixes are lexical candidates, not proof of VB6 designer/module type.",
            "UnknownEvent names remain placeholders; no event kind is assigned.",
            "Event-like suffixes are labels only and do not prove connection-point registration or runtime dispatch.",
            "Addresses from generated procedure names remain heuristic when address_source is procedure_name.",
            "No controls, properties, WithEvents declarations, COM interfaces or designer layouts are reconstructed.",
        ],
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("listing_json", type=Path)
    ap.add_argument("--out-dir", type=Path, required=True)
    args = ap.parse_args()
    result = inventory(json.loads(args.listing_json.read_text(encoding="utf-8-sig")))
    args.out_dir.mkdir(parents=True, exist_ok=True)
    (args.out_dir / "object-event-inventory.json").write_text(
        json.dumps({k:v for k,v in result.items() if k != "rows"}, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8")
    with (args.out_dir / "object-event-inventory.csv").open("w", newline="", encoding="utf-8-sig") as stream:
        writer = csv.DictWriter(stream, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(result["rows"])
    print(json.dumps({k:v for k,v in result.items() if k != "rows"}, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
