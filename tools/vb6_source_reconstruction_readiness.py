#!/usr/bin/env python3
"""Rank decompiler procedures for manual VB6 reconstruction without emitting source code."""
from __future__ import annotations
import argparse,csv,json,re
from pathlib import Path
CALL_RE=re.compile(r"\b(?:call\s+)?([A-Za-z_][\w.$]*|__vba\w+|Proc_[0-9A-Fa-f]+)\s*\(",re.I)
FRAMEWORK={"err","exit","proc_004d89d0","__vbaonerror","__vbarethrow","__vbafreeobj","propbag.readproperty"}
def build(listing,profiles):
    by_address={((p.get("procedure_start_va") or "").upper().replace("0X","").zfill(8)):p for p in profiles}
    rows=[]
    for p in listing.get("procedures",[]):
        body=p.get("body",""); calls=[m.group(1) for m in CALL_RE.finditer(body)]
        unique=sorted(set(c for c in calls if c.lower() not in FRAMEWORK))
        vtable=body.count("Unknown_VTable_Call"); dispid=len(re.findall(r"DispID_",body,re.I))
        runtime=len(set(re.findall(r"\b__vba[A-Za-z0-9_]+",body,re.I)))
        logger=body.count("Proc_004D89D0"); propbag=body.count("PropBag.ReadProperty")
        exit_stub=body.count("call Exit Sub")
        profile=by_address.get((p.get("address") or "").upper().replace("0X","").zfill(8))
        if vtable or dispid: tier="COM_DISPATCH_UNRESOLVED"
        elif runtime>2: tier="RUNTIME_HELPER_REVIEW"
        elif logger and propbag and exit_stub and not unique: tier="ERROR_WRAPPER_ONLY_CANDIDATE"
        else: tier="LOWER_COM_DEPENDENCY_MANUAL_REVIEW"
        rows.append({"object":p.get("object") or "","signature":p.get("signature",""),
            "address":p.get("address") or "","address_source":p.get("address_source") or "",
            "line_start":p.get("line_start"),"line_end":p.get("line_end"),
            "body_line_count":len(body.splitlines()),"label_count":len(p.get("labels",[])),
            "lexical_call_occurrences":len(calls),"unique_nonframework_call_tokens":unique,
            "vtable_call_token_count":vtable,"dispid_token_count":dispid,"runtime_helper_name_count":runtime,
            "error_logger_token_count":logger,"propbag_read_token_count":propbag,
            "exit_stub_token_count":exit_stub,"priority_profile":bool(profile),
            "priority_profile_status":profile.get("callee_abi_status","") if profile else "",
            "reconstruction_tier":tier,"compilable_source_status":"NOT_ASSESSED"})
    order={"LOWER_COM_DEPENDENCY_MANUAL_REVIEW":0,"ERROR_WRAPPER_ONLY_CANDIDATE":1,
           "RUNTIME_HELPER_REVIEW":2,"COM_DISPATCH_UNRESOLVED":3}
    rows.sort(key=lambda x:(order[x["reconstruction_tier"]],x["body_line_count"],x["object"],x["signature"]))
    counts={}
    for row in rows: counts[row["reconstruction_tier"]]=counts.get(row["reconstruction_tier"],0)+1
    return {"format":"vb6-aud-844-source-reconstruction-readiness-v1","procedure_count":len(rows),
        "tier_counts":dict(sorted(counts.items())),"priority_profile_count":sum(x["priority_profile"] for x in rows),
        "rows":rows,"policy":["Tier is a lexical triage aid, not a semantic correctness or compilability verdict.",
        "ERROR_WRAPPER_ONLY_CANDIDATE does not prove absence of hidden behavior.",
        "COM dispatch, helper ABI and designer dependencies must be resolved before executable reconstruction.",
        "No VB6 source is synthesized by this report."]}
def main():
    ap=argparse.ArgumentParser(description=__doc__); ap.add_argument("--listing-json",required=True,type=Path)
    ap.add_argument("--profiles-csv",required=True,type=Path); ap.add_argument("--out-dir",required=True,type=Path); a=ap.parse_args()
    listing=json.loads(a.listing_json.read_text(encoding="utf-8-sig"))
    with a.profiles_csv.open(newline="",encoding="utf-8") as f: profiles=list(csv.DictReader(f))
    report=build(listing,profiles); a.out_dir.mkdir(parents=True,exist_ok=True)
    (a.out_dir/"AUD-844-SOURCE-RECONSTRUCTION-READINESS.json").write_text(json.dumps(report,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    fields=["object","signature","address","address_source","body_line_count","label_count","lexical_call_occurrences","vtable_call_token_count","dispid_token_count","runtime_helper_name_count","error_logger_token_count","propbag_read_token_count","exit_stub_token_count","priority_profile","reconstruction_tier","compilable_source_status"]
    with (a.out_dir/"AUD-844-SOURCE-RECONSTRUCTION-READINESS.csv").open("w",newline="",encoding="utf-8-sig") as f:
        w=csv.DictWriter(f,fieldnames=fields); w.writeheader()
        for row in report["rows"]: w.writerow({k:row[k] for k in fields})
    md=["# AUD-844 — Prontidão para reconstrução de fonte VB6","","Triagem lexical; não é veredito de compilabilidade nem gera código.","",
        "## Distribuição por tier",""]
    for k,v in report["tier_counts"].items(): md.append(f"- {k}: {v}")
    md += ["","## Menor dependência COM (revisão manual)",""]
    for row in report["rows"]:
        if row["reconstruction_tier"]=="LOWER_COM_DEPENDENCY_MANUAL_REVIEW":
            md.append(f"- {row['object']} | {row['signature']} | VA {row['address']} | linhas {row['body_line_count']} | chamadas {row['unique_nonframework_call_tokens']}")
    (a.out_dir/"AUD-844-SOURCE-RECONSTRUCTION-READINESS.md").write_text("\n".join(md),encoding="utf-8")
    print(json.dumps({"procedure_count":report["procedure_count"],"tier_counts":report["tier_counts"],
        "priority_profile_count":report["priority_profile_count"]},indent=2))
if __name__=="__main__": main()
