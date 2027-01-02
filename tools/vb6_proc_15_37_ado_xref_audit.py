#!/usr/bin/env python3
"""AUD-941: correlate Proc_15_37_4CFD50 indirect calls with exact ADO xrefs."""
from __future__ import annotations
import argparse, csv, json, re
from pathlib import Path

PROC = "Proc_15_37_4CFD50"
PROC_START = re.compile(r"^Public Sub " + PROC + r"\\s*$", re.I)
PROC_END = re.compile(r"^End Sub\\s*$", re.I)
LOC = re.compile(r"^\\s*loc_([0-9a-fA-F]{8}):\\s*(.*?)\\s*$")
NEW = re.compile(r"__vbaNew\\(\\s*([0-9a-fA-F]{8})h?", re.I)
VTABLE = re.compile(r"Unknown_VTable_Call\\[\\s*(eax|ebx|ecx|edx|esi|edi)\\s*\\+\\s*([0-9a-fA-F]+)h\\s*\\]", re.I)
SQL_MARKER = "Select StatusRodada From Rodadas Where ID_Rodada ="

def procedure_body(text: str) -> list[str]:
    lines=text.splitlines()
    start=next((i for i,line in enumerate(lines) if PROC_START.match(line.strip())),None)
    if start is None: raise ValueError(f"procedure {PROC} not found")
    end=next((i for i in range(start+1,len(lines)) if PROC_END.match(lines[i].strip())),None)
    if end is None: raise ValueError(f"procedure {PROC} has no End Sub")
    return lines[start+1:end]

def audit(source: str, xref_text: str) -> dict:
    body=procedure_body(source)
    descriptors=[]
    calls=[]
    sql_seen=False
    for line in body:
        loc=LOC.match(line)
        if not loc: continue
        va=loc.group(1).upper()
        instruction=loc.group(2)
        for m in NEW.finditer(instruction):
            descriptors.append({"va":va,"descriptor":"0x"+m.group(1).upper(),"instruction":instruction.strip()})
        m=VTABLE.search(instruction)
        if m:
            calls.append({"call_va":va,"receiver_register":m.group(1).upper(),"slot":"0x"+m.group(2).upper().zfill(2),"instruction":instruction.strip()})
        if SQL_MARKER.lower() in instruction.lower(): sql_seen=True
    xref=list(csv.DictReader(xref_text.splitlines()))
    by_va={r["call_va"].strip().upper().removeprefix("0X"):r for r in xref}
    matched=[]
    unmatched=[]
    for call in calls:
        key=call["call_va"]
        row=by_va.get(key)
        if row:
            declared="0x"+row["slot"].strip().upper().lstrip("0")
            declared="0x0" if declared=="0x" else declared
            if int(declared,16)!=int(call["slot"],16):
                raise ValueError(f"slot mismatch at {key}: native {call['slot']} vs ADO xref {declared}")
            matched.append({**call,"interface":row["interface"],"member":row["member"],"ado_slot":declared,"xref_status":row["status"]})
        else:
            unmatched.append(call)
    descriptor_values=sorted({d["descriptor"] for d in descriptors})
    recordset_open=any(m["interface"]=="Recordset15" and m["member"]=="Open" for m in matched)
    return {
      "format":"AUD-941-proc-15-37-ado-xref-v1",
      "status":"EXACT_CALLSITE_XREF_COMPLETED",
      "procedure":PROC,
      "native_indirect_call_count":len(calls),
      "ado_exact_match_count":len(matched),
      "not_in_ado_113_callsite_catalog_count":len(unmatched),
      "class_descriptor_references":descriptors,
      "class_descriptor_values":descriptor_values,
      "sql_statusrodada_query_observed":sql_seen,
      "ado_matches":matched,
      "unmatched_native_calls":unmatched,
      "object_identity_assessment":{
        "candidate":"ADODB.Recordset" if recordset_open and sql_seen else "unresolved",
        "confidence":"strong_candidate_not_confirmed" if recordset_open and sql_seen else "unresolved",
        "basis":"Exact Recordset15.Open callsite joined by VA and matching slot, plus a StatusRodada SELECT query in the same procedure." if recordset_open and sql_seen else "Insufficient exact ADO evidence.",
        "limitation":"0041A6EC is observed as the first argument to __vbaNew and is treated as a VB6 class descriptor reference; its descriptor-to-coclass mapping and receiver-register def-use are not resolved by this audit."
      },
      "limitations":[
        "Exact VA joins prove only the catalogued ADO callsite and slot; an unmatched call is not proof that it is non-COM or non-ADO.",
        "The source listing does not by itself prove receiver identity or complete runtime object provenance.",
        "No COM activation, application execution, or runtime pointer capture was performed."
      ]
    }

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--source",type=Path,required=True)
    ap.add_argument("--ado-xref",type=Path,required=True)
    ap.add_argument("--out-json",type=Path,required=True)
    a=ap.parse_args()
    report=audit(a.source.read_text(encoding="utf-8",errors="replace"),a.ado_xref.read_text(encoding="utf-8-sig"))
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\\n",encoding="utf-8")
    print(json.dumps({k:report[k] for k in ("status","native_indirect_call_count","ado_exact_match_count","not_in_ado_113_callsite_catalog_count","class_descriptor_values","object_identity_assessment")},indent=2))
if __name__=="__main__": main()
