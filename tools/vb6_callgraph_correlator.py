#!/usr/bin/env python3
"""Correlate static call-graph source/target VAs with VB6 listing procedure VAs."""
from __future__ import annotations
import argparse, csv, json
from collections import Counter, defaultdict
from pathlib import Path


def norm(v):
    return (v or "").strip().upper().removeprefix("0X").zfill(8)


def correlate(listing, edges):
    by_addr=defaultdict(list)
    for p in listing.get("procedures",[]):
        a=norm(p.get("address"))
        if a and a!="00000000": by_addr[a].append(p)
    out=[]
    for e in edges:
        src=norm(e.get("procedure_va")); dst=norm(e.get("target_va"))
        if not src or src=="00000000": continue
        sources=by_addr.get(src,[])
        targets=by_addr.get(dst,[])
        # One record per edge; retain all candidate procedure signatures explicitly.
        out.append({
            "kind":(e.get("kind") or "").strip(),
            "procedure_va":src,"call_va":norm(e.get("call_va")),
            "target_va":dst,"slot":e.get("slot",""),
            "instruction_hex":e.get("instruction_hex",""),
            "basis":e.get("basis",""),"receiver_hex":e.get("receiver_hex",""),
            "source_match_count":len(sources),
            "source_matches":[{"object":p.get("object",""),"signature":p.get("signature",""),
                "address_source":p.get("address_source",""),"line_start":p.get("line_start","")} for p in sources],
            "target_match_count":len(targets),
            "target_matches":[{"object":p.get("object",""),"signature":p.get("signature",""),
                "address_source":p.get("address_source",""),"line_start":p.get("line_start","")} for p in targets],
            "source_status":"EXACT_SOURCE_VA" if sources else "SOURCE_VA_NOT_IN_LISTING",
            "target_status":"EXACT_TARGET_VA" if targets else "TARGET_VA_NOT_IN_LISTING"
        })
    counts=Counter((r["kind"],r["source_status"],r["target_status"]) for r in out)
    kinds=Counter(r["kind"] for r in out)
    return {"format":"vb6-callgraph-exact-va-correlation",
        "policy":"Exact normalized VA equality only; no name, slot, receiver or semantic inference.",
        "statistics":{"listing_unique_addresses":len(by_addr),"edge_rows":len(out),
            "edge_kinds":dict(kinds),"correlation_buckets":{
                "|".join(k):v for k,v in counts.items()},
            "source_exact_rows":sum(r["source_match_count"]>0 for r in out),
            "target_exact_rows":sum(r["target_match_count"]>0 for r in out)},
        "rows":out,"limitations":[
            "A procedure VA match does not prove the edge executes at runtime.",
            "A me_slot target is statically correlated only; receiver identity and COM dispatch remain unproven.",
            "Listing addresses from generated procedure names remain heuristic.",
            "No EXE, DLL, OCX, typelib, COM object or database is loaded or executed."]}


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("listing_json",type=Path); ap.add_argument("callgraph_csv",type=Path)
    ap.add_argument("--out",type=Path,default=Path("callgraph-correlation")); a=ap.parse_args()
    listing=json.loads(a.listing_json.read_text(encoding="utf-8"))
    with a.callgraph_csv.open(encoding="utf-8-sig",newline="") as f: edges=list(csv.DictReader(f))
    result=correlate(listing,edges); a.out.mkdir(parents=True,exist_ok=True)
    (a.out/"correlation.json").write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(result["statistics"],ensure_ascii=False))


if __name__=="__main__": main()
