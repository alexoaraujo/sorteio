#!/usr/bin/env python3
"""AUD-941: correlate Proc_15_37_4CFD50 and shared 0041A6EC uses with exact ADO xrefs."""
from __future__ import annotations
import argparse, csv, json, re
from pathlib import Path

PROC = "Proc_15_37_4CFD50"
PROC_START = re.compile(r"^Public Sub " + PROC + r"\s*$", re.I)
PROC_END = re.compile(r"^End Sub\s*$", re.I)
LOC = re.compile(r"^\s*loc_([0-9a-fA-F]{8}):\s*(.*?)\s*$")
NEW = re.compile(r"__vbaNew\(\s*([0-9a-fA-F]{8})h?", re.I)
VTABLE = re.compile(r"Unknown_VTable_Call\[\s*(eax|ebx|ecx|edx|esi|edi)\s*\+\s*([0-9a-fA-F]+)h\s*\]", re.I)
SQL_MARKER = "Select StatusRodada From Rodadas Where ID_Rodada ="

def procedure_body(text: str) -> list[str]:
    lines=text.splitlines()
    start=next((i for i,line in enumerate(lines) if PROC_START.match(line.strip())),None)
    if start is None: raise ValueError(f"procedure {PROC} not found")
    end=next((i for i in range(start+1,len(lines)) if PROC_END.match(lines[i].strip())),None)
    if end is None: raise ValueError(f"procedure {PROC} has no End Sub")
    return lines[start+1:end]

def read_xrefs(text: str) -> dict:
    return {r["call_va"].strip().upper().removeprefix("0X"):r
            for r in csv.DictReader(text.splitlines())}

def parse_call(line: str):
    loc=LOC.match(line)
    if not loc: return None
    m=VTABLE.search(loc.group(2))
    if not m: return None
    return {"call_va":loc.group(1).upper(),"receiver_register":m.group(1).upper(),
            "slot":"0x"+m.group(2).upper().zfill(2),"instruction":loc.group(2).strip()}

def join_call(call: dict, row: dict) -> dict:
    declared="0x"+row["slot"].strip().upper().lstrip("0")
    declared="0x0" if declared=="0x" else declared
    if int(declared,16)!=int(call["slot"],16):
        raise ValueError(f"slot mismatch at {call['call_va']}: native {call['slot']} vs ADO xref {declared}")
    return {**call,"interface":row["interface"],"member":row["member"],
            "ado_slot":declared,"xref_status":row["status"]}

def audit(source: str, xref_text: str) -> dict:
    body=procedure_body(source)
    xrefs=read_xrefs(xref_text)
    local_descriptors=[]
    local_calls=[]
    sql_seen=False
    for line in body:
        loc=LOC.match(line)
        if not loc: continue
        va=loc.group(1).upper()
        instruction=loc.group(2)
        for m in NEW.finditer(instruction):
            local_descriptors.append({"va":va,"descriptor":"0x"+m.group(1).upper(),"instruction":instruction.strip()})
        call=parse_call(line)
        if call: local_calls.append(call)
        if SQL_MARKER.lower() in instruction.lower(): sql_seen=True
    local_matches=[join_call(c,xrefs[c["call_va"]]) for c in local_calls if c["call_va"] in xrefs]
    local_unmatched=[c for c in local_calls if c["call_va"] not in xrefs]

    current_proc="(outside procedure)"
    descriptor_refs=[]
    all_calls=[]
    for line in source.splitlines():
        pm=re.match(r"^\s*(?:Public|Private)\s+(?:Sub|Function|Property)\s+(.+?)\s*$",line,re.I)
        if pm: current_proc=pm.group(1).strip()
        loc=LOC.match(line)
        if not loc: continue
        instruction=loc.group(2)
        for m in NEW.finditer(instruction):
            descriptor_refs.append({"va":loc.group(1).upper(),"procedure":current_proc,
                                    "descriptor":"0x"+m.group(1).upper()})
        call=parse_call(line)
        if call: all_calls.append({**call,"procedure":current_proc})
    refs_by_descriptor={}
    for ref in descriptor_refs:
        refs_by_descriptor.setdefault(ref["descriptor"],[]).append(ref)
    def summarize_descriptor(descriptor, refs):
        procedures={r["procedure"] for r in refs}
        matches=[]
        for call in all_calls:
            if call["procedure"] in procedures and call["call_va"] in xrefs:
                matches.append(join_call(call,xrefs[call["call_va"]]))
        distribution={}
        for match in matches:
            key=match["interface"]+"."+match["member"]
            distribution[key]=distribution.get(key,0)+1
        return {"descriptor":descriptor,"reference_count":len(refs),
                "procedure_count":len(procedures),"exact_ado_callsite_matches":len(matches),
                "exact_ado_matches_by_interface_member":distribution}
    target_descriptor="0x0041A6EC"
    target_usage=summarize_descriptor(target_descriptor,refs_by_descriptor.get(target_descriptor,[]))
    other_usage={descriptor:summarize_descriptor(descriptor,refs)
                 for descriptor,refs in sorted(refs_by_descriptor.items()) if descriptor!=target_descriptor}
    descriptor_values=sorted(refs_by_descriptor)
    recordset_open=any(m["interface"]=="Recordset15" and m["member"]=="Open" for m in local_matches)
    return {
      "format":"AUD-941-proc-15-37-ado-xref-v2",
      "status":"EXACT_CALLSITE_XREF_COMPLETED",
      "procedure":PROC,
      "native_indirect_call_count":len(local_calls),
      "ado_exact_match_count":len(local_matches),
      "not_in_ado_113_callsite_catalog_count":len(local_unmatched),
      "class_descriptor_references":local_descriptors,
      "class_descriptor_values":sorted({d["descriptor"] for d in local_descriptors}),
      "sql_statusrodada_query_observed":sql_seen,
      "ado_matches":local_matches,
      "unmatched_native_calls":local_unmatched,
      "shared_descriptor_usage":{
        **target_usage,
        "interpretation":"Counts are restricted to procedures that explicitly instantiate this exact descriptor (0x0041A6EC); other class descriptors are excluded. ADO callsite joins are corroborative and do not prove descriptor-to-coclass or receiver identity."
      },
      "other_class_descriptor_usage":other_usage,
      "object_identity_assessment":{
        "candidate":"ADODB.Recordset" if recordset_open and sql_seen else "unresolved",
        "confidence":"strong_candidate_not_confirmed" if recordset_open and sql_seen else "unresolved",
        "basis":"Exact Recordset15.Open callsite joined by VA and matching slot in the target procedure, a StatusRodada SELECT query, and repeated use of the same __vbaNew descriptor across procedures containing ADO Recordset.Open callsites." if recordset_open and sql_seen else "Insufficient exact ADO evidence.",
        "limitation":"0041A6EC is observed as the first argument to __vbaNew and is treated as a VB6 class descriptor reference; its descriptor-to-coclass mapping and receiver-register def-use are not resolved by this audit."
      },
      "limitations":[
        "Exact VA joins prove only catalogued ADO callsites and slots; an unmatched call is not proof that it is non-COM or non-ADO.",
        "Shared descriptor use across procedures is corroborative, not a direct descriptor-to-coclass mapping.",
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
    a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:report[k] for k in ("status","native_indirect_call_count","ado_exact_match_count","not_in_ado_113_callsite_catalog_count","shared_descriptor_usage","object_identity_assessment")},indent=2))
if __name__=="__main__": main()
