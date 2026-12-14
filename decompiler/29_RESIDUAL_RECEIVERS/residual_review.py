#!/usr/bin/env python3
"""Residual call-site coverage and symbolic record-field provenance. Not runtime proof."""
import argparse,collections,json,pathlib,shutil,sqlite3,sys,tempfile,zipfile,struct
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path[:0]=[str(ROOT/"decompiler/28_CFG_INTERPROCEDURAL"),str(ROOT/"decompiler/17_BASE_CONHECIMENTO")]
import cfg_review as cfg
from historical_graph import require,CONTRACTS,relative
from com_dsx_graph import PEImage
from recovery_engine import rows
from batch_knowledge import download,members,read_json,sha
import capstone as cs
from capstone.x86_const import X86_OP_REG,X86_OP_MEM,X86_OP_IMM
PIN=json.loads((HERE/"pin.json").read_text())
LOCK=json.loads((HERE/"body_lock.json").read_text())
RECORDS={0x6610dcb8,0x6610dcf8}
CELLS={0x6610dccc,0x6610dd0c}
TABLE=0x6601a2c0
MASK=0xffffffff
def write(p,v):p.write_text(json.dumps(v,indent=2,sort_keys=True)+"\n")
def byte_refs(img,val):
    needle=struct.pack("<I",val);result=[]
    for rva,n,off in img.raw_sections:
        data=img.data[off:off+n];pos=0
        while (i:=data.find(needle,pos))>=0:
            result.append(img.base+rva+i);pos=i+1
    return sorted(set(result))
