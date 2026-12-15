#!/usr/bin/env python3
"""Global COM callsite and import graph; no inferred dynamic receiver promotion."""
import argparse, collections, json, pathlib, sqlite3, sys, tempfile, zipfile
import capstone as cs
from capstone.x86_const import X86_OP_MEM, X86_OP_IMM, X86_OP_REG, X86_REG_INVALID
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/17_BASE_CONHECIMENTO"))
from historical_graph import Image, require
from batch_knowledge import download, members, read_json, sha
PIN=json.loads((HERE/"pin.json").read_text())
TARGETS=json.loads((ROOT/"decompiler/16_AUTOMACAO/toolchain.lock.json").read_text())["targets"]
def write(p,v):
    p.write_text(json.dumps(v,ensure_ascii=False,indent=2,sort_keys=True)+"\n",encoding="utf-8")
def decoder():
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32); md.detail=True
    return md
def classify(md,raw,va):
    ins=list(md.disasm(raw,va))
    require(len(ins)==1 and ins[0].size==len(raw),"instruction boundary")
    i=ins[0]
    require(i.group(cs.CS_GRP_CALL),"expected call")
    op=i.operands[0] if i.operands else None
    result={"mnemonic":i.mnemonic,"operand":i.op_str,"slot":None,"base_register":None,"index_register":None,
            "absolute_va":None,"direct_va":None}
    if op and op.type==X86_OP_IMM:
        result.update(kind="direct_call",direct_va=op.imm & 0xffffffff)
    elif op and op.type==X86_OP_REG:
        result.update(kind="register_indirect",base_register=i.reg_name(op.reg))
    elif op and op.type==X86_OP_MEM:
        m=op.mem
        if m.base==X86_REG_INVALID and m.index==X86_REG_INVALID:
            result.update(kind="absolute_memory",absolute_va=m.disp & 0xffffffff)
        else:
            slot=m.disp
            result.update(kind="memory_indirect",base_register=i.reg_name(m.base) if m.base else None,
                          index_register=i.reg_name(m.index) if m.index else None)
            # Aligned constant displacement is only a candidate; stack and indexed calls excluded.
            if m.base not in (X86_REG_INVALID,) and i.reg_name(m.base) not in ("esp","ebp") and m.index==X86_REG_INVALID and slot>=0 and slot%4==0:
                result.update(kind="vtable_slot_candidate",slot=slot)
    else:
        result["kind"]="other_call"
    return result
def symbol_parts(symbol):
    dll,sep,name=symbol.partition("!")
    return (dll.casefold(),name) if sep and name else (None,None)
