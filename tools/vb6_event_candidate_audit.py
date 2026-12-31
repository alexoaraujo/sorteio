#!/usr/bin/env python3
"""Audit MethodLinks labels and optional event-name literals in decompiler listing."""
from __future__ import annotations
import argparse, csv, hashlib, io, json, re
from collections import Counter
from pathlib import Path

EVENT_SUFFIX = re.compile(
    r"_(?:Click|DblClick|KeyPress|KeyDown|KeyUp|Change|GotFocus|LostFocus|"
    r"MouseDown|MouseUp|MouseMove|Timer|Load|Unload|Activate|Resize|"
    r"Initialize|CloseUp|AfterDelete|HeadClick)$", re.IGNORECASE)
# Exact lexical predicate used by historical Workflow49 resources_events.py.
# This reproduces its aggregate metric only; it is not a dispatch detector.
WORKFLOW49_EVENT_NAME = re.compile(
    r"_(?:UnknownEvent_\d+|Click|Load|Unload|Timer|Change|KeyPress|DblClick)$",
    re.IGNORECASE)
QUOTED = re.compile(r'"([^"\r\n]{1,120})"')


def norm_va(value: str) -> str:
    return (value or "").strip().upper().removeprefix("0X").lstrip("0")


def audit(path: Path, listing_path: Path | None = None) -> dict:
    raw = path.read_bytes()
    rows = list(csv.DictReader(io.StringIO(raw.decode("utf-8-sig"), newline="")))
    native = [r for r in rows if r.get("kind") == "native_jmp"]
    procedures = {}
    listing_sha = None
    if listing_path:
        listing_raw = listing_path.read_bytes()
        listing_sha = hashlib.sha256(listing_raw).hexdigest()
        listing = json.loads(listing_raw.decode("utf-8-sig"))
        procedures = {norm_va(p.get("address", "")): p for p in listing.get("procedures", [])}
    records = []
    for row in native:
        name = row.get("manifest_name", "")
        if "_UnknownEvent_" in name:
            lexical_class = "unknown_event_placeholder"
        elif EVENT_SUFFIX.search(name):
            lexical_class = "event_like_name"
        else:
            lexical_class = "non_event_or_procedure_name"
        item = {"form":row.get("form",""),"index":row.get("index",""),
                "slot_candidate":row.get("slot_candidate",""),
                "target_va":row.get("target_va","").upper(),
                "manifest_name":name,"basis":row.get("basis",""),
                "lexical_class":lexical_class,
                "workflow49_name_candidate":bool(WORKFLOW49_EVENT_NAME.search(name))}
        if listing_path:
            proc = procedures.get(norm_va(row.get("target_va", "")))
            literals = [s for s in QUOTED.findall(proc.get("body", "")) if EVENT_SUFFIX.search(s)] if proc else []
            item["listing_procedure_found"] = proc is not None
            item["listing_procedure_signature"] = proc.get("signature", "") if proc else ""
            item["body_event_name_literals"] = sorted(set(literals))
            item["body_event_literal_candidate"] = literals[0] if len(set(literals)) == 1 else ""
        records.append(item)
    workflow49_candidates = [r for r in records if r["workflow49_name_candidate"]]
    result = {
        "schema":"vb6-methodlinks-event-candidate-audit-v3",
        "input":path.name,"input_sha256":hashlib.sha256(raw).hexdigest(),
        "rows_total":len(rows),"native_jmp_rows":len(native),
        "unique_native_target_vas":len({r["target_va"] for r in records}),
        "lexical_class_counts":dict(sorted(Counter(r["lexical_class"] for r in records).items())),
        "workflow49_name_candidate_count":len(workflow49_candidates),
        "workflow49_name_candidate_forms":dict(sorted(Counter(r["form"] for r in workflow49_candidates).items())),
        "forms":dict(sorted(Counter(r["form"] for r in records).items())),
        "records":records,
        "limitations":[
            "A native_jmp row is a static MethodLinks pointer/target record.",
            "Names and suffixes are lexical labels, not proof of event dispatch.",
            "The Workflow49 metric is reproduced with its exact historical name regex; this remains a name-only candidate count.",
            "A quoted event-like string in pseudocode is only a candidate name, not proof of a binding or runtime dispatch.",
            "UnknownEvent placeholders do not identify the event kind without corroborating evidence.",
            "No binary, DLL, OCX, typelib, COM object, or original application is loaded or executed."
        ]}
    if listing_path:
        result["listing_input"] = listing_path.name
        result["listing_sha256"] = listing_sha
        result["listing_procedures_found"] = sum(bool(r.get("listing_procedure_found")) for r in records)
        result["records_with_single_event_literal_candidate"] = sum(bool(r.get("body_event_literal_candidate")) for r in records)
        result["unknown_event_records_with_single_literal_candidate"] = sum(
            r["lexical_class"] == "unknown_event_placeholder" and bool(r.get("body_event_literal_candidate")) for r in records)
    return result


def main() -> int:
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("csv",type=Path,help="FORM_METHODLINKS_V4.csv")
    ap.add_argument("--listing",type=Path,help="optional listing.json")
    ap.add_argument("--json",type=Path,help="write full JSON report")
    ap.add_argument("--csv-out",type=Path,help="write classified records CSV")
    args=ap.parse_args(); result=audit(args.csv,args.listing)
    if args.json: args.json.write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    if args.csv_out:
        fields=list(result["records"][0]) if result["records"] else ["form","index","slot_candidate","target_va","manifest_name","basis","lexical_class","workflow49_name_candidate"]
        with args.csv_out.open("w",encoding="utf-8-sig",newline="") as f:
            w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(result["records"])
    print(json.dumps({k:v for k,v in result.items() if k!="records"},ensure_ascii=False,indent=2))
    return 0
if __name__=="__main__": raise SystemExit(main())
