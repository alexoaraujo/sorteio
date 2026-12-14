#!/usr/bin/env python3
"""QI/lifetime evidence, reverse structural reachability and DSX metadata provenance."""
import argparse,bisect,collections,json,pathlib,sqlite3,sys,tempfile,zipfile,shutil,uuid
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/31_P0_OWNERSHIP"))
import ownership_review as own
from ownership_review import prior,cfg,require,PEImage,methodlinks,rows,CONTRACTS,download,members,read_json,sha,write,read32,raw_refs
import capstone as cs
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM
PIN=json.loads((HERE/"pin.json").read_text())
LOCK=json.loads((HERE/"body_lock.json").read_text())
IID=json.loads((HERE/"iid_evidence.json").read_text())
MASK=0xffffffff
def backward(reverse,start,budget=4096):
    q=collections.deque([start]);seen={start}
    while q and len(seen)<budget:
        for pred in reverse.get(q.popleft(),()):
            if pred not in seen:seen.add(pred);q.append(pred)
    return seen,bool(q)
def index_image(img,watch,call_sites):
    md=cfg.decoder();md.skipdata=True
    reverse=collections.defaultdict(set);refs=collections.defaultdict(list);anchors={}
    recent=collections.deque(maxlen=20)
    for rva,n,off in img.sections:
        recent.clear()
        for i in md.disasm(img.data[off:off+n],img.base+rva):
            if not i.id:recent.clear();continue
            succ,reason=own.successors(i)
            for dest in succ:reverse[dest].add(i.address)
            vals={o.imm&MASK if o.type==X86_OP_IMM else o.mem.disp&MASK for o in i.operands if o.type in (X86_OP_IMM,X86_OP_MEM)}
            for v in vals&watch:
                refs[v].append({"va":i.address,"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str})
            if i.address in call_sites:
                anchors[i.address]={"call_bytes":bytes(i.bytes).hex(),"preceding":[{"va":x.address,"bytes":bytes(x.bytes).hex(),"instruction":x.mnemonic+" "+x.op_str} for x in recent]}
            if i.group(cs.CS_GRP_CALL) or i.group(cs.CS_GRP_JUMP) or i.group(cs.CS_GRP_RET) or reason:recent.clear()
            else:recent.append(i)
    return reverse,refs,anchors
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",required=True,type=pathlib.Path);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    rt=PEImage(ROOT/LOCK["source_path"]);exe=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe");de=PEImage(ROOT/"decompiler/sorteio_original/MSDERUN.DLL")
    prior.LOCK=LOCK;locks=prior.audit_locks(rt)
    for row in IID:require(str(uuid.UUID(bytes_le=rt.read_raw(int(row["va"],16),16))).upper()==row["iid"],"IID bytes")
    # These direct links are separately checked; they are not dynamic COM receiver proof.
    require(prior.rel32(rt.read(0x66096f97,5),0x66096f97)==0x66096a9c,"destructor call")
    require(read32(rt,0x6602ce10)==0x66099675 and read32(rt,0x6602cef0)==0x66098159 and read32(rt,0x6602cf10)==0x66098277,"QI table entries")
    dsx=(ROOT/"decompiler/02_CODIGO_RECUPERADO/envJogoBingo.dsx").read_bytes()
    require(len(dsx)==15356 and dsx[8:24]==bytes(16),"DSX shape")
    payload=dsx[:8]+dsx[24:];require(exe.read_raw(0x428487,len(payload))==payload,"embedded DSX bytes")
    require(read32(exe,0x40d8fc)==0x50 and read32(exe,0x40d944)==0x4283ec,"descriptor fields")
    require(read32(exe,0x40ee44)==0x40f1a8 and read32(exe,0x40ee3c)==2,"MethodLink metadata")
    with tempfile.TemporaryDirectory() as tmp:
        with zipfile.ZipFile(download(PIN["artifact"],pathlib.Path(tmp))) as z:
            require({"summary.json","focus_cfg.json","residual_cfg.json","dsx_pending.json","stream_contexts.json","recovery.sqlite"}<=members(z),"source members")
            old=read_json(z,"summary.json");residual=read_json(z,"residual_cfg.json");focus=read_json(z,"focus_cfg.json");streams=read_json(z,"stream_contexts.json")
            require(old["dsx_pending"]==23 and old["residual_structural_hits"]==0 and len(residual)==16 and len(focus)==4,"source scope")
            with z.open("recovery.sqlite") as src,(out/"recovery.sqlite").open("wb") as dst:shutil.copyfileobj(src,dst)
    db=sqlite3.connect(out/"recovery.sqlite")
    try:
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","source integrity")
        for name,img in (("MSVBVM60.DLL",rt),("Sorteio.exe",exe),("MSDERUN.DLL",de)):
            require(db.execute("SELECT count(*) FROM batch_checkpoints WHERE target=? AND json_extract(data,'$.source_sha256')=?",("decompiler/sorteio_original/"+name,img.sha)).fetchone()[0]==3,"PE identity")
        for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
            if not path.endswith("/ULTIMO_PONTO.md"):require(sha(ROOT/path)==h,"historical evidence changed")
        sites={r["va"] for r in residual}
        rev,_,anchors=index_image(rt,set(),sites)
        entry_set={rt.base+rva for rva, in db.execute("SELECT rva FROM batch_evidence WHERE binary_sha256=? AND kind='ghidra_function' AND rva IS NOT NULL",(rt.sha,))}
        residual_out=[]
        for va in sorted(sites):
            seen,truncated=backward(rev,va)
            entries=sorted(seen&entry_set)
            residual_out.append({"va":va,"anchor":anchors.get(va),"reverse_nodes":len(seen),"truncated":truncated,"entry_candidates":entries,"status":"linear_reverse_candidate" if entries else "unresolved","receiver_confirmed":False})
        del rev
        queue=list(rows(CONTRACTS/"DSX_PENDENTES_PRIORIDADE_V2.csv"));require(len(queue)==23,"DSX queue")
        keys=("id","recordset_id","descriptor","controlinfo","independent_binder")
        watch={int(r[k],16) for r in queue for k in keys if r[k] and r[k]!="FFFFFFFF"}
        # Preserve exact decoded operand sites, unlike untyped raw pointer scans.
        rev,refs,_=index_image(exe,watch,set());del rev
        pending=[]
        for row in queue:
            observations={k:refs.get(int(row[k],16),[]) for k in keys if row[k] and row[k]!="FFFFFFFF"}
            pending.append({"id":row["id"],"command":row["command"],"operand_observations":observations,"status":"pending_designer_call","receiver_confirmed":False})
        links=methodlinks(exe);require(len(links)==122 and all(x["pointer_matches"] for x in links),"MethodLinks regression")
        qiflow=own.structural_cfg(rt,0x66099675,[(0x66099675,0x660996da),(0x66096c49,0x66096f94)],budget=5000)
        output={"locks":locks,"iid_evidence":IID,"primary_qi_cfg":qiflow,"focus_cfg":focus,"residual_reverse":residual_out,"methodlinks_env":[x for x in links if x["form"]=="envJogoBingo"],"descriptor_relationship":{"descriptor":0x40d8fc,"resource_pointer":0x4283ec,"payload":0x428487,"dsx_size":len(dsx),"embedded_size":len(payload),"payload_matches":True,"objectinfo":0x40eddc,"methodlink_table":0x40f1a8,"runtime_producer_confirmed":False},"stream_contexts":streams,"dsx_pending":pending}
        db.execute("CREATE TABLE p0_qi_lifetime_review(kind TEXT, ordinal INTEGER, data TEXT NOT NULL, PRIMARY KEY(kind,ordinal))")
        for kind,value in output.items():
            write(out/(kind+".json"),value)
            items=value if isinstance(value,list) else [{"key":k,"value":v} for k,v in value.items()]
            db.executemany("INSERT INTO p0_qi_lifetime_review VALUES(?,?,?)",((kind,i,json.dumps(x,sort_keys=True)) for i,x in enumerate(items)))
        db.commit();require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","output integrity")
        summary={"source_artifact":PIN["artifact"]["id"],"locked_regions":len(locks),"locked_bytes":sum(x["size"] for x in locks.values()),"complete_body_regions":sum(x["scope"]=="complete_body" for x in locks.values()),"iid_values_verified":len(IID),"primary_qi_cfg_stops":len(qiflow["stops"]),"primary_qi_budget_exhausted":qiflow["budget_exhausted"],"residual_sites":len(residual_out),"residual_reverse_entry_candidates":sum(bool(x["entry_candidates"]) for x in residual_out),"residual_reverse_truncated":sum(x["truncated"] for x in residual_out),"methodlink_pointers_verified":len(links),"dsx_payload_bytes_verified":len(payload),"dsx_commands_with_operand_observations":sum(any(x["operand_observations"].values()) for x in pending),"stream_contexts":len(streams),"dsx_pending":len(pending),"new_confirmed_dsx_calls":0,"receiver_confirmed":False,"ownership_confirmed":False,"designer_base_confirmed":False,"descriptor_stream_producer_confirmed":False,"equivalence_certified":False}
        write(out/"summary.json",summary);print(json.dumps(summary,indent=2))
    finally:db.close()
if __name__=="__main__":main()
