#!/usr/bin/env python3
"""AUD-954: correlate Connection.Execute SQL source windows with receiver def-use, without claiming argument proof."""
from __future__ import annotations
import argparse,csv,json,re
from pathlib import Path
CALL_RE=re.compile(r"loc_([0-9A-F]{8}):\s*Unknown_VTable_Call",re.I)
HEADER_RE=re.compile(r"^(?:Public|Private)\s+(?:Sub|Function|Property)\s+(.+)",re.I)
SQL_RE=re.compile(r"\b(SELECT|INSERT|UPDATE|DELETE|FROM|WHERE|JOIN|SET|VALUES|INTO)\b",re.I)
def build_report(source, xref_text, defuse_text):
    blocks=[]; cur=None; calls={}
    for n,line in enumerate(source.splitlines(),1):
        h=HEADER_RE.match(line)
        if h:
            if cur: blocks.append(cur)
            cur={"procedure":h.group(1).strip(),"start":n,"lines":[]}
        if cur:
            cur["lines"].append((n,line))
            m=CALL_RE.search(line)
            if m: calls[int(m.group(1),16)]=(cur,n,line)
    if cur: blocks.append(cur)
    xrefs=list(csv.DictReader(xref_text.splitlines()))
    targets=[x for x in xrefs if x.get("interface")=="Connection15" and x.get("member")=="Execute"]
    defuse={int(x["call_va"],16):x for x in csv.DictReader(defuse_text.splitlines())}
    if len(targets)!=17: raise ValueError(f"expected 17 Connection15.Execute xrefs, found {len(targets)}")
    out=[]
    for x in targets:
        va=int(x["call_va"],16)
        if va not in calls or va not in defuse: raise ValueError(f"missing source/def-use evidence for {va:08X}")
        b,pos,_=calls[va]; prior=[(n,l) for n,l in b["lines"] if n<pos]
        last=max((n for n,l in prior if "Unknown_VTable_Call" in l and "+40h" in l),default=b["start"])
        context=[{"line":n,"text":l.strip()} for n,l in prior if n>last and (SQL_RE.search(l) or '"' in l or "Str" in l or "var_" in l)]
        fragments=[]
        for item in context:
            for s in re.findall(r'"((?:[^"]|"")*)"',item["text"]):
                s=s.replace('""','"')
                if s and s not in fragments: fragments.append(s)
        d=defuse[va]
        out.append({"call_va":f"0x{va:08X}","procedure":b["procedure"],"receiver_origin":d.get("receiver_origin"),
          "receiver_frame_slot":d.get("receiver_frame_slot"),"receiver_def_use_chain":d.get("def_use_chain"),
          "source_context_start":context[0]["line"] if context else pos,"execute_source_line":pos,
          "sql_literal_candidates":fragments,"context_lines":context,
          "argument_proof":"NOT_ESTABLISHED_FROM_AVAILABLE_RECEIVER_DEFUSE",
          "reason":"AUD-952 proves the COM receiver frame; the supplied evidence does not trace the BSTR SQL argument through its own stack slot to the call."})
    return {"format":"AUD-954-connection15-execute-argument-proof-gap-v1","status":"RECEIVER_PROVEN_SQL_ARGUMENT_UNRESOLVED",
      "counts":{"execute_calls":len(out),"global_receiver_proven":sum(x["receiver_origin"]=="GLOBAL_OBJECT" for x in out),
      "sql_argument_physically_proven":0,"sql_argument_unresolved":len(out)},
      "calls":out,"limitations":["Source context is not a physical argument def-use chain.","No runtime SQL is executed or inferred from nearby literals.","Exact SQL requires tracing the BSTR argument stack slot, concatenation helpers and Variant/BSTR conversions at each native callsite."]}
def main():
    p=argparse.ArgumentParser(description=__doc__)
    for n in ("source","ado-xref","execute-defuse","out-json","out-csv"): p.add_argument("--"+n,type=Path,required=True)
    a=p.parse_args(); r=build_report(a.source.read_text(encoding="cp1252",errors="replace"),a.ado_xref.read_text(encoding="utf-8-sig"),a.execute_defuse.read_text(encoding="utf-8-sig"))
    a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
    with a.out_csv.open("w",encoding="utf-8-sig",newline="") as f:
        w=csv.DictWriter(f,fieldnames=["call_va","procedure","receiver_origin","receiver_frame_slot","source_context_start","execute_source_line","sql_literal_candidates","argument_proof","reason"]);w.writeheader()
        for x in r["calls"]:
            w.writerow({**{k:x.get(k,"") for k in w.fieldnames},"sql_literal_candidates":" | ".join(x["sql_literal_candidates"])})
    print(json.dumps({"status":r["status"],"counts":r["counts"]},indent=2))
if __name__=="__main__": main()
