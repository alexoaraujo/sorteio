#!/usr/bin/env python3
"""Parse VB Decompiler native-code listings into traceable JSON/CSV/Markdown.

This is an evidence extractor, NOT a VB6 decompiler or source-code compiler.
It deliberately preserves pseudocode and never invents designer declarations.
"""
from __future__ import annotations
import argparse, csv, json, re
from pathlib import Path
from collections import Counter

OBJECT_RE = re.compile(r"^Object:\s*(.*?)\s*$", re.I)
PROC_RE = re.compile(r"^\s*((?:(?:Public|Private|Friend|Static)\s+)*(?:Sub|Function|Property\s+(?:Get|Let|Set))\s+[^\r\n]+)$", re.I)
LOC_RE = re.compile(r"\bloc_([0-9A-Fa-f]{6,16})\s*:")
CALL_RE = re.compile(r"\b(?:call\s+)?([A-Za-z_][\w.$]*|__vba\w+|Proc_[0-9A-Fa-f]+)\s*\(", re.I)
HEX_RE = re.compile(r"\b(?:0x)?([0-9A-Fa-f]{6,8})h?\b")
VAR_RE = re.compile(r"\bvar_[0-9A-Fa-f]+\b", re.I)

def parse_listing(text: str) -> dict:
    objects, procedures = [], []
    current_object = None
    current_proc = None
    def finish_proc():
        nonlocal current_proc
        if current_proc:
            current_proc["line_end"] = line_no
            current_proc["line_count"] = current_proc["line_end"] - current_proc["line_start"] + 1
            current_proc["body"] = "\n".join(current_proc.pop("_body"))
            current_proc["labels"] = sorted(set(current_proc.pop("_labels")))
            current_proc["calls"] = dict(Counter(current_proc.pop("_calls")))
            current_proc["temporary_variables"] = sorted(set(current_proc.pop("_vars")))
            procedures.append(current_proc)
            current_proc = None
    for line_no, line in enumerate(text.splitlines(), 1):
        match = OBJECT_RE.match(line)
        if match:
            finish_proc()
            current_object = match.group(1).strip()
            if current_object not in objects:
                objects.append(current_object)
            continue
        match = PROC_RE.match(line)
        if match:
            finish_proc()
            signature = match.group(1).strip()
            address = re.search(r"'\s*([0-9A-Fa-f]{6,16})\s*$", signature)
            current_proc = {"object": current_object, "signature": signature,
                "address": address.group(1).upper() if address else None,
                "line_start": line_no, "_body": [], "_labels": [], "_calls": [], "_vars": []}
            continue
        if current_proc is not None:
            current_proc["_body"].append(line)
            current_proc["_labels"].extend(m.group(1).upper() for m in LOC_RE.finditer(line))
            current_proc["_calls"].extend(m.group(1) for m in CALL_RE.finditer(line))
            current_proc["_vars"].extend(VAR_RE.findall(line))
    finish_proc()
    return {"format": "vb-decompiler-native-listing", "objects": objects,
        "procedures": procedures, "statistics": {
            "object_count": len(objects), "procedure_count": len(procedures),
            "label_count": sum(len(p["labels"]) for p in procedures),
            "procedure_without_address": sum(p["address"] is None for p in procedures)},
        "limitations": ["Pseudocode only; not canonical VB6 source.",
            "No .VBP/.FRM/.FRX designer or COM reference reconstruction.",
            "Calls and addresses are lexical observations, not proven runtime dispatch.",
            "No semantics are inferred for native instructions or temporary variables."]}

def write_outputs(result: dict, out: Path):
    out.mkdir(parents=True, exist_ok=True)
    (out/"listing.json").write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
    with (out/"procedures.csv").open("w", newline="", encoding="utf-8-sig") as f:
        w=csv.DictWriter(f, fieldnames=["object","signature","address","line_start","line_end","line_count","label_count","calls"])
        w.writeheader()
        for p in result["procedures"]:
            w.writerow({k: p.get(k) for k in ["object","signature","address","line_start","line_end","line_count"]} |
                {"label_count":len(p["labels"]), "calls":";".join(p["calls"])})
    lines=["# VB6 decompiler listing — evidence inventory","",
        "> Generated lexical inventory. This is not reconstructed VB6 source.","",
        f"- Objects: {result['statistics']['object_count']}",
        f"- Procedures: {result['statistics']['procedure_count']}",
        f"- Labels: {result['statistics']['label_count']}",
        f"- Procedures without native address: {result['statistics']['procedure_without_address']}","",
        "## Objects",""]
    lines += [f"- `{name}`" for name in result["objects"]]
    lines += ["","## Limitations",""] + [f"- {x}" for x in result["limitations"]]
    (out/"REPORT.md").write_text("\n".join(lines)+"\n", encoding="utf-8")

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("input", type=Path)
    ap.add_argument("--out", type=Path, default=Path("vb6-listing-report"))
    args=ap.parse_args()
    result=parse_listing(args.input.read_text(encoding="utf-8-sig", errors="replace"))
    write_outputs(result,args.out)
    print(json.dumps(result["statistics"], ensure_ascii=False))
if __name__ == "__main__":
    main()
