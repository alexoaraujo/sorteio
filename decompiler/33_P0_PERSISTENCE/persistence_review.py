#!/usr/bin/env python3
"""Reconcile historical binders, CFG provenance, and persistence contracts; no semantic promotion."""
import argparse,collections,json,pathlib,sqlite3,sys,tempfile,zipfile,shutil,uuid
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/32_P0_QI_LIFETIME"))
import qi_review as qi
from qi_review import own,prior,cfg,require,PEImage,methodlinks,rows,CONTRACTS,download,members,read_json,sha,write,read32
import capstone as cs
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM
PIN=json.loads((HERE/"pin.json").read_text())
LOCK=json.loads((HERE/"body_lock.json").read_text())
C=json.loads((HERE/"candidate_reconciliation.json").read_text())
def classify(instruction,kind):
    if kind=="independent_binder" and instruction.startswith("call "):return "historical_binder"
    if instruction.startswith("ljmp "):return "non_argument_far_jump"
    if instruction.startswith("retf "):return "non_argument_far_return"
    return "unresolved_operand"
def focused_calls(img,entry,end):
    f=own.structural_cfg(img,entry,[(entry,end)],budget=10000)
    return {"entry":entry,"instructions":len(f["instructions"]),"calls":f["calls"],"stops":f["stops"],"budget_exhausted":f["budget_exhausted"],"returns":f["returns"]}
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    rt=PEImage(ROOT/LOCK["source_path"]);exe=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe");de=PEImage(ROOT/"decompiler/sorteio_original/MSDERUN.DLL")
    prior.LOCK=LOCK;locks=prior.audit_locks(rt)
    for r in C["iid_values"]:require(rt.read_raw(r["va"],16).hex()==r["bytes"] and str(uuid.UUID(bytes_le=bytes.fromhex(r["bytes"]))).upper()==r["iid"],"IID bytes")
    require(prior.rel32(rt.read(0x6607cd25,5),0x6607cd25)==0x6607ca7d,"stream call")
    with tempfile.TemporaryDirectory() as tmp:
        with zipfile.ZipFile(download(PIN["artifact"],pathlib.Path(tmp))) as z:
            require(len(members(z))==11 and z.testzip() is None,"source ZIP CRC")
            old=read_json(z,"summary.json");pending=read_json(z,"dsx_pending.json");res=read_json(z,"residual_reverse.json");streams=read_json(z,"stream_contexts.json");primary=read_json(z,"primary_qi_cfg.json")
            require(old["dsx_pending"]==23 and old["residual_reverse_entry_candidates"]==1 and old["dsx_commands_with_operand_observations"]==6,"source scope")
            with z.open("recovery.sqlite") as src,(out/"recovery.sqlite").open("wb") as dst:shutil.copyfileobj(src,dst)
    db=sqlite3.connect(out/"recovery.sqlite")
    try:
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","source integrity")
        for name,img in (("MSVBVM60.DLL",rt),("Sorteio.exe",exe),("MSDERUN.DLL",de)):
            require(db.execute("SELECT count(*) FROM batch_checkpoints WHERE target=? AND json_extract(data,'$.source_sha256')=?",("decompiler/sorteio_original/"+name,img.sha)).fetchone()[0]==3,"PE identity")
        for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
            if not path.endswith("/ULTIMO_PONTO.md"):require(sha(ROOT/path)==h,"historical evidence changed")
        historical={(int(r["site"],16),int(r["target"],16),r["id"]) for r in rows(CONTRACTS/"DSX_INDIRETAS_BINDERS.csv")}
        expected={r["va"]:r for r in C["observations"]}
        results=[]
        for row in pending:
            for kind,items in row["operand_observations"].items():
                for obs in items:
                    va=obs["va"];r=expected[va];raw=bytes.fromhex(obs["bytes"])
                    require(row["id"]==r["id"] and raw.hex()==r["bytes"] and exe.read(va,len(raw))==raw,"observation bytes")
                    classification=classify(obs["instruction"],kind)
                    require(classification==r["classification"],"operand role")
                    item={**r,"instruction":obs["instruction"],"source_kind":kind}
                    if classification=="historical_binder":
                        require(prior.rel32(raw,va)==r["target"] and (va,r["target"],r["id"]) in historical,"binder history")
                        f=cfg.cfg(exe,r["caller"],max(r["caller"]+8192,va+5),budget=10000)
                        item["caller_cfg_reached"]=va in f["calls"];item["caller_cfg_converged"]=not f["budget_exhausted"]
                    results.append(item)
        require(len(results)==7 and len({r["id"] for r in results if r["classification"]=="historical_binder"})==4,"candidate counts")
        candidates=[r for r in res if r["entry_candidates"]];require(len(candidates)==1,"residual count")
        r=candidates[0];require(r["va"]==C["residual"]["site"] and r["entry_candidates"]==[C["residual"]["entry"]] and rt.read(r["va"],3).hex()==C["residual"]["bytes"],"residual identity")
        graph=[json.loads(x[0]) for x in db.execute("SELECT data FROM com_global_calls WHERE binary_sha256=? AND rva=?",(rt.sha, r["va"]-rt.base))]
        require(any("6e9e" in g["ghidra_function_rvas"] for g in graph),"Ghidra owner")
        ghflows=[json.loads(x[0]) for x in db.execute("SELECT data FROM batch_evidence WHERE binary_sha256=? AND kind='ghidra_flow' AND json_extract(data,'$.function_rva')='6e9e'",(rt.sha,))]
        # Cold ranges are determined from actual Ghidra edges but are candidates; no receiver promotion.
        flow=own.structural_cfg(rt,C["residual"]["entry"],[(0x66006e9e,0x66006f30),(0x6601fb00,0x6601fc21)],budget=5000)
        residual={"previous":r,"graph":graph,"ghidra_flows":ghflows,"structural_cfg":flow,"receiver_confirmed":False}
        designer=focused_calls(rt,0x660e3763,0x660e3b80)
        persistence=focused_calls(rt,0x6607ca7d,C["stream_caller_entry"])
        caller=focused_calls(rt,C["stream_caller_entry"],0x6607cd90)
        links=methodlinks(exe);require(len(links)==122 and all(x["pointer_matches"] for x in links),"MethodLinks")
        q=list(rows(CONTRACTS/"DSX_PENDENTES_PRIORIDADE_V2.csv"));require(len(q)==23,"DSX queue")
        output={"locked_regions":locks,"iid_values":C["iid_values"],"binder_reconciliation":results,"residual_owner":residual,"primary_qi_cfg":primary,"designer_cfg":designer,"stream_load_cfg":persistence,"stream_caller_cfg":caller,"stream_contexts":streams,"methodlinks_env":[x for x in links if x["form"]=="envJogoBingo"],"dsx_pending":q}
        db.execute("CREATE TABLE p0_persistence_review(kind TEXT, ordinal INTEGER, data TEXT NOT NULL, PRIMARY KEY(kind,ordinal))")
        for kind,val in output.items():
            write(out/(kind+".json"),val)
            items=val if isinstance(val,list) else [{"key":k,"value":v} for k,v in val.items()]
            db.executemany("INSERT INTO p0_persistence_review VALUES(?,?,?)",((kind,i,json.dumps(x,sort_keys=True)) for i,x in enumerate(items)))
        db.commit();require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","output integrity")
        summary={"source_artifact":PIN["artifact"]["id"],"locked_regions":len(locks),"locked_bytes":sum(x["size"] for x in locks.values()),"complete_body_regions":sum(x["scope"]=="complete_body" for x in locks.values()),"iid_values_verified":len(C["iid_values"]),"historical_binder_calls":sum(x["classification"]=="historical_binder" for x in results),"historical_binder_commands":4,"non_argument_observations":2,"binder_caller_cfg_reached":sum(x.get("caller_cfg_reached",False) and x.get("caller_cfg_converged",False) for x in results),"residual_ghidra_owner_verified":True,"residual_structural_call_reached":any(c["va"]==r["va"] for c in flow["calls"]),"residual_structural_stops":len(flow["stops"]),"designer_stops":len(designer["stops"]),"stream_load_stops":len(persistence["stops"]),"stream_caller_stops":len(caller["stops"]),"methodlink_pointers_verified":len(links),"dsx_pending":len(q),"new_confirmed_dsx_calls":0,"receiver_confirmed":False,"ownership_confirmed":False,"designer_base_confirmed":False,"descriptor_stream_producer_confirmed":False,"equivalence_certified":False}
        write(out/"summary.json",summary);print(json.dumps(summary,indent=2))
    finally:db.close()
if __name__=="__main__":main()
