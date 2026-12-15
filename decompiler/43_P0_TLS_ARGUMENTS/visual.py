#!/usr/bin/env python3
"""Distinguish ObjectInfo form-self records from actual control names."""
import argparse,collections,json,pathlib,re,sys
ROOT=pathlib.Path(__file__).resolve().parents[2];D=ROOT/"decompiler";S=D/"15_SORTEIO_EXE"
sys.path.insert(0,str(D/"41_MILESTONE_READINESS"))
from audit import read,rows,require
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    catalog=rows(S/"03_CONTRATOS/OBJECTINFO_CONTROLES_COMPLETO.csv");by=collections.defaultdict(list)
    for r in catalog:by[r["form"].casefold()].append(r)
    result=[]
    for path in sorted((D/"02_CODIGO_RECUPERADO").glob("*.frm")):
        declared={x.casefold() for x in re.findall(r"^\s*Begin\s+\S+\s+(\w+)\s*$",read(path),re.M|re.I)}
        rs=by[path.stem.casefold()]
        self_rows=[r for r in rs if r["control_id"]=="-1" and r["control_name"].casefold()=="form"]
        require(all(r["raw_0c"]=="FFFFFFFF" and not r["getter_slot"] for r in self_rows),"form-self metadata")
        expected={r["control_name"].casefold() for r in rs if r not in self_rows and r["control_name"].strip()}
        result.append({"form":path.stem,"catalog_available":bool(rs),"form_self_rows":len(self_rows),"catalog_control_names":len(expected),"matched_names":len(expected&declared),"missing_names":sorted(expected-declared),"scope":"unique declaration names only; arrays collapsed"})
    covered=[r for r in result if r["catalog_available"]]
    require(len(covered)==3 and sum(r["form_self_rows"] for r in covered)==3,"catalog scope")
    summary={"status":"PASS_FORM_SELF_CLASSIFICATION","forms":result,"catalog_covered":len(covered),"catalog_unavailable":len(result)-len(covered),"control_names":sum(r["catalog_control_names"] for r in covered),"matched_names":sum(r["matched_names"] for r in covered),"form_self_rows":sum(r["form_self_rows"] for r in covered),"visual_equivalence":False}
    (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
