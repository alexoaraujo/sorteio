#!/usr/bin/env python3
"""Build a provenance-preserving VA register from VB6 listing and static edge tables."""
from __future__ import annotations
import argparse,csv,json
from collections import defaultdict
from pathlib import Path

def n(v): return (v or "").strip().upper().removeprefix("0X").zfill(8)

def build(listing,call_edges,methodlinks):
    by_va=defaultdict(list)
    for p in listing.get("procedures",[]):
        va=n(p.get("address"))
        if va!="00000000": by_va[va].append(p)
    sources=defaultdict(list); targets=defaultdict(list)
    for e in call_edges:
        src=n(e.get("procedure_va")); dst=n(e.get("target_va"))
        if src!="00000000": sources[src].append(e)
        if dst!="00000000": targets[dst].append(e)
    links=defaultdict(list)
    for m in methodlinks:
        if n(m.get("kind"))=="NATIVE_JMP" and n(m.get("target_va"))!="00000000":
            links[n(m.get("target_va"))].append(m)
    vas=sorted(set(by_va)|set(sources)|set(targets)|set(links))
    rows=[]
    for va in vas:
        procs=by_va.get(va,[])
        src=sources.get(va,[]); dst=targets.get(va,[]); ml=links.get(va,[])
        rows.append({
          "va":va,"listing_procedure_count":len(procs),
          "listing_procedures":[{"object":p.get("object",""),"signature":p.get("signature",""),
             "address_source":p.get("address_source",""),"line_start":p.get("line_start","")} for p in procs],
          "address_provenance":sorted({p.get("address_source","") for p in procs}),
          "callgraph_source_edges":len(src),"callgraph_target_edges":len(dst),
          "callgraph_edge_kinds":sorted({e.get("kind","") for e in src+dst}),
          "methodlink_native_jmp_rows":len(ml),
          "methodlink_forms":sorted({m.get("form","") for m in ml if m.get("form")}),
          "methodlink_manifest_names":sorted({m.get("manifest_name","") for m in ml if m.get("manifest_name")}),
          "evidence_status":"LISTING_COMMENT_ADDRESS" if any(p.get("address_source")=="signature_comment" for p in procs)
             else "LISTING_HEURISTIC_ADDRESS" if procs else "EDGE_OR_METHODLINK_VA_ONLY"
        })
    return {"format":"vb6-va-provenance-register","policy":"Address-level joins only; no semantic or runtime inference.",
      "statistics":{"unique_va":len(rows),"listing_va":len(by_va),
        "signature_comment_va":sum(any(p.get("address_source")=="signature_comment" for p in ps) for ps in by_va.values()),
        "heuristic_listing_va":sum(any(p.get("address_source")=="procedure_name" for p in ps) for ps in by_va.values()),
        "va_with_callgraph_source":sum(bool(sources.get(v)) for v in vas),
        "va_with_callgraph_target":sum(bool(targets.get(v)) for v in vas),
        "va_with_methodlinks":sum(bool(links.get(v)) for v in vas)},
      "rows":rows,"limitations":["VA co-occurrence does not establish procedure semantics or runtime execution.",
        "MethodLinks rows are included only for kind NATIVE_JMP.",
        "Generated procedure-name addresses remain heuristic and must be independently verified."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("listing_json",type=Path);ap.add_argument("callgraph_csv",type=Path);ap.add_argument("methodlinks_csv",type=Path)
    ap.add_argument("--out",type=Path,default=Path("va-register"));a=ap.parse_args()
    listing=json.loads(a.listing_json.read_text(encoding="utf-8"))
    with a.callgraph_csv.open(encoding="utf-8-sig",newline="") as f: cg=list(csv.DictReader(f))
    with a.methodlinks_csv.open(encoding="utf-8-sig",newline="") as f: ml=list(csv.DictReader(f))
    result=build(listing,cg,ml);a.out.mkdir(parents=True,exist_ok=True)
    (a.out/"va-register.json").write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    fields=["va","listing_procedure_count","address_provenance","callgraph_source_edges","callgraph_target_edges","callgraph_edge_kinds","methodlink_native_jmp_rows","methodlink_forms","methodlink_manifest_names","evidence_status"]
    with (a.out/"va-register.csv").open("w",encoding="utf-8-sig",newline="") as f:
        w=csv.DictWriter(f,fieldnames=fields);w.writeheader()
        for row in result["rows"]:
            w.writerow({k:";".join(row[k]) if isinstance(row[k],list) else row[k] for k in fields})
    print(json.dumps(result["statistics"],ensure_ascii=False))
if __name__=="__main__":main()
