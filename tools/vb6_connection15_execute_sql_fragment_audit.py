#!/usr/bin/env python3
"""AUD-953: inventory literal SQL fragments preceding proven Connection.Execute calls."""
from __future__ import annotations
import argparse,csv,json,re
from pathlib import Path
SQL_RE=re.compile(r"\b(SELECT|INSERT|UPDATE|DELETE|FROM|WHERE|JOIN|SET|VALUES|INTO|ORDER\s+BY|GROUP\s+BY)\b",re.I)
HEADER_RE=re.compile(r"^(?:Public|Private)\s+(?:Sub|Function|Property)\s+(.+)",re.I)
CALL_RE=re.compile(r"loc_([0-9A-F]{8}):\s*Unknown_VTable_Call",re.I)
EXEC_RE=re.compile(r"Unknown_VTable_Call.*\+40h",re.I)
def parse_blocks(source):
 blocks=[];cur=None
 for n,line in enumerate(source.splitlines()):
  m=HEADER_RE.match(line)
  if m:
   if cur:blocks.append(cur)
   cur={"name":m.group(1).strip(),"start":n,"lines":[]}
  if cur:cur["lines"].append((n,line))
 if cur:blocks.append(cur)
 by={}
 for b in blocks:
  for pos,line in b["lines"]:
   m=CALL_RE.search(line)
   if m:by[int(m.group(1),16)]=(b,pos,line)
 return blocks,by
def extract_sql_fragments(source,ado_csv):
 _,by=parse_blocks(source);xrefs=list(csv.DictReader(ado_csv.splitlines()))
 targets=[r for r in xrefs if r["interface"]=="Connection15" and r["member"]=="Execute"]
 if len(targets)!=17:raise ValueError(f"expected 17 Connection15.Execute xrefs, found {len(targets)}")
 out=[]
 for row in targets:
  va=int(row["call_va"],16)
  if va not in by:raise ValueError(f"missing callsite {va:08X}")
  b,pos,_=by[va];prior=[(n,l) for n,l in b["lines"] if n<pos]
  prev=max((n for n,l in prior if EXEC_RE.search(l)),default=b["start"])
  window=[(n,l) for n,l in prior if n>prev];evidence=[]
  for n,line in window:
   if (SQL_RE.search(line) or ('"' in line and any(k in line.lower() for k in ("var_","ecx =","eax =","edx =")))) and ('"' in line or SQL_RE.search(line)):
    evidence.append({"line":n+1,"text":line.strip()})
  literals=[]
  for item in evidence:
   for value in re.findall(r'"((?:[^"]|"")*)"',item["text"]):
    value=value.replace('""','"')
    if value and value not in literals:literals.append(value)
  sql=[v for v in literals if SQL_RE.search(v)]
  out.append({"call_va":row["call_va"],"procedure":b["name"],"inventory_status":row.get("status",""),
   "evidence_start_line":evidence[0]["line"] if evidence else pos+1,"evidence_end_line":pos+1,
   "sql_literal_fragments":sql,"all_string_literals":literals,"evidence_lines":evidence,
   "reconstruction_status":"FRAGMENTS_ONLY_DYNAMIC_CONCATENATION_NOT_FULLY_RECONSTRUCTED"})
 return {"format":"AUD-953-connection15-execute-sql-fragment-inventory-v1","status":"SQL_FRAGMENT_EVIDENCE_EXTRACTED",
  "counts":{"connection15_execute_calls":len(out),"calls_with_sql_fragments":sum(bool(x["sql_literal_fragments"]) for x in out),
   "calls_without_sql_fragments":sum(not x["sql_literal_fragments"] for x in out)},"calls":out,
  "limitations":["Literal-fragment inventory only; it does not claim complete SQL reconstruction.",
   "VB6 concatenation, helper return values, Variant conversions and runtime values may contribute additional SQL text.",
   "The report preserves source evidence only and does not execute SQL. Dynamic and credential-bearing values require separate review."]}
def write_outputs(r,j,c):
 j.parent.mkdir(parents=True,exist_ok=True);j.write_text(json.dumps(r,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
 with c.open("w",encoding="utf-8-sig",newline="") as f:
  fields=["call_va","procedure","inventory_status","evidence_start_line","evidence_end_line","sql_literal_fragments","all_string_literals","reconstruction_status"]
  w=csv.DictWriter(f,fieldnames=fields);w.writeheader()
  for x in r["calls"]:
   y=dict(x);y["sql_literal_fragments"]=" | ".join(y["sql_literal_fragments"]);y["all_string_literals"]=" | ".join(y["all_string_literals"])
   w.writerow({k:y[k] for k in fields})
def main():
 p=argparse.ArgumentParser(description=__doc__)
 for n in ("source","ado-xref","out-json","out-csv"):p.add_argument("--"+n,type=Path,required=True)
 a=p.parse_args();r=extract_sql_fragments(a.source.read_text(encoding="cp1252",errors="replace"),a.ado_xref.read_text(encoding="utf-8-sig"))
 write_outputs(r,a.out_json,a.out_csv);print(json.dumps({"status":r["status"],"counts":r["counts"]},indent=2))
if __name__=="__main__":main()
