#!/usr/bin/env python3
"""Audit MethodLinks native-jump labels without asserting VB6 event semantics.

The input CSV is FORM_METHODLINKS_V4.csv. A name suffix is only a lexical
classification; it does not prove that the VB6 runtime dispatches that event.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import io
import json
import re
from collections import Counter
from pathlib import Path

EVENT_SUFFIX = re.compile(
    r"_(?:Click|DblClick|KeyPress|KeyDown|KeyUp|Change|GotFocus|LostFocus|"
    r"MouseDown|MouseUp|MouseMove|Timer|Load|Unload|Activate|Resize|"
    r"Initialize|CloseUp|AfterDelete|HeadClick)$",
    re.IGNORECASE,
)


def audit(path: Path) -> dict:
    raw = path.read_bytes()
    rows = list(csv.DictReader(io.StringIO(raw.decode("utf-8-sig"), newline="")))
    native = [r for r in rows if r.get("kind") == "native_jmp"]
    classified = []
    for row in native:
        name = row.get("manifest_name", "")
        if "_UnknownEvent_" in name:
            lexical_class = "unknown_event_placeholder"
        elif EVENT_SUFFIX.search(name):
            lexical_class = "event_like_name"
        else:
            lexical_class = "non_event_or_procedure_name"
        classified.append({
            "form": row.get("form", ""),
            "index": row.get("index", ""),
            "slot_candidate": row.get("slot_candidate", ""),
            "target_va": row.get("target_va", "").upper(),
            "manifest_name": name,
            "basis": row.get("basis", ""),
            "lexical_class": lexical_class,
        })
    return {
        "schema": "vb6-methodlinks-event-candidate-audit-v1",
        "input": path.name,
        "input_sha256": hashlib.sha256(raw).hexdigest(),
        "rows_total": len(rows),
        "native_jmp_rows": len(native),
        "unique_native_target_vas": len({r["target_va"] for r in classified}),
        "lexical_class_counts": dict(sorted(Counter(
            r["lexical_class"] for r in classified
        ).items())),
        "forms": dict(sorted(Counter(r["form"] for r in classified).items())),
        "records": classified,
        "limitations": [
            "A native_jmp row is a static MethodLinks pointer/target record.",
            "Names and suffixes are lexical labels, not proof of event dispatch.",
            "UnknownEvent placeholders do not identify the event kind.",
            "This report does not reconcile the separate historical count of 50 name-based event candidates.",
            "No binary, DLL, OCX, typelib, COM object, or original application is loaded or executed.",
        ],
    }


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("csv", type=Path, help="FORM_METHODLINKS_V4.csv")
    ap.add_argument("--json", type=Path, help="write full JSON report")
    ap.add_argument("--csv-out", type=Path, help="write classified records CSV")
    args = ap.parse_args()
    result = audit(args.csv)
    rendered = json.dumps(result, ensure_ascii=False, indent=2) + "\n"
    if args.json:
        args.json.write_text(rendered, encoding="utf-8")
    if args.csv_out:
        fields = ["form", "index", "slot_candidate", "target_va",
                  "manifest_name", "basis", "lexical_class"]
        with args.csv_out.open("w", encoding="utf-8-sig", newline="") as f:
            writer = csv.DictWriter(f, fieldnames=fields)
            writer.writeheader()
            writer.writerows(result["records"])
    print(json.dumps({k: v for k, v in result.items() if k != "records"},
                     ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
