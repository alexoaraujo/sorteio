#!/usr/bin/env python3
"""Reproducible readiness review for milestones 05–12; no execution of originals."""
import argparse, csv, hashlib, json, pathlib, re, struct, sys
ROOT=pathlib.Path(__file__).resolve().parents[2]
D=ROOT/"decompiler"; S=D/"15_SORTEIO_EXE"; C=D/"21_RECOVERY_CONTROL"
def j(p): return json.loads(p.read_text(encoding="utf-8-sig"))
def read(p): return p.read_bytes().decode("latin-1")
def blob(p):
    b=p.read_bytes(); return hashlib.sha1(f"blob {len(b)}\0".encode()+b).hexdigest()
def rows(p):
    with p.open(encoding="utf-8-sig",newline="") as f:return list(csv.DictReader(f))
def require(ok,msg):
    if not ok: raise ValueError(msg)
def vbp(p):
    items=[]; refs=[]; objects=[]
    for line in read(p).splitlines():
        if "=" not in line:continue
        k,v=line.split("=",1); k=k.strip().lower()
        if k in ("module","class","form","designer","usercontrol"):
            rel=v.split(";",1)[-1].strip().replace("\\","/")
            file=(p.parent/rel).resolve()
            require(file.is_relative_to(ROOT),"VBP path outside repo")
            items.append({"kind":k,"path":file.relative_to(ROOT).as_posix(),"present":file.is_file()})
        elif k=="reference":
            parts=v.split("#")
            if len(parts)>=4:
                file=(p.parent/parts[3].replace("\\","/")).resolve()
                refs.append({"path":str(file.relative_to(ROOT)) if file.is_relative_to(ROOT) else parts[3],"present":file.is_file() and file.is_relative_to(ROOT)})
        elif k=="object":objects.append(v.split(";")[-1].strip())
    return {"path":p.relative_to(ROOT).as_posix(),"counts":{k:sum(x["kind"]==k for x in items) for k in ("module","class","form","designer","usercontrol")},"missing_sources":[x for x in items if not x["present"]],"references":refs,"ocx_registration_unverified":objects,"source_items":items}
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    rm=j(C/"roadmap.json");cp=j(C/"marco05_checkpoint.json");prior=cp["ordered_cache_receiver_audit"]
    require(prior["status"]=="PASS_ORDERED_STATIC_AUDIT" and cp["dsx_pending"]==23,"prior checkpoint")
    sys.path.insert(0,str(D/"35_P0_STARTUP_STORAGE"))
    from startup_storage import PEImage,blob as pe_blob,own,import_at
    import capstone as cs
    rt=PEImage(D/"sorteio_original/MSVBVM60.DLL")
    require(pe_blob(rt)==prior["blobs"]["runtime"],"runtime original")
    site=0x6604B0C1; raw=rt.read_raw(site,5)
    require(raw[0] in (0xe8,0xe9) and (site+5+struct.unpack_from("<i",raw,1)[0])&0xffffffff==0x6606E544,"raw rel32 target")
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True
    def listing(start,length):
        return [{"va":f"{i.address:08X}","bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str} for i in md.disasm(rt.read_raw(start,length),start)]
    # Candidate starts not promoted to function entry or runtime path.
    caller={"site":"6604B0C1","opcode":raw[:1].hex(),"bytes":raw.hex(),"target":"6606E544","from_site":listing(site,64),"context_helper_candidate":"66005887","selector":"6610E470","helper_prefix":listing(0x66005887,96),"selector_raw":rt.read_raw(0x6610E470,32).hex(),"runtime_confirmed":False}
    helper=own.structural_cfg(rt,0x66005887,[(0x66005887,0x660058B8)],budget=128)
    require(not helper["stops"] and not helper["budget_exhausted"],"context helper CFG")
    caller["helper_cfg"]={"instructions":len(helper["instructions"]),"edges":len(helper["edges"]),"stops":helper["stops"]}
    caller["helper_iat"]=list(import_at(rt,0x660010B8))
    projects=[vbp(p) for p in (D/"02_CODIGO_RECUPERADO/Project.vbp",D/"vb decompiler/Project.vbp",S/"06_EQUIVALENCIA/SorteioEquivalencia.vbp")]
    cloud_projects=[vbp(D/p/"Project.cloud.vbp") for p in ("02_CODIGO_RECUPERADO","vb decompiler")]
    require(all(not p["missing_sources"] and all(r["present"] for r in p["references"]) for p in cloud_projects),"cloud VBP source/reference existence")
    m=j(S/"06_EQUIVALENCIA/MANIFESTO_TESTES.json")
    tests=m["original_tests"]+m["additional_test_modules"]
    hashes=[{"path":r["path"],"present":(S/r["path"]).is_file(),"matches":(S/r["path"]).is_file() and blob(S/r["path"])==r["blob"]} for r in tests]
    counts={"suites":len(m["suites"]),"assertion_sites":m["assertion_sites"],"expected_evaluations":m["expected_evaluations"],"suite_assertion_sum":sum(x["count"] for x in m["suites"]),"suite_expected_sum":sum(x["expected"] for x in m["suites"]),"compiled":m["compiled"],"executed":m["executed"],"certified":m["original_equivalence_certified"],"test_hashes":hashes}
    require(not m["compiled"] and not m["executed"] and not m["original_equivalence_certified"],"unexpected certification state; review manually")
    visual=[]
    for p in sorted((D/"02_CODIGO_RECUPERADO").glob("*.frm")):
        refs=[]
        for match in re.finditer(r'"([^"\r\n]+\.frx)"\s*:\s*([0-9a-fA-F]+)',read(p),re.I):
            f=(p.parent/match.group(1)).resolve(); off=int(match.group(2),16)
            present=f.is_relative_to(ROOT) and f.is_file()
            refs.append({"file":match.group(1),"offset":off,"present":present,"offset_in_file":present and off<f.stat().st_size})
        visual.append({"form":p.name,"frx_references":len(refs),"out_of_bounds_or_missing":[x for x in refs if not x["offset_in_file"]]})
    mirror=[{"name":pathlib.Path(x["path"]).name,"match":(D/"vb decompiler"/pathlib.Path(x["path"]).name).is_file() and blob(ROOT/x["path"])==blob(D/"vb decompiler"/pathlib.Path(x["path"]).name)} for x in projects[0]["source_items"] if x["present"]]
    sync=j(S/"06_EQUIVALENCIA/VALIDACAO_SINCRONIZACAO_VB_DECOMPILER.json")
    sql=j(D/"11_SQL/dbbingo_postgresql_dump_audit_20261215.json")
    report={"status":"PASS_READINESS_AUDIT","semantic_status":"PARTIAL","caller":caller,"projects":projects,"cloud_projects":cloud_projects,"equivalence":counts,"visual":visual,"mirror":mirror,"sql_audit_snapshot":sql,"historical_sync_scope":sync["scope"],"historical_sync_checks":sync["passed"],"milestones":[{"id":x["id"],"state":x["state"]} for x in rm["milestones"]],"aws_authenticated":False,"original_executed":False}
    (out/"readiness.json").write_text(json.dumps(report,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
    summary={"status":report["status"],"caller":caller,"projects":[{k:v for k,v in p.items() if k!="source_items"} for p in projects],"cloud_projects":[{k:v for k,v in p.items() if k!="source_items"} for p in cloud_projects],"test_manifest":{k:v for k,v in counts.items() if k!="test_hashes"},"test_hashes_matched":sum(x["matches"] for x in hashes),"test_hashes_total":len(hashes),"test_hash_mismatches":[x for x in hashes if not x["matches"]],"forms":len(visual),"frx_refs":sum(x["frx_references"] for x in visual),"frx_issues":sum(len(x["out_of_bounds_or_missing"]) for x in visual),"mirror_matches":sum(x["match"] for x in mirror),"mirror_total":len(mirror),"dsx_pending":23,"sql_live_restore":False,"vb6_compiled":False,"vb6_executed":False,"milestones":report["milestones"]}
    (out/"summary.json").write_text(json.dumps(summary,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
    mdlines=["# Painel de prontidão dos marcos","", "| Marco | Estado registrado |","| --- | --- |"]+[f"| {x['id']} | {x['state']} |" for x in rm["milestones"]]
    mdlines+=["",f"Suítes VB6: {counts['suites']}; avaliações previstas: {counts['expected_evaluations']}; executadas: 0.",f"Formulários: {len(visual)}; FRX referências: {summary['frx_refs']}; inconsistências de existência/limite: {summary['frx_issues']}.",f"Espelho: {summary['mirror_matches']}/{summary['mirror_total']} arquivos iguais por blob Git.",f"Hashes de testes: {summary['test_hashes_matched']}/{summary['test_hashes_total']}.","", "Auditoria estática. Não comprova compilação, equivalência, interface visual em execução ou restauração SQL."]
    (out/"dashboard.md").write_text("\n".join(mdlines)+"\n",encoding="utf-8")
    print(json.dumps(summary,indent=2,ensure_ascii=False))
if __name__=="__main__":main()
