#!/usr/bin/env python3
"""Byte-locked P0 continuation. Candidate CFG reachability is not runtime proof."""
import argparse,bisect,collections,hashlib,json,pathlib,sqlite3,struct,sys,tempfile,zipfile
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/28_CFG_INTERPROCEDURAL"))
import cfg_review as cfg
from historical_graph import require,CONTRACTS
from com_dsx_graph import PEImage,methodlinks
from recovery_engine import rows
from batch_knowledge import download,members,read_json,sha
import capstone as cs
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM
LOCK=json.loads((HERE/"body_lock.json").read_text())
PIN=json.loads((HERE/"pin.json").read_text())
def write(p,obj):p.write_text(json.dumps(obj,indent=2,sort_keys=True)+"\n")
def rel32(raw,va):
    require(len(raw)==5 and raw[0]==0xe8,"not direct rel32")
    return (va+5+int.from_bytes(raw[1:],"little",signed=True))&0xffffffff
def record_table(raw):
    return list(struct.unpack("<43I",raw))
def audit_locks(img):
    require(hashlib.sha1(("blob "+str(len(img.data))+"\0").encode()+img.data).hexdigest()==LOCK["git_blob_sha"],"git blob identity")
    result={}
    for r in LOCK["ranges"]:
        va=int(r["va"],16);raw=bytes.fromhex(r["hex"])
        require(img.read_raw(va,len(raw))==raw,"source bytes "+r["name"])
        item={"va":va,"size":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),"scope":r["scope"],"kind":r["kind"]}
        if r["kind"]=="code":
            ins=list(cfg.decoder().disasm(raw,va))
            item["decoded_bytes"]=sum(i.size for i in ins)
            item["instructions"]=[{"va":i.address,"hex":bytes(i.bytes).hex(),"text":i.mnemonic+" "+i.op_str} for i in ins]
            require(item["decoded_bytes"]==len(raw),"instruction boundary "+r["name"])
            # Every explicit branch leaving the captured interval remains visible.
            item["external_branches"]=[{"va":i.address,"target":i.operands[0].imm&0xffffffff} for i in ins if i.group(cs.CS_GRP_JUMP) and i.operands and i.operands[0].type==X86_OP_IMM and not va<=i.operands[0].imm<va+len(raw)]
            if r["scope"]=="complete_body":require(not item["external_branches"],"complete body has external branch")
        result[r["name"]]=item
    return result
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",required=True,type=pathlib.Path);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    rt=PEImage(ROOT/LOCK["source_path"]);exe=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe");de=PEImage(ROOT/"decompiler/sorteio_original/MSDERUN.DLL")
    bodies=audit_locks(rt)
    calls=[0x66084c09,0x66098a2b]
    require(all(rel32(rt.read(x,5),x)==0x6609871e for x in calls),"factory callers")
    table=record_table(rt.read_raw(0x6601a2c0,172))
    require(table[38]==0x6610dcb8 and 0x6610dcf8 not in table,"record table")
    fields={hex(x):int.from_bytes(rt.read_raw(x+0x14,4),"little") for x in (0x6610dcb8,0x6610dcf8)}
    require(set(fields.values())=={0x66085131},"record factory field")
    with tempfile.TemporaryDirectory() as tmp:
        with zipfile.ZipFile(download(PIN["artifact"],pathlib.Path(tmp))) as z:
            require({"summary.json","slot14_residual.json","dsx_controls.json","stream_contexts.json","recovery.sqlite"}<=members(z),"source members")
            old=read_json(z,"summary.json");prior=read_json(z,"slot14_residual.json");controls=read_json(z,"dsx_controls.json");streams=read_json(z,"stream_contexts.json")
            require(old["dsx_pending"]==23 and len(prior)==250 and len(controls)==32,"source scope")
            with z.open("recovery.sqlite") as src,(out/"recovery.sqlite").open("wb") as dst:
                import shutil
                shutil.copyfileobj(src,dst)
    db=sqlite3.connect(out/"recovery.sqlite")
    try:
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","source integrity")
        for name,img in (("MSVBVM60.DLL",rt),("Sorteio.exe",exe),("MSDERUN.DLL",de)):
            require(db.execute("SELECT count(*) FROM batch_checkpoints WHERE target=? AND json_extract(data,'$.source_sha256')=?",("decompiler/sorteio_original/"+name,img.sha)).fetchone()[0]==3,"PE identity")
        for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
            if not path.endswith("/ULTIMO_PONTO.md"):require(sha(ROOT/path)==h,"historical evidence changed")
        graph={name:{img.base+rva:json.loads(raw) for rva,raw in db.execute("SELECT rva,data FROM com_global_calls WHERE binary_sha256=?",(img.sha,))} for name,img in (("rt",rt),("exe",exe))}
        entries={name:sorted({img.base+rva for rva, in db.execute("SELECT rva FROM batch_evidence WHERE binary_sha256=? AND kind='ghidra_function' AND rva IS NOT NULL",(img.sha,))}) for name,img in (("rt",rt),("exe",exe))}
        cache={}
        def attempt(name,img,va):
            owners=set(cfg.owner_entries(graph[name].get(va,{}),img))
            pos=bisect.bisect_right(entries[name],va)
            owners.update(entries[name][max(0,pos-3):pos])
            observations=[]
            for entry in sorted(owners):
                if not entry<=va<entry+8192:continue
                key=(name,entry)
                if key not in cache:cache[key]=cfg.cfg(img,entry,entry+8192,budget=10000)
                rep=cache[key];event=rep["calls"].get(va)
                observations.append({"entry":entry,"reached":event is not None,"converged":not rep["budget_exhausted"],"event":event})
            return observations
        residual=[]
        for row in prior:
            if row["classification"]=="prior_cfg_candidate":continue
            va=row["va"];raw=bytes.fromhex(row["call_bytes"]);require(rt.read(va,len(raw))==raw,"slot14 anchor")
            obs=attempt("rt",rt,va)
            residual.append({"va":va,"observations":obs,"new_cfg_candidate":any(x["reached"] and x["converged"] for x in obs),"receiver_confirmed":False})
        require(len(residual)==16,"residual count")
        retests=[]
        for row in controls:
            va=row["va"];value=row["value"];obs=attempt("exe",exe,va) if not row["expanded_entry_match"] else []
            matched=any(x["converged"] and x["event"] and any(y and y["constant"]==value for y in x["event"]["args"]) for x in obs)
            retests.append({"va":va,"value":value,"previous":row["expanded_entry_match"],"new_candidate_match":matched,"observations":obs})
        # Trace metadata as raw bytes/observations; no pointer value implies dynamic object identity.
        descriptors=[{"va":hex(va),"raw":(exe.read_raw(va,32) or b"").hex()} for va in (0x40d8fc,0x40eddc)]
        links=methodlinks(exe);require(len(links)==122 and all(x["pointer_matches"] for x in links),"MethodLinks regression")
        method_sites=[]
        for va,r in graph["exe"].items():
            if r.get("slot") in (0x6f8,0x6fc):
                method_sites.append({"va":va,"slot":r["slot"],"observations":attempt("exe",exe,va),"receiver_confirmed":False})
        queue=list(rows(CONTRACTS/"DSX_PENDENTES_PRIORIDADE_V2.csv"));require(len(queue)==23,"DSX queue")
        output={"locked_regions":bodies,"factory_callers":calls,"record_table":table,"factory_fields":fields,"residual_cfg":residual,"dsx_controls":retests,"methodlinks":links,"methodlink_sites":method_sites,"descriptors":descriptors,"stream_contexts":streams,"dsx_pending":queue}
        db.execute("CREATE TABLE p0_continuation(kind TEXT, ordinal INTEGER, data TEXT NOT NULL, PRIMARY KEY(kind,ordinal))")
        for kind,value in output.items():
            write(out/(kind+".json"),value)
            items=value if isinstance(value,list) else [{"key":k,"value":v} for k,v in value.items()]
            db.executemany("INSERT INTO p0_continuation VALUES(?,?,?)",((kind,i,json.dumps(x,sort_keys=True)) for i,x in enumerate(items)))
        db.commit();require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","output integrity")
        summary={"source_artifact":PIN["artifact"]["id"],"locked_regions":len(bodies),"locked_bytes":sum(x["size"] for x in bodies.values()),"factory_direct_callers":[hex(x) for x in calls],"record_table_entries":len(table),"record_index_38":hex(table[38]),"new_cfg_candidates":sum(x["new_cfg_candidate"] for x in residual),"residual_sites":len(residual),"dsx_previous_entry_matches":sum(x["previous"] for x in retests),"new_entry_candidate_matches":sum(x["new_candidate_match"] for x in retests),"methodlink_pointers_verified":len(links),"methodlink_site_candidates":len(method_sites),"stream_contexts":len(streams),"dsx_pending":len(queue),"new_confirmed_dsx_calls":0,"receiver_confirmed":False,"ownership_confirmed":False,"designer_base_confirmed":False,"descriptor_stream_producer_confirmed":False,"equivalence_certified":False,"scope":"bounded candidate reachability; no semantic promotion"}
        write(out/"summary.json",summary);print(json.dumps(summary,indent=2))
    finally:db.close()
if __name__=="__main__":main()
