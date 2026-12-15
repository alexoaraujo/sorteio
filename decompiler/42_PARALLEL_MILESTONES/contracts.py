#!/usr/bin/env python3
"""Readiness contracts and non-destructive source reconciliation; no VB6 or SQL execution."""
import argparse,collections,csv,hashlib,json,pathlib,re,sys
ROOT=pathlib.Path(__file__).resolve().parents[2];D=ROOT/"decompiler";S=D/"15_SORTEIO_EXE"
sys.path.insert(0,str(D/"41_MILESTONE_READINESS"))
from audit import vbp,blob,read,rows,j,require
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    m=j(S/"06_EQUIVALENCIA/MANIFESTO_TESTES.json")
    require(not m["compiled"] and not m["executed"] and not m["original_equivalence_certified"],"manual review certification change")
    main=read(S/"06_EQUIVALENCIA/basEquivMain.bas")
    matches=re.findall(r'Private Sub Suite(\d+)\(\)(.*?)End Sub',main,re.S|re.I)
    suite_rows=[]
    for idx,body in matches:
        name=re.search(r'NomeSuite\s*=\s*"([^"]+)"',body).group(1)
        count=int(re.search(r'Total\s*-\s*InicioSuite\s*<>\s*(\d+)',body).group(1))
        require(re.search(r'^\s*'+re.escape(name)+r'\s*$',body,re.M) is not None,"suite call "+name)
        suite_rows.append({"order":int(idx),"entry":name,"expected":count})
    require([(x["entry"],x["expected"]) for x in suite_rows]==[(x["entry"],x["expected"]) for x in m["suites"]],"suite manifest agreement")
    require(sum(x["expected"] for x in suite_rows)==m["expected_evaluations"]==1470,"evaluation total")
    eq=vbp(S/"06_EQUIVALENCIA/SorteioEquivalencia.vbp")
    require(not eq["missing_sources"],"equivalence references")
    project_entries={x["path"] for x in eq["source_items"]}
    mapped=rows(S/"00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv")
    require(len(mapped)==len({x["va"] for x in mapped})==142,"unique routine map")
    status=collections.Counter(x["status"] for x in mapped)
    source_refs=[{"va":x["va"],"status":x["status"],"source":x["fonte_15"],"exists":bool(x["fonte_15"]) and (S/x["fonte_15"]).is_file(),"in_equivalence_vbp":bool(x["fonte_15"]) and (S/x["fonte_15"]).relative_to(ROOT).as_posix() in project_entries} for x in mapped]
    A=D/"02_CODIGO_RECUPERADO"; B=D/"vb decompiler"
    projects=[vbp(p/"Project.cloud.vbp") for p in (A,B)]
    orig={p.name.casefold():p for p in (D/"sorteio_original").iterdir() if p.is_file()}
    ocx=[]
    for n in projects[0]["ocx_registration_unverified"]:
        p=orig.get(n.casefold());ocx.append({"name":n,"present":p is not None,"blob":blob(p) if p else None})
    require(all(x["present"] for x in ocx),"OCX file availability")
    diffs=[]
    for x in projects[0]["source_items"]:
        p=ROOT/x["path"];q=B/p.name
        require(p.is_file() and q.is_file(),"source pair "+p.name)
        diffs.append({"file":p.name,"recovered_blob":blob(p),"historical_blob":blob(q),"equal":blob(p)==blob(q),"decision":"PRESERVE_BOTH_VARIANTS" if blob(p)!=blob(q) else "IDENTICAL"})
    # Compare form declaration names only, not event bodies or dynamic controls.
    controls=rows(S/"03_CONTRATOS/OBJECTINFO_CONTROLES_COMPLETO.csv")
    by_form=collections.defaultdict(list)
    for x in controls:by_form[x["form"].casefold()].append(x)
    form_rows=[]
    for p in sorted(A.glob("*.frm")):
        declared={x.casefold() for x in re.findall(r'^\s*Begin\s+\S+\s+(\w+)\s*$',read(p),re.M|re.I)}
        expected={x["control_name"].casefold() for x in by_form[p.stem.casefold()] if x["control_name"].strip()}
        form_rows.append({"form":p.stem,"declared_names":len(declared),"catalog_names":len(expected),"matched_names":len(expected&declared),"catalog_not_in_declarations":sorted(expected-declared),"scope":"name-only, arrays collapsed; not visual equivalence"})
    sql=j(D/"11_SQL/dbbingo_postgresql_dump_audit_20261215.json")
    cp=j(D/"21_RECOVERY_CONTROL/marco05_checkpoint.json")
    require(sql["counts"]["tables"]==cp["dbbingo_mdf_schema_audit"]["tables"]==177,"catalog table totals")
    require(sql["counts"]["columns"]==cp["dbbingo_mdf_schema_audit"]["columns"]==1279,"catalog column totals")
    summary={"status":"PASS_PARALLEL_STATIC_CONTRACTS","vb6":{"ocx_files":ocx,"compiler_verified":False,"registration_verified":False},"translation":{"mapped":len(mapped),"status_counts":dict(status),"source_refs_existing":sum(x["exists"] for x in source_refs),"mapped_into_equivalence_vbp":sum(x["in_equivalence_vbp"] for x in source_refs)},"visual":{"forms":form_rows,"dynamic_verified":False},"sql":{"tables":177,"columns":1279,"schema_totals_match":True,"restored":False,"procedure_bodies_verified":False},"equivalence":{"suites":len(suite_rows),"expected":1470,"executed":0,"harness_contract_matches":True},"sync":{"pairs":len(diffs),"equal":sum(x["equal"] for x in diffs),"preserved_distinct":sum(not x["equal"] for x in diffs)},"semantic_promotions":0}
    for name,obj in (("summary",summary),("source_map",source_refs),("reconciliation",diffs),("suite_contracts",suite_rows)):
        (out/(name+".json")).write_text(json.dumps(obj,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
    print(json.dumps(summary,indent=2,ensure_ascii=False))
if __name__=="__main__":main()
