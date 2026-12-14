#!/usr/bin/env python3
"""Conservative structural recovery of reference helpers and cold CFG edges."""
import argparse,bisect,collections,json,pathlib,sqlite3,struct,sys,tempfile,zipfile,shutil
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/30_P0_CONTINUATION"))
import continuation as prior
from continuation import cfg,require,PEImage,methodlinks,rows,CONTRACTS,download,members,read_json,sha,write
import capstone as cs
from capstone.x86_const import X86_OP_IMM,X86_OP_MEM
PIN=json.loads((HERE/"pin.json").read_text())
LOCK=json.loads((HERE/"body_lock.json").read_text())
IMPORTS={0x66001030:("kernel32.dll","lstrlenA"),0x660010d0:("kernel32.dll","HeapAlloc"),0x66001410:("user32.dll","InflateRect"),0x6600147c:("user32.dll","InvalidateRect"),0x66001520:("user32.dll","OffsetRect"),0x660019a8:("ole32.dll","CoDisconnectObject")}
TABLES={0x6602ce10:[0x66099675,0x660996de,0x660996f0,0x66096fb7],0x6602cef0:[0x66098159,0x66006ae5,0x66098205,0x66089e25],0x6602cf10:[0x66098277,0x66006e10,0x660982f0,0x6609841a]}
def read32(img,va):
    return struct.unpack("<I",img.read_raw(va,4))[0]
def cstring(img,va):
    data=bytearray()
    for i in range(256):
        b=img.read_raw(va+i,1)
        require(b is not None,"import string unmapped")
        if b==b"\0":return data.decode("ascii")
        data.extend(b)
    raise ValueError("import string too long")
def import_names(img):
    pe=struct.unpack_from("<I",img.data,60)[0]
    rva=struct.unpack_from("<I",img.data,pe+24+104)[0]
    result={}
    for i in range(512):
        vals=struct.unpack("<5I",img.read_raw(img.base+rva+i*20,20))
        orig,_,_,name,first=vals
        if not name:break
        dll=cstring(img,img.base+name).lower()
        for j in range(8192):
            x=read32(img,img.base+(orig or first)+j*4)
            if not x:break
            va=img.base+first+j*4
            if va in IMPORTS and not x&0x80000000:
                result[va]=(dll,cstring(img,img.base+x+2))
    return result
def inside(va,ranges):
    return any(a<=va<b for a,b in ranges)
def successors(i):
    nxt=i.address+i.size
    if i.group(cs.CS_GRP_RET) or i.group(cs.CS_GRP_INT):return [],None
    if i.group(cs.CS_GRP_JUMP):
        if not i.operands or i.operands[0].type!=X86_OP_IMM:return [],"indirect_jump"
        return [i.operands[0].imm&0xffffffff]+([] if i.mnemonic=="jmp" else [nxt]),None
    return [nxt],None
def structural_cfg(img,entry,ranges,budget=12000):
    """Follow only direct intraprocedural candidate edges, not call targets or guessed entries."""
    md=cfg.decoder();q=collections.deque([entry]);seen=set();ins={};edges=set();stops=set();calls=[];returns=[]
    while q and len(seen)<budget:
        va=q.popleft()
        if va in seen:continue
        seen.add(va)
        if not inside(va,ranges):stops.add((va,"outside_ranges"));continue
        i=cfg.decode(img,md,va)
        if i is None or not inside(va+i.size-1,ranges):stops.add((va,"undecoded_or_boundary"));continue
        ins[va]=bytes(i.bytes).hex()
        if i.group(cs.CS_GRP_CALL):
            o=i.operands[0] if i.operands else None
            calls.append({"va":va,"bytes":ins[va],"target":o.imm&0xffffffff if o and o.type==X86_OP_IMM else None,"memory_displacement":o.mem.disp if o and o.type==X86_OP_MEM else None})
        if i.group(cs.CS_GRP_RET):returns.append(va)
        succ,reason=successors(i)
        if reason:stops.add((va,reason))
        for dest in succ:
            edges.add((va,dest))
            if dest not in seen:q.append(dest)
    return {"entry":entry,"ranges":ranges,"instructions":ins,"edges":sorted(edges),"stops":sorted(stops),"calls":calls,"returns":sorted(returns),"budget_exhausted":bool(q),"scope":"structural candidate, no value propagation or runtime reachability proof"}