def resolve(symbol, modules, exports):
    dll,name=symbol_parts(symbol)
    choices=modules.get(dll,[])
    if len(choices)!=1:
        return {"status":"module_ambiguous" if choices else "module_external_or_unselected","matches":[]}
    matches=exports.get((choices[0],name),[])
    # Exports with forwarders are not native destinations.
    status="export_missing" if not matches else "export_ambiguous" if len(matches)!=1 else "forwarder_candidate" if matches[0]["forwarder"] else "local_export_candidate"
    return {"status":status,"matches":matches}
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--out",type=pathlib.Path,required=True)
    a=p.parse_args(); out=a.out.resolve()
    require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output")
    out.mkdir(parents=True)
    with tempfile.TemporaryDirectory() as d:
        tmp=pathlib.Path(d)
        with zipfile.ZipFile(download(PIN["knowledge"],tmp)) as z:
            require(members(z)=={"recovery.sqlite","summary.json"},"knowledge members")
            summary=read_json(z,"summary.json")
            require(summary["source_run"]==49331508314 and summary["phase_checkpoints"]==42 and summary["batch_records"]==559952 and summary["historical_records"]==1416,"knowledge identity")
            with z.open("recovery.sqlite") as f, (out/"recovery.sqlite").open("wb") as dest:
                import shutil
                shutil.copyfileobj(f,dest)
        with zipfile.ZipFile(download(PIN["receiver"],tmp)) as z:
            require({"receiver_review.json","runtime_control_edges.json","summary.json"}<=members(z),"receiver members")
            prior=read_json(z,"receiver_review.json")
            residual=read_json(z,"runtime_control_edges.json")
        require(len(prior["env_methodlinks"])==2 and len(prior["dsx_pending"])==23 and not prior["env_slot_base_confirmed"],"receiver baseline")
        images={t:Image(ROOT/t) for t in TARGETS}
        modules=collections.defaultdict(list)
        for t,img in images.items(): modules[pathlib.Path(t).name.casefold()].append(img.sha)
        by_sha={img.sha:img for img in images.values()}
        db=sqlite3.connect(out/"recovery.sqlite")
        try:
            require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","source SQLite integrity")
            require(db.execute("SELECT count(*) FROM batch_evidence").fetchone()[0]==559952,"source count")
            require(db.execute("SELECT count(*) FROM batch_checkpoints").fetchone()[0]==42,"source custody")
            for target,raw in db.execute("SELECT target,data FROM batch_checkpoints"):
                require(json.loads(raw)["source_sha256"]==images[target].sha,"original identity")
            for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
                if not path.endswith("/ULTIMO_PONTO.md"): require(sha(ROOT/path)==h,f"historical evidence changed: {path}")
            db.executescript("""
            CREATE TABLE com_global_calls(artifact_id INTEGER, member TEXT, row_number INTEGER,
                binary_sha256 TEXT, rva INTEGER, kind TEXT, slot INTEGER, status TEXT, data TEXT NOT NULL,
                PRIMARY KEY(artifact_id,member,row_number));
            CREATE TABLE com_global_imports(binary_sha256 TEXT, rva INTEGER, symbol TEXT, status TEXT,
                data TEXT NOT NULL, PRIMARY KEY(binary_sha256,rva,symbol));
            CREATE TABLE com_global_history(kind TEXT, identity TEXT, binary_sha256 TEXT, rva INTEGER,
                status TEXT, data TEXT NOT NULL, PRIMARY KEY(kind,identity));
            CREATE TABLE com_global_residual(engine_rva TEXT, ordinal INTEGER, data TEXT NOT NULL,
                PRIMARY KEY(engine_rva,ordinal));
            """)
            exports=collections.defaultdict(list)
            for h,rva,data in db.execute("SELECT binary_sha256,rva,data FROM batch_evidence WHERE kind='pe_export'"):
                e=json.loads(data); item={**e,"binary_sha256":h,"rva":rva}
                for key in {e["name"],"#"+str(e["ordinal"])}-{None}:
                    exports[h,key].append(item)
            imports={}
            for h,rva,data in db.execute("SELECT binary_sha256,rva,data FROM batch_evidence WHERE kind='iat_candidate'"):
                e=json.loads(data); sym=e["symbol"]; result=resolve(sym,modules,exports)
                imports[h,rva]=sym
                db.execute("INSERT INTO com_global_imports VALUES(?,?,?,?,?)",(h,rva,sym,result["status"],json.dumps(result,sort_keys=True)))
            # Ghidra agreement is an independent candidate observation, not reachability.
            gsites=collections.defaultdict(set)
            for h,rva,data in db.execute("SELECT binary_sha256,rva,data FROM batch_evidence WHERE kind='ghidra_flow'"):
                e=json.loads(data); flow=e["flow_type"].upper()
                if "CALL" in flow:
                    gsites[h,rva].add(e["function_rva"])
            history=collections.defaultdict(list)
            for kind,identity,h,rva,data in db.execute("SELECT kind,identity,binary_sha256,rva,data FROM integrated_evidence WHERE kind IN ('com_calls','methodlinks','de_slot_candidates','dsx_join')"):
                e=json.loads(data); history[h,rva].append((kind,identity,e))
                if kind=="methodlinks" and e["target_rva"] is not None:
                    history[h,e["target_rva"]].append(("methodlink_target",identity,e))
                if kind=="methodlinks" and e["thunk_rva"] is not None and e["thunk_rva"]!=rva:
                    history[h,e["thunk_rva"]].append(("methodlink_thunk",identity,e))
                status="metadata_candidate"
                if kind=="methodlinks": status="pointer_verified" if e["pointer_matches"] else "pointer_disagreement"
                if kind=="com_calls": status="slot_iid_bytes_match" if e["call_slot_matches"] and e["iid_literal_matches"] else "historical_contract_candidate"
                db.execute("INSERT INTO com_global_history VALUES(?,?,?,?,?,?)",(kind,identity,h,rva,status,data))
            md=decoder(); counts=collections.Counter(); matches=collections.Counter(); slots=collections.Counter(); focus=[]
            for aid,member,num,h,rva,data,origin in db.execute("SELECT artifact_id,member,row_number,binary_sha256,rva,data,status FROM batch_evidence WHERE kind='linear_edge'"):
                e=json.loads(data)
                if e["kind"]!="call": continue
                img=by_sha[h]; raw=bytes.fromhex(e["bytes"])
                require(img.read(img.base+rva,len(raw))==raw,"call bytes")
                c=classify(md,raw,img.base+rva); kind=c["kind"]
                if kind=="absolute_memory":
                    iat_rva=c["absolute_va"]-img.base
                    sym=imports.get((h,iat_rva))
                    if sym: c.update(kind="iat_call_candidate",import_symbol=sym,iat_rva=iat_rva,export_resolution=resolve(sym,modules,exports))
                kind=c["kind"]; counts[kind]+=1
                anchors=history[h,rva]; gf=sorted(gsites.get((h,rva),()))
                status="boundary_review_candidate" if origin=="boundary_review_candidate" else "ghidra_site_agreement_candidate" if gf else "linear_only_candidate"
                matches[status]+=1
                links=[{"kind":k,"identity":identity,"slot_match":v.get("slot")==c["slot"] if k=="com_calls" else None} for k,identity,v in anchors]
                result={**c,"binary_sha256":h,"rva":rva,"bytes":raw.hex(),"origin":origin,"ghidra_function_rvas":gf,
                        "historical_anchors":links,"receiver_confirmed":False,"source_artifact":aid}
                db.execute("INSERT INTO com_global_calls VALUES(?,?,?,?,?,?,?,?,?)",(aid,member,num,h,rva,kind,c["slot"],status,json.dumps(result,sort_keys=True)))
                if c["slot"] is not None: slots[c["slot"]]+=1
                if c["slot"] in (0x6f8,0x6fc) or (h==images["decompiler/sorteio_original/MSVBVM60.DLL"].sha and img.base+rva==0x6606D4F3):
                    focus.append({**result,"target":e.get("target_va"),"status":status})
            for engine,items in residual.items():
                for i,e in enumerate(items):
                    db.execute("INSERT INTO com_global_residual VALUES(?,?,?)",(engine,i,json.dumps(e,sort_keys=True)))
            db.executescript("""
            CREATE INDEX com_global_address ON com_global_calls(binary_sha256,rva);
            CREATE INDEX com_global_slot ON com_global_calls(slot,kind);
            CREATE VIEW com_global_slot_candidates AS SELECT * FROM com_global_calls WHERE kind='vtable_slot_candidate';
            CREATE VIEW com_global_historical_overlap AS
                SELECT c.binary_sha256,c.rva,c.kind AS call_kind,c.slot,c.status,h.kind AS historical_kind,h.identity
                FROM com_global_calls c JOIN com_global_history h
                ON c.binary_sha256=h.binary_sha256 AND c.rva=h.rva;
            """)
            overlap=db.execute("SELECT count(*) FROM com_global_historical_overlap").fetchone()[0]
            icount=dict(db.execute("SELECT status,count(*) FROM com_global_imports GROUP BY status"))
            hcount=dict(db.execute("SELECT kind,count(*) FROM com_global_history GROUP BY kind"))
            require(hcount=={"com_calls":502,"de_slot_candidates":3,"dsx_join":34,"methodlinks":122},"historical coverage")
            require(sum(counts.values())==db.execute("SELECT count(*) FROM com_global_calls").fetchone()[0],"call count")
            db.commit()
            require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","global SQLite integrity")
        finally: db.close()
        write(out/"methodlink_candidates.json",focus)
        write(out/"receiver_pending.json",prior)
        write(out/"runtime_control_edges.json",residual)
        result={"source_run":PIN["source_run"],"source_artifact":PIN["knowledge"]["id"],"source_batch_records":559952,
                "phase_checkpoints":42,"modules":len(images),"calls":sum(counts.values()),"call_kinds":dict(counts),
                "site_agreement":dict(matches),"slot_counts":{hex(k):v for k,v in sorted(slots.items())},
                "import_resolution":icount,"historical_records":hcount,"historical_call_overlaps":overlap,
                "methodlink_focus_candidates":len(focus),"dsx_pending":23,"new_confirmed_receivers":0,
                "new_confirmed_dsx_calls":0,"env_slot_base_confirmed":False,"equivalence_certified":False}
        write(out/"summary.json",result); print(json.dumps(result,indent=2))
if __name__=="__main__": main()