def inst(i):return {"va":i.address,"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str}
def boundary(i):
    return not i.id or i.group(cs.CS_GRP_JUMP) or i.group(cs.CS_GRP_RET) or i.group(cs.CS_GRP_INT) or i.group(cs.CS_GRP_CALL)
def origin(i,o,regs):
    if o.type==X86_OP_IMM:
        v=o.imm&MASK
        return ("record_literal",v) if v in RECORDS else ("cell_address",v) if v in CELLS else ("constant",v)
    if o.type==X86_OP_REG:return regs.get(i.reg_name(o.reg))
    if o.type!=X86_OP_MEM or o.size!=4:return None
    m=o.mem;disp=m.disp&MASK
    base=regs.get(i.reg_name(m.base))
    if disp==TABLE and not m.base and m.index and m.scale==4:return ("indexed_record",TABLE)
    if not m.base and not m.index and disp in CELLS:return ("factory_cell_load",disp)
    if not m.index and base and base[0] in ("record_literal","indexed_record") and m.disp==0x14:return ("record_field14_load",base[1])
    if not m.index and base and base[0]=="cell_address" and not m.disp:return ("factory_cell_load",base[1])
    return None
def classify_target(i,regs):
    if not i.operands:return None
    return origin(i,i.operands[0],regs)
def update(i,regs):
    if not i.id:return {}
    op=i.operands
    if i.mnemonic=="mov" and len(op)==2 and op[0].type==X86_OP_REG and op[0].size==4:
        out=regs.copy();n=i.reg_name(op[0].reg);v=origin(i,op[1],regs)
        if v is None:out.pop(n,None)
        else:out[n]=v
        return out
    if boundary(i):return {}
    # Unknown register writes and memory stores are barriers for this local slice.
    try:
        _,writes=i.regs_access()
        if writes or any(o.type==X86_OP_MEM and (o.access & cs.CS_AC_WRITE) for o in op):return {}
    except cs.CsError:return {}
    return regs.copy()
def scan(img,sites):
    md=cfg.decoder();md.skipdata=True
    contexts={};factory=[];indexed=[];recent=collections.deque(maxlen=16)
    for rva,n,off in img.sections:
        regs={};recent.clear()
        for i in md.disasm(img.data[off:off+n],img.base+rva):
            if not i.id:regs={};recent.clear();continue
            if i.address in sites:
                require(bytes(i.bytes).hex()==sites[i.address]["bytes"].lower(),"graph call bytes")
                contexts[i.address]={"call":inst(i),"previous_linear_instructions":list(recent),
                                     "local_target_origin":classify_target(i,regs)}
            for o in i.operands:
                if o.type==X86_OP_MEM and o.mem.disp&MASK==TABLE:
                    indexed.append(inst(i))
            if i.group(cs.CS_GRP_CALL):
                v=classify_target(i,regs)
                if v and v[0] in ("record_field14_load","factory_cell_load"):
                    factory.append({"call":inst(i),"origin":v,"previous_linear_instructions":list(recent),"status":"local_candidate"})
            regs=update(i,regs)
            if boundary(i):recent.clear()
            else:recent.append(inst(i))
    return contexts,factory,indexed
def verify(img):
    result={}
    md=cfg.decoder()
    for name,row in LOCK.items():
        va=int(name,16);raw=bytes.fromhex(row["hex"]);require(img.read(va,len(raw))==raw,"locked bytes "+name)
        ins=list(md.disasm(raw,va));require(sum(i.size for i in ins)==len(raw),"instruction boundary "+name)
        result[name]={"scope":row["scope"],"bytes":len(raw),"instructions":[inst(i) for i in ins]}
    return result
def matched(event,value):
    return bool(event and any(x and x["constant"]==value for x in event["args"]))
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",required=True,type=pathlib.Path);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    with tempfile.TemporaryDirectory() as tmp:
        with zipfile.ZipFile(download(PIN["artifact"],pathlib.Path(tmp))) as z:
            require({"summary.json","recovery.sqlite","slot14_review.json","cfg_reports.json","positive_controls.json","descriptor_call_candidates.json","stream_contexts.json"}<=members(z),"source members")
            s=read_json(z,"summary.json");prior=read_json(z,"slot14_review.json");reports=read_json(z,"cfg_reports.json")
            desc=read_json(z,"descriptor_call_candidates.json");streams=read_json(z,"stream_contexts.json")
            require(s["cfg_controls_matched"]==7 and s["anchored_controls_matched"]==32 and len(prior)==250 and s["dsx_pending"]==23,"source scope")
            with z.open("recovery.sqlite") as f,(out/"recovery.sqlite").open("wb") as g:shutil.copyfileobj(f,g)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL");exe=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe")
    bodies=verify(rt)
    db=sqlite3.connect(out/"recovery.sqlite")
    try:
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","source integrity")
        for name,img in (("MSVBVM60.DLL",rt),("Sorteio.exe",exe)):
            require(db.execute("SELECT count(*) FROM batch_checkpoints WHERE target=? AND json_extract(data,'$.source_sha256')=?",("decompiler/sorteio_original/"+name,img.sha)).fetchone()[0]==3,"PE identity")
        for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
            if not path.endswith("/ULTIMO_PONTO.md"):require(sha(ROOT/path)==h,"historical evidence changed")
        graph={name:{img.base+rva:json.loads(raw) for rva,raw in db.execute("SELECT rva,data FROM com_global_calls WHERE binary_sha256=?",(img.sha,))} for name,img in (("rt",rt),("exe",exe))}
        sites={r["va"]:graph["rt"][r["va"]] for r in prior}
        context,factory,indexed=scan(rt,sites)
        slot14=[]
        for row in prior:
            va=row["va"];c=context.get(va)
            # Exact call anchor fallback is never counted as entry-reachable CFG.
            raw=bytes.fromhex(sites[va]["bytes"]);require(rt.read(va,len(raw))==raw,"residual anchor")
            slot14.append({"va":va,"prior_class":row["classification"],"linear_context":c,
                           "classification":"prior_cfg_candidate" if row["observations"] else "linear_context_candidate" if c else "byte_anchor_only",
                           "receiver_confirmed":False,"call_bytes":raw.hex()})
        refs={hex(v):byte_refs(rt,v) for v in (0x66085131,0x6610dcb8,0x6610dcf8,TABLE,0x6610dccc,0x6610dd0c)}
        direct={hex(v):[site for site,row in graph["rt"].items() if row.get("direct_va")==v] for v in (0x66085131,0x66033098,0x66084bee,0x66074b39,0x660516eb,0x6609871e,0x66096912)}
        controls=[]
        previous=collections.defaultdict(list)
        for rep in reports:
            if rep["module"]=="Sorteio.exe":
                for event in rep["calls"]:previous[event["va"]].append((rep["entry"],event))
        retries={}
        for row in rows(CONTRACTS/"DSX_RESCAN_DISPID_CANDIDATOS.csv"):
            va=int(row["call_va"],16);push=int(row["push_va"],16);value=int(row["pushed_dispid_candidate"],16);raw=bytes.fromhex(row["call_hex"])
            require(exe.read(va,len(raw))==raw,"historical call")
            old=any(matched(e,value) for _,e in previous[va])
            anchor=cfg.cfg(exe,push,va+len(raw))
            require(matched(anchor["calls"].get(va),value),"anchored control regression")
            owners=set(cfg.owner_entries(graph["exe"].get(va,{}),exe))|{entry for entry,_ in previous[va]}
            observations=[]
            for entry in sorted(owners):
                if not entry<=push<=va<entry+8192:continue
                if entry not in retries:retries[entry]=cfg.cfg(exe,entry,entry+8192,budget=10000)
                rep=retries[entry];event=rep["calls"].get(va)
                observations.append({"entry":entry,"call_reached":event is not None,"matched":matched(event,value) and not rep["budget_exhausted"],"budget_exhausted":rep["budget_exhausted"]})
            controls.append({"va":va,"value":value,"previous_match":old,"anchor_match":True,"expanded_entry_match":any(o["matched"] for o in observations),"observations":observations})
        require(len(controls)==32 and sum(x["previous_match"] for x in controls)==7,"historical control baseline")
        # Report exact descriptor values, not a claim that all seven refer to 0040D8FC.
        descriptors=[]
        watched={0x40d8fc,0x40d900,0x40d92c,0x40eddc}
        for x in desc:
            vals={v["constant"] for v in x["args"]+list(x.get("registers",{}).values()) if v and v.get("constant") is not None}
            descriptors.append({"va":x["va"],"entry":x["entry"],"matched_values":sorted(vals&watched),"receiver_confirmed":False})
        outputs={"bodies":bodies,"slot14_residual":slot14,"factory_local_candidates":factory,"record_index_references":indexed,
                 "raw_pointer_references":refs,"direct_call_references":direct,"dsx_controls":controls,
                 "descriptor_observations":descriptors,"stream_contexts":streams}
        db.execute("CREATE TABLE residual_receiver_review(kind TEXT,ordinal INTEGER,data TEXT NOT NULL,PRIMARY KEY(kind,ordinal))")
        for kind,v in outputs.items():
            write(out/(kind+".json"),v)
            items=v if isinstance(v,list) else [{"key":k,"data":d} for k,d in v.items()]
            db.executemany("INSERT INTO residual_receiver_review VALUES(?,?,?)",((kind,i,json.dumps(x,sort_keys=True)) for i,x in enumerate(items)))
        db.commit();require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","output integrity")
        summary={"source_artifact":PIN["artifact"]["id"],"new_complete_bodies":sum(x["scope"]=="complete_body" for x in bodies.values()),"partial_prefixes":sum(x["scope"]=="prefix_only" for x in bodies.values()),
                 "new_locked_bytes":sum(x["bytes"] for x in bodies.values()),"slot14_total":len(slot14),"slot14_classes":dict(collections.Counter(x["classification"] for x in slot14)),
                 "local_contexts":len(context),"factory_local_candidates":len(factory),"record_index_references":indexed,
                 "factory_raw_references":[hex(x) for x in refs[hex(0x66085131)]],"factory_direct_calls":len(direct[hex(0x66085131)]),
                 "direct_calls_by_target":{k:len(v) for k,v in direct.items()},"controls_anchored":len(controls),"controls_previous_entry":sum(x["previous_match"] for x in controls),
                 "controls_expanded_entry":sum(x["expanded_entry_match"] for x in controls),"controls_union_entry":sum(x["previous_match"] or x["expanded_entry_match"] for x in controls),
                 "descriptor_observations":[{"va":hex(x["va"]),"values":[hex(v) for v in x["matched_values"]]} for x in descriptors],
                 "exact_0040D8FC_observations":sum(0x40d8fc in x["matched_values"] for x in descriptors),"stream_contexts":len(streams),
                 "dsx_pending":23,"new_confirmed_dsx_calls":0,"receiver_confirmed":False,"ownership_confirmed":False,
                 "record_factory_consumer_confirmed":False,"descriptor_stream_producer_confirmed":False,"equivalence_certified":False}
        write(out/"summary.json",summary);print(json.dumps(summary,indent=2))
    finally:db.close()
if __name__=="__main__":main()