def raw_refs(img,val):
    needle=struct.pack("<I",val);out=[]
    for rva,n,off in img.raw_sections:
        data=img.data[off:off+n];p=0
        while (i:=data.find(needle,p))>=0:
            out.append(img.base+rva+i);p=i+1
    return sorted(set(out))
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",required=True,type=pathlib.Path);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    rt=PEImage(ROOT/LOCK["source_path"]);exe=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe");de=PEImage(ROOT/"decompiler/sorteio_original/MSDERUN.DLL")
    prior.LOCK=LOCK
    locks=prior.audit_locks(rt)
    imports=import_names(rt);require(imports==IMPORTS,"original import names")
    tables={hex(va):[read32(rt,va+4*i) for i in range(len(vals))] for va,vals in TABLES.items()}
    require(all(tables[hex(va)]==vals for va,vals in TABLES.items()),"vtable pointers")
    with tempfile.TemporaryDirectory() as tmp:
        with zipfile.ZipFile(download(PIN["artifact"],pathlib.Path(tmp))) as z:
            require({"summary.json","residual_cfg.json","dsx_controls.json","methodlink_sites.json","stream_contexts.json","dsx_pending.json","recovery.sqlite"}<=members(z),"source members")
            old=read_json(z,"summary.json");residual=read_json(z,"residual_cfg.json");controls=read_json(z,"dsx_controls.json");streams=read_json(z,"stream_contexts.json")
            require(old["dsx_pending"]==23 and old["new_cfg_candidates"]==0 and len(residual)==16 and len(controls)==32,"previous scope")
            with z.open("recovery.sqlite") as src,(out/"recovery.sqlite").open("wb") as dst:shutil.copyfileobj(src,dst)
    db=sqlite3.connect(out/"recovery.sqlite")
    try:
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","source integrity")
        for name,img in (("MSVBVM60.DLL",rt),("Sorteio.exe",exe),("MSDERUN.DLL",de)):
            require(db.execute("SELECT count(*) FROM batch_checkpoints WHERE target=? AND json_extract(data,'$.source_sha256')=?",("decompiler/sorteio_original/"+name,img.sha)).fetchone()[0]==3,"PE identity")
        for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
            if not path.endswith("/ULTIMO_PONTO.md"):require(sha(ROOT/path)==h,"historical evidence changed")
        # Allow explicit transfers to cold blocks instead of linear expansion from a guessed entry.
        focus={0x6600811e:[(0x6600811e,0x66008b00),(0x6601c600,0x6601d000)],
               0x66033098:[(0x66032e00,0x660333b0)],
               0x66074b39:[(0x66074900,0x66074f22)],
               0x6609879e:[(0x6609879e,0x66098a68)]}
        flow=[structural_cfg(rt,entry,ranges) for entry,ranges in focus.items()]
        # Revisit 16 residual sites using existing candidate entries; a hit is structural only.
        residual_out=[]
        for row in residual:
            va=row["va"];observations=[]
            for entry in sorted({o["entry"] for o in row["observations"]}):
                ranges=[(entry,entry+8192),(max(rt.base,va-256),va+256)]
                f=structural_cfg(rt,entry,ranges,budget=6000)
                observations.append({"entry":entry,"call_reached":any(c["va"]==va for c in f["calls"]),"budget_exhausted":f["budget_exhausted"],"stops":f["stops"]})
            residual_out.append({"va":va,"observations":observations,"structural_hit":any(x["call_reached"] and not x["budget_exhausted"] for x in observations),"receiver_confirmed":False})
        links=methodlinks(exe);require(len(links)==122 and all(x["pointer_matches"] for x in links),"MethodLinks regression")
        env=[x for x in links if x["form"]=="envJogoBingo"]
        descriptors=[{"va":hex(va),"raw":(exe.read_raw(va,32) or b"").hex(),"raw_pointer_sites":raw_refs(exe,va),"semantic_status":"unresolved"} for va in (0x40d8fc,0x40eddc)]
        queue=list(rows(CONTRACTS/"DSX_PENDENTES_PRIORIDADE_V2.csv"));require(len(queue)==23,"DSX queue")
        pending=[]
        for row in queue:
            fields={k:{"value":row[k],"raw_pointer_sites":raw_refs(exe,int(row[k],16))} for k in ("descriptor","controlinfo","independent_binder") if row[k]}
            pending.append({"command":row,"metadata_pointer_observations":fields,"receiver_confirmed":False,"status":"pending_designer_call"})
        output={"locks":locks,"imports":imports,"vtable_pointers":tables,"focus_cfg":flow,"residual_cfg":residual_out,"methodlinks_env":env,"descriptors":descriptors,"stream_contexts":streams,"dsx_pending":pending}
        db.execute("CREATE TABLE p0_ownership_review(kind TEXT, ordinal INTEGER, data TEXT NOT NULL, PRIMARY KEY(kind,ordinal))")
        for kind,value in output.items():
            write(out/(kind+".json"),value)
            items=value if isinstance(value,list) else [{"key":k,"value":v} for k,v in value.items()]
            db.executemany("INSERT INTO p0_ownership_review VALUES(?,?,?)",((kind,i,json.dumps(x,sort_keys=True)) for i,x in enumerate(items)))
        db.commit();require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","output integrity")
        summary={"source_artifact":PIN["artifact"]["id"],"locked_regions":len(locks),"locked_bytes":sum(x["size"] for x in locks.values()),"complete_body_regions":sum(x["scope"]=="complete_body" for x in locks.values()),"imports_verified":len(imports),"vtable_pointers_verified":sum(map(len,tables.values())),"focus_cfg_entries":len(flow),"focus_cfg_stops":[{"entry":hex(x["entry"]),"stops":len(x["stops"]),"budget_exhausted":x["budget_exhausted"]} for x in flow],"residual_sites":len(residual_out),"residual_structural_hits":sum(x["structural_hit"] for x in residual_out),"methodlink_pointers_verified":len(links),"dsx_entry_controls_previous":sum(x["previous"] or x["new_candidate_match"] for x in controls),"stream_contexts":len(streams),"dsx_pending":len(pending),"new_confirmed_dsx_calls":0,"receiver_confirmed":False,"ownership_confirmed":False,"designer_base_confirmed":False,"descriptor_stream_producer_confirmed":False,"equivalence_certified":False}
        write(out/"summary.json",summary);print(json.dumps(summary,indent=2))
    finally:db.close()
if __name__=="__main__":main()
