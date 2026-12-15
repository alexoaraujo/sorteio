#!/usr/bin/env python3
"""Read-only reconciliation of VB source declaration inventories."""
import argparse,collections,json,pathlib,re,sys
ROOT=pathlib.Path(__file__).resolve().parents[2];D=ROOT/"decompiler";S=D/"15_SORTEIO_EXE"
sys.path.insert(0,str(D/"41_MILESTONE_READINESS"))
from audit import vbp,blob,read,rows,require
DECL=re.compile(r"^\s*(?:(?:Public|Private|Friend|Static)\s+)*(Sub|Function|Property\s+(?:Get|Let|Set))\s+(\w+)\b",re.I|re.M)
def symbols(p):
    return collections.Counter((m.group(1).lower(),m.group(2).lower()) for m in DECL.finditer(read(p)))
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    aroot=D/"02_CODIGO_RECUPERADO";broot=D/"vb decompiler";proj=vbp(aroot/"Project.cloud.vbp")
    result=[]
    for item in proj["source_items"]:
        p=ROOT/item["path"];q=broot/p.name
        require(p.is_file() and q.is_file(),"source pair "+p.name)
        if blob(p)==blob(q):continue
        left,right=symbols(p),symbols(q)
        result.append({"file":p.name,"recovered_blob":blob(p),"historical_blob":blob(q),"recovered_declarations":sum(left.values()),"historical_declarations":sum(right.values()),"shared_declarations":sum((left&right).values()),"only_recovered":[[k,n,c] for (k,n),c in sorted((left-right).items())],"only_historical":[[k,n,c] for (k,n),c in sorted((right-left).items())],"decision":"REVIEW_REQUIRED_PRESERVE_BOTH"})
    mapped=rows(S/"00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv")
    missing=[r for r in mapped if not r["fonte_15"] or not (S/r["fonte_15"]).is_file()]
    require(len(mapped)==142 and len(missing)==10,"routine inventory regression")
    # Record only aggregate missing-source counts; do not recover authentication logic.
    summary={"status":"PASS_DECLARATION_RECONCILIATION","pairs":len(proj["source_items"]),"distinct_pairs":len(result),"shared_declarations":sum(x["shared_declarations"] for x in result),"only_recovered":sum(sum(r[2] for r in x["only_recovered"]) for x in result),"only_historical":sum(sum(r[2] for r in x["only_historical"]) for x in result),"missing_source_count":len(missing),"missing_source_status_counts":dict(collections.Counter(r["status"] for r in missing)),"source_files_modified":0,"semantic_promotions":0}
    (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    (out/"declarations.json").write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
