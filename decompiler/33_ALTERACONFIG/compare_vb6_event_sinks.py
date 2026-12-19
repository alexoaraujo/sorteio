#!/usr/bin/env python3
"""Compare visualbasic-rs event sinks with the documented AC/Ghidra baseline.

This is a static text parser. It never opens or executes the PE itself.
"""
from __future__ import annotations
import argparse
import csv
import json
import re
from pathlib import Path

EXPECTED_CLICK = {
    ("frmConfigura", "optLoto"): ("0x00403C6C", "0x0040AB30"),
    ("frmConfigura", "optLotoMania"): ("0x00403C79", "0x0040AE30"),
    ("frmConfigura", "cmdOk"): ("0x00403C38", "0x004071F0"),
    ("frmVBGuard", "cmdAcao"): ("0x00402D3E", "0x0040D200"),
    ("frmVBGuard", "cmdEmail"): ("0x00402D24", "0x0040C730"),
    ("frmVBGuard", "cmdImprimir"): ("0x00402D65", "0x0040D530"),
}
LOAD_CANDIDATES = {
    ("frmConfigura", "Form"): ("0x00403C45", "0x00408430"),
    ("frmVBGuard", "Form"): ("0x00402D72", "0x0040D5C0"),
}
OBJECT_RE = re.compile(r"^\\.object\\s+(\\w+)")
CONTROL_RE = re.compile(r"^\\s*\\.control\\s+([^\\s]+)\\s+As\\s+")
EVENT_RE = re.compile(r"event\\[\\d+\\]\\s*->\\s*(0x[0-9A-Fa-f]+)")
SINK_RE = re.compile(r"sink\\[\\d+\\]\\s+(Click|Load)\\s+native\\s+this_adjust=.*?->\\s*(0x[0-9A-Fa-f]+)")

def norm(value: str) -> str:
    return value.lower()

def parse(text: str):
    obj = control = None
    event_cell = None
    rows = []
    for line in text.splitlines():
        m = OBJECT_RE.match(line)
        if m:
            obj, control, event_cell = m.group(1), None, None
            continue
        m = CONTROL_RE.match(line)
        if m:
            control, event_cell = m.group(1), None
            continue
        m = EVENT_RE.search(line)
        if m:
            event_cell = m.group(1).upper()
            continue
        m = SINK_RE.search(line)
        if m and obj and control:
            rows.append({
                "object": obj,
                "control": control,
                "event": m.group(1),
                "event_cell": (event_cell or "").upper(),
                "target": m.group(2).upper(),
            })
    return rows

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--input", required=True)
    ap.add_argument("--output", required=True)
    ap.add_argument("--summary", required=True)
    args = ap.parse_args()
    rows = parse(Path(args.input).read_text(encoding="utf-8", errors="replace"))
    seen = set()
    for row in rows:
        key = (row["object"], row["control"])
        if row["event"] == "Click" and key in EXPECTED_CLICK:
            expected_cell, expected_target = EXPECTED_CLICK[key]
            row["expected_cell"], row["expected_target"] = expected_cell, expected_target
            row["status"] = "MATCH" if (norm(row["event_cell"]), norm(row["target"])) == (norm(expected_cell), norm(expected_target)) else "MISMATCH"
            seen.add(key)
        elif row["event"] == "Load" and key in LOAD_CANDIDATES:
            expected_cell, expected_target = LOAD_CANDIDATES[key]
            row["expected_cell"], row["expected_target"] = expected_cell, expected_target
            row["status"] = "CANDIDATE_PENDING_GHIDRA"
        else:
            row["expected_cell"], row["expected_target"] = "", ""
            row["status"] = "UNEXPECTED"
    for key, (cell, target) in EXPECTED_CLICK.items():
        if key not in seen:
            rows.append({"object":key[0],"control":key[1],"event":"Click","event_cell":"","target":"",
                         "expected_cell":cell,"expected_target":target,"status":"MISSING"})
    fields = ["object","control","event","event_cell","target","expected_cell","expected_target","status"]
    with Path(args.output).open("w", newline="", encoding="utf-8") as f:
        w=csv.DictWriter(f, fieldnames=fields, delimiter="\\t")
        w.writeheader()
        w.writerows(rows)
    summary = {
        "input": args.input,
        "rows": len(rows),
        "click_expected": len(EXPECTED_CLICK),
        "click_matches": sum(r["status"] == "MATCH" for r in rows),
        "click_mismatches": sum(r["status"] in ("MISMATCH","MISSING") for r in rows),
        "load_candidates": sum(r["status"] == "CANDIDATE_PENDING_GHIDRA" for r in rows),
        "unexpected": sum(r["status"] == "UNEXPECTED" for r in rows),
        "conclusion": "CLICK_BASELINE_MATCH" if all(any(r["object"]==k[0] and r["control"]==k[1] and r["status"]=="MATCH" for r in rows) for k in EXPECTED_CLICK) else "CLICK_BASELINE_INCOMPLETE",
        "note": "Load candidates are intentionally not promoted to confirmed Ghidra findings by this parser-only comparison."
    }
    Path(args.summary).write_text(json.dumps(summary, indent=2)+"\\n", encoding="utf-8")
    print(json.dumps(summary, indent=2))
    if summary["click_mismatches"]:
        raise SystemExit(2)

if __name__ == "__main__":
    main()
