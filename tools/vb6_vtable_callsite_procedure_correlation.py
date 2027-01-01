#!/usr/bin/env python3
"""Correlate AUD-850 native callsites with decompiler procedure address intervals.

The listing supplies procedure entry labels. A callsite is assigned only when it
falls in the half-open interval [entry, next entry); the final procedure has no
end boundary and is therefore marked unbounded_by_next_listing_entry.
"""
from __future__ import annotations
import argparse, csv, json, re
from pathlib import Path

OBJECT = re.compile(r"^Object:\s*(.+?)\s*$")
PROC = re.compile(r"^(?:Private|Public)\s+(.+?)\s+Address:\s*([0-9A-Fa-f]{6,8})\s*$", re.I)

def parse_procedures(text: str):
    current_object = ""
    procedures = []
    for line_no, raw in enumerate(text.splitlines(), 1):
        obj = OBJECT.match(raw.strip())
        if obj:
            current_object = obj.group(1)
            continue
        m = PROC.match(raw.strip())
        if m:
            procedures.append({"procedure_name":m.group(1).strip(),
                "object_name":current_object,"start_va":int(m.group(2),16),
                "start_va_hex":m.group(2).upper().zfill(8),"listing_line":line_no})
    procedures.sort(key=lambda p:p["start_va"])
    # Duplicate entry addresses cannot define an unambiguous interval.
    for i,p in enumerate(procedures):
        same = [q for q in procedures if q["start_va"] == p["start_va"]]
        p["duplicate_entry_address"] = len(same) > 1
        later = [q for q in procedures if q["start_va"] > p["start_va"]]
        p["next_start_va"] = later[0]["start_va"] if later else None
    return procedures

def correlate(listing_text: str, inventory: dict):
    procs=parse_procedures(listing_text)
    results=[]
    for call in inventory.get("candidate_calls",[]):
        va=int(call["call_va"],16)
        prior=[p for p in procs if p["start_va"] <= va]
        p=prior[-1] if prior else None
        if p is None:
            status="NO_PRECEDING_LISTING_PROCEDURE"
        elif p["duplicate_entry_address"]:
            status="AMBIGUOUS_DUPLICATE_PROCEDURE_ENTRY"
        elif p["next_start_va"] is not None and va >= p["next_start_va"]:
            status="OUTSIDE_PROCEDURE_INTERVAL"
        else:
            status="ASSIGNED_BY_LISTING_ENTRY_INTERVAL"
        results.append({
            "call_va":call["call_va"],"receiver_register":call.get("receiver_register",""),
            "vtable_byte_offset":call.get("vtable_byte_offset",""),
            "object_name":p["object_name"] if p and status=="ASSIGNED_BY_LISTING_ENTRY_INTERVAL" else "",
            "procedure_name":p["procedure_name"] if p and status=="ASSIGNED_BY_LISTING_ENTRY_INTERVAL" else "",
            "procedure_start_va":p["start_va_hex"] if p else "",
            "next_procedure_start_va":(p["next_start_va"] and f"{p['next_start_va']:08X}") if p else "",
            "listing_line":p["listing_line"] if p else "",
            "correlation_status":status,
            "identity_caveat":"Address-interval association only; does not identify the vtable interface or member."
        })
    counts={}
    for row in results: counts[row["correlation_status"]]=counts.get(row["correlation_status"],0)+1
    return {"format":"AUD-851-vtable-callsite-procedure-correlation-v1",
        "target_offset":inventory.get("target_offset",""),
        "procedure_entry_count":len(procs),"callsite_count":len(results),
        "assigned_count":counts.get("ASSIGNED_BY_LISTING_ENTRY_INTERVAL",0),
        "status_counts":counts,"callsites":results,
        "limitations":[
            "Procedure intervals are inferred from consecutive entry addresses in the supplied decompiler listing.",
            "The listing may omit compiler-generated code, aliases, or procedures; the final entry has no inferred end boundary.",
            "A callsite-to-procedure interval match does not prove the source-level method or COM member identity.",
            "Linear disassembly may contain data decoded as instructions; AUD-850 limitations remain applicable."
        ]}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--listing",required=True,type=Path)
    ap.add_argument("--inventory",required=True,type=Path)
    ap.add_argument("--out-csv",required=True,type=Path)
    ap.add_argument("--out-json",required=True,type=Path)
    a=ap.parse_args()
    report=correlate(a.listing.read_text(encoding="utf-8",errors="replace"),
                     json.loads(a.inventory.read_text(encoding="utf-8")))
    a.out_csv.parent.mkdir(parents=True,exist_ok=True)
    fields=["call_va","receiver_register","vtable_byte_offset","object_name","procedure_name","procedure_start_va","next_procedure_start_va","listing_line","correlation_status","identity_caveat"]
    with a.out_csv.open("w",newline="",encoding="utf-8") as f:
        w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(report["callsites"])
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:report[k] for k in ("target_offset","procedure_entry_count","callsite_count","assigned_count","status_counts")},indent=2))
if __name__=="__main__": main()
