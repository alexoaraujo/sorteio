#!/usr/bin/env python3
"""Bounded CFG worklist and explicit callee summaries; static hypotheses only."""
import argparse,bisect,collections,json,pathlib,shutil,sqlite3,sys,tempfile,zipfile
import capstone as cs
from capstone.x86_const import X86_OP_IMM,X86_OP_REG,X86_OP_MEM
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path[:0]=[str(ROOT/"decompiler/17_BASE_CONHECIMENTO"),str(ROOT/"decompiler/26_DEF_USE")]
from historical_graph import require,CONTRACTS
from com_dsx_graph import PEImage
from recovery_engine import rows
from batch_knowledge import download,members,read_json,sha
PIN=json.loads((HERE/"pin.json").read_text())
BODIES={int(k,16):bytes.fromhex(v) for k,v in json.loads((HERE/"body_lock.json").read_text()).items()}
MASK=0xffffffff
REGS=("eax","ebx","ecx","edx","esi","edi","ebp","esp")
STATIC={0x6601A358:0x6610DCB8,0x6610DCCC:0x66085131,0x6610DD0C:0x66085131,0x6602AEB8:0x660851EF}
# Value = (symbolic root, displacement). None is unknown. "#" = literal.
def num(v): return ("#",v&MASK)
def integer(v):return v[1] if v is not None and v[0]=="#" else None
def add(a,b,sign=1):
    if a is None or b is None:return None
    if b[0]=="#":return (a[0],(a[1]+sign*b[1])&MASK)
    if sign==1 and a[0]=="#":return add(b,a)
    return None
def show(v):
    if v is None:return None
    return {"root":v[0],"offset":v[1],"constant":integer(v)}
def initial():
    return ({r:("in:"+r,0) for r in REGS},{})
def join(a,b):
    return ({r:a[0][r] if a[0][r]==b[0][r] else None for r in REGS},
            {k:v for k,v in a[1].items() if k in b[1] and b[1][k]==v})
def address(i,m,reg):
    a=reg.get(i.reg_name(m.base)) if m.base else num(0)
    if m.index:
        v=integer(reg.get(i.reg_name(m.index)))
        a=add(a,num(v*m.scale)) if v is not None else None
    return add(a,num(m.disp))
def static_address(a):
    if a and a[0].startswith("static_cell:"):
        base=STATIC.get(int(a[0].split(":")[1],16))
        return (base+a[1])&MASK if base is not None else None
    return integer(a)
def stack_root(v):
    return v is not None and (v[0]=="in:esp" or v[0].startswith("stack:"))
def read(i,o,reg,mem):
    if o.type==X86_OP_IMM:return num(o.imm)
    if o.type==X86_OP_REG:return reg.get(i.reg_name(o.reg))
    if o.type==X86_OP_MEM and o.size==4:
        a=address(i,o.mem,reg)
        if a is None:return None
        if a in mem:return mem[a]
        # Static cells are kept symbolic, never interpreted as runtime content.
        cell=static_address(a)
        if cell in STATIC:return ("static_cell:"+hex(cell),0)
        if a[0].startswith("in:") or a[0]=="#":
            return ("load:"+a[0]+":"+hex(a[1]),0)
    return None
def store(a,v,mem):
    # Only exact incoming-stack slots survive; unknown/non-stack writes may alias.
    if not stack_root(a):mem.clear();return
    for k in list(mem):
        # Different symbolic stack roots may alias; overlapping DWORDs must not survive.
        if k[0]!=a[0] or any(((k[1]+i)&MASK)==((a[1]+j)&MASK) for i in range(4) for j in range(4)):
            mem.pop(k,None)
    if v is not None:mem[a]=v
def target_hint(v):
    if v and v[0].startswith("static_cell:") and v[1]==0:
        return STATIC.get(int(v[0].split(":")[1],16))
    return integer(v)
def transfer(i,state):
    reg,mem=state[0].copy(),state[1].copy()
    op=i.operands;m=i.mnemonic;event=None
    def get(o):return read(i,o,reg,mem)
    def put(o,v):
        if o.type==X86_OP_REG:
            n=i.reg_name(o.reg)
            if n in REGS:reg[n]=v
            else:
                # Partial register writes cannot retain the previous full value.
                aliases={"al":"eax","ah":"eax","ax":"eax","bl":"ebx","bh":"ebx","bx":"ebx","cl":"ecx","ch":"ecx","cx":"ecx","dl":"edx","dh":"edx","dx":"edx","si":"esi","di":"edi","sp":"esp","bp":"ebp"}
                if n in aliases:reg[aliases[n]]=None
        elif o.type==X86_OP_MEM:
            if o.size!=4:mem.clear()
            else:store(address(i,o.mem,reg),v,mem)
    if i.group(cs.CS_GRP_CALL):
        v=get(op[0]) if op else None; hint=target_hint(v);sp=reg["esp"]
        args=[mem.get(add(sp,num(j*4))) if sp is not None else None for j in range(8)]
        event={"target":show(v),"static_or_direct_target_hint":hint,"ecx":show(reg["ecx"]),
               "args":[show(x) for x in args],"registers":{r:show(reg[r]) for r in REGS},
               "memory_displacement":op[0].mem.disp if op and op[0].type==X86_OP_MEM else None,
               "effective_address":show(address(i,op[0].mem,reg)) if op and op[0].type==X86_OP_MEM else None,
               "callee_summary":None}
        # The three constructors return input ECX; the locked bodies end in RET 8.
        # Only direct immediate calls get this summary. ABI for other calls is unknown.
        if op and op[0].type==X86_OP_IMM and hint in (0x660693AC,0x660850C6,0x66033014):
            event["callee_summary"]="direct_constructor_return_ecx_ret8"
            result=reg["ecx"];newsp=add(sp,num(8))
        elif op and op[0].type==X86_OP_IMM and hint==0x66085131:
            event["callee_summary"]="factory_out_arg3_on_success_ret12"
            event["out_argument"]=show(args[2]);result=None;newsp=add(sp,num(12))
        else:result=None;newsp=("stack:after_call:"+hex(i.address),0)
        # Preserve conventional nonvolatile registers only as a stated x86 ABI hypothesis.
        # Invalidate all tracked memory across calls; no fabricated output on failure.
        reg.update(eax=result,ecx=None,edx=None,esp=newsp);mem.clear()
    elif m=="mov" and len(op)==2:put(op[0],get(op[1]))
    elif m=="lea" and len(op)==2 and op[1].type==X86_OP_MEM:put(op[0],address(i,op[1].mem,reg))
    elif m in ("add","sub") and len(op)==2:put(op[0],add(get(op[0]),get(op[1]),1 if m=="add" else -1))
    elif m=="xor" and len(op)==2 and op[0].type==op[1].type==X86_OP_REG and op[0].reg==op[1].reg:put(op[0],num(0))
    elif m=="push" and len(op)==1:
        v=get(op[0])
        if reg["esp"] is None:reg["esp"]=("stack:before_push:"+hex(i.address),0);mem.clear()
        reg["esp"]=add(reg["esp"],num(4),-1);store(reg["esp"],v,mem)
    elif m=="pop" and len(op)==1:
        sp=reg["esp"];v=mem.pop(sp,None);reg["esp"]=add(sp,num(4));put(op[0],v)
    elif m=="leave":
        reg["esp"]=reg["ebp"];reg["ebp"]=mem.pop(reg["esp"],None);reg["esp"]=add(reg["esp"],num(4))
    elif m in ("cmp","test","nop","cld") or i.group(cs.CS_GRP_JUMP) or i.group(cs.CS_GRP_RET):pass
    else:
        # Capstone reports explicit and implicit writes; never keep a partial-register value.
        # Conservatively drop memory for every unmodeled instruction.
        alias={"al":"eax","ah":"eax","ax":"eax","bl":"ebx","bh":"ebx","bx":"ebx","cl":"ecx","ch":"ecx","cx":"ecx","dl":"edx","dh":"edx","dx":"edx","si":"esi","di":"edi","sp":"esp","bp":"ebp"}
        try:
            _,writes=i.regs_access()
            for rid in writes:
                n=i.reg_name(rid);n=alias.get(n,n)
                if n in REGS:reg[n]=None
        except cs.CsError:reg={r:None for r in REGS}
        mem.clear()
    # Finite domain: cap tracked cells so loops cannot grow an unbounded map.
    if len(mem)>32:mem.clear()
    return (reg,mem),event
def decoder():
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True;return md
def decode(img,md,va):
    for n in (15,8,5,3,2,1):
        raw=img.read(va,n)
        if raw:
            i=next(md.disasm(raw,va,count=1),None)
            if i:return i
    return None
def cfg(img,entry,end=None,budget=1800):
    end=entry+2048 if end is None else end
    md=decoder();todo=collections.deque([entry]);states={entry:initial()};ins={};edges=set();stops=set();steps=0
    while todo and steps<budget:
        va=todo.popleft();steps+=1
        i=ins.get(va)
        if i is None:
            i=decode(img,md,va)
            if i is None or va+i.size>end:stops.add((va,"unmapped_or_boundary"));continue
            ins[va]=i
        state,_=transfer(i,states[va]); nxt=va+i.size
        if i.group(cs.CS_GRP_RET) or i.group(cs.CS_GRP_INT):succ=[]
        elif i.group(cs.CS_GRP_JUMP):
            op=i.operands
            if op and op[0].type==X86_OP_IMM:succ=[op[0].imm&MASK]+([] if i.mnemonic=="jmp" else [nxt])
            else:succ=[];stops.add((va,"indirect_jump"))
        else:succ=[nxt]
        for dest in succ:
            edges.add((va,dest))
            if not entry<=dest<end:stops.add((dest,"out_of_window"));continue
            merged=state if dest not in states else join(states[dest],state)
            if dest not in states or merged!=states[dest]:states[dest]=merged;todo.append(dest)
    events={}
    # Recompute events from final joined inputs, not stale intermediate states.
    for va,i in ins.items():
        _,event=transfer(i,states[va])
        if event is not None:events[va]=event
    return {"entry":entry,"end":end,"instructions":len(ins),"steps":steps,"edges":len(edges),
            "budget_exhausted":bool(todo),"stops":[[va,s] for va,s in sorted(stops)],"calls":events}
def verify_bodies(img):
    md=decoder();out={}
    for va,raw in BODIES.items():
        require(img.read(va,len(raw))==raw,"locked body bytes "+hex(va))
        ins=list(md.disasm(raw,va))
        require(sum(i.size for i in ins)==len(raw),"body boundary")
        out[hex(va)]=[{"va":i.address,"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str} for i in ins]
    for va,target in STATIC.items():require(int.from_bytes(img.read_raw(va,4),"little")==target,"static cell "+hex(va))
    return out
def write(p,v):p.write_text(json.dumps(v,indent=2,sort_keys=True)+"\n")
def owner_entries(row,img):
    result=[]
    for x in row.get("ghidra_function_rvas",[]):
        try:rva=int(x,16) if isinstance(x,str) else int(x)
        except (ValueError,TypeError):continue
        if 0<=rva<img.size:result.append(img.base+rva)
    return result
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",required=True,type=pathlib.Path);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    with tempfile.TemporaryDirectory() as tmp:
        with zipfile.ZipFile(download(PIN["artifact"],pathlib.Path(tmp))) as z:
            require({"recovery.sqlite","summary.json","receiver_constructor.json"}<=members(z),"source members")
            s=read_json(z,"summary.json");prior=read_json(z,"receiver_constructor.json")
            require(s["installer"]=="0x660850d8" and s["runtime_slot14_candidates"]==250 and s["dsx_pending"]==23,"source scope")
            with z.open("recovery.sqlite") as f,(out/"recovery.sqlite").open("wb") as g:shutil.copyfileobj(f,g)
    imgs={n:PEImage(ROOT/"decompiler/sorteio_original"/n) for n in ("MSVBVM60.DLL","MSDERUN.DLL","Sorteio.exe")}
    rt=imgs["MSVBVM60.DLL"];exe=imgs["Sorteio.exe"];de=imgs["MSDERUN.DLL"]
    bodies=verify_bodies(rt)
    db=sqlite3.connect(out/"recovery.sqlite")
    try:
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","source integrity")
        for name,img in imgs.items():
            require(db.execute("SELECT count(*) FROM batch_checkpoints WHERE target=? AND json_extract(data,'$.source_sha256')=?",("decompiler/sorteio_original/"+name,img.sha)).fetchone()[0]==3,"PE identity")
        for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
            if not path.endswith("/ULTIMO_PONTO.md"):require(sha(ROOT/path)==h,"historical evidence changed")
        queue=list(rows(CONTRACTS/"DSX_PENDENTES_PRIORIDADE_V2.csv"))
        require(len(queue)==23,"DSX count")
        ids=collections.defaultdict(set);metadata=collections.defaultdict(set);entry_set=set()
        for item in queue:
            k=item["id"]
            for field in ("id","recordset_id"):
                if item[field] and int(item[field],16)!=MASK:ids[int(item[field],16)].add(k)
            for field in ("descriptor","controlinfo","independent_binder"):
                if item[field]:metadata[int(item[field],16)].add(k)
            if item["independent_binder"]:entry_set.add(int(item["independent_binder"],16))
        for item in rows(CONTRACTS/"DE_DSX_EMBEDDED_RUNTIME_MAP.csv"):
            if item["dispid"] in {r["id"] for r in queue}:metadata[int(item["pe_va"],16)].add(item["dispid"])
        selected={n:set() for n in imgs}
        selected["MSVBVM60.DLL"].update(BODIES)
        selected["MSVBVM60.DLL"].update([0x6606D477,0x6606484B,0x660A5D65,0x6605AE3D,0x660851EF,0x66008109,0x6600811E,0x66008C0A,0x660E3763,0x660CA189])
        selected["Sorteio.exe"].update(entry_set)
        graph={}
        for name,img in imgs.items():
            graph[name]={img.base+rva:json.loads(raw) for rva,raw in db.execute("SELECT rva,data FROM com_global_calls WHERE binary_sha256=?",(img.sha,))}
        for row in prior["runtime_slot14_candidates"]:selected["MSVBVM60.DLL"].update(owner_entries(row,rt))
        for va,row in graph["MSDERUN.DLL"].items():
            if row.get("iat_rva") in (0x572121D0-de.base,0x572121D4-de.base):selected["MSDERUN.DLL"].update(owner_entries(row,de))
        for va,row in graph["Sorteio.exe"].items():
            if row.get("slot") in (0x6f8,0x6fc):selected["Sorteio.exe"].update(owner_entries(row,exe))
        for rva, in db.execute("SELECT rva FROM batch_evidence WHERE binary_sha256=? AND kind='inventory_seed'",(exe.sha,)):
            if rva is not None:selected["Sorteio.exe"].add(exe.base+rva)
        control_rows=list(rows(CONTRACTS/"DSX_RESCAN_DISPID_CANDIDATOS.csv"))
        controls={int(r["call_va"],16):int(r["pushed_dispid_candidate"],16) for r in control_rows}
        anchored=[]
        for row in control_rows:
            site=int(row["call_va"],16);begin=int(row["push_va"],16);raw=bytes.fromhex(row["call_hex"])
            require(exe.read(site,len(raw))==raw,"control call bytes")
            result=cfg(exe,begin,site+len(raw))
            event=result["calls"].get(site)
            found=bool(event and any(x and x["constant"]==controls[site] for x in event["args"]))
            anchored.append({"call_va":site,"push_va":begin,"dispid":controls[site],"matched":found,"event":event})
        require(len(anchored)==32 and all(x["matched"] for x in anchored),"anchored positive control regression")
        for va in controls:
            selected["Sorteio.exe"].update(owner_entries(graph["Sorteio.exe"].get(va,{}),exe))
        # Metadata literal references are discovery seeds, not proof of a function entry.
        entries=sorted(exe.base+rva for rva, in db.execute("SELECT DISTINCT rva FROM batch_evidence WHERE binary_sha256=? AND kind='ghidra_function' AND rva IS NOT NULL",(exe.sha,)))
        xrefs=[];md=decoder();md.skipdata=True
        watch=set(metadata)|set(ids)|{0x40D8FC,0x40D900,0x40D92C,0x40EDDC}
        for rva,n,raw in exe.sections:
            for i in md.disasm(exe.data[raw:raw+n],exe.base+rva):
                if not i.id:continue
                vals={o.imm&MASK if o.type==X86_OP_IMM else o.mem.disp&MASK for o in i.operands if o.type in (X86_OP_IMM,X86_OP_MEM)}
                for v in vals&watch:
                    pos=bisect.bisect_right(entries,i.address)-1
                    owner=entries[pos] if pos>=0 and i.address-entries[pos]<2048 else None
                    if owner is not None:selected["Sorteio.exe"].add(owner)
                    xrefs.append({"va":i.address,"bytes":bytes(i.bytes).hex(),"value":v,"nearest_entry_candidate":owner,"commands":sorted(metadata.get(v,set())|ids.get(v,set()))})
        analyses={};observations=collections.defaultdict(list);truncated={}
        for name,img in imgs.items():
            wanted=sorted(selected[name]);truncated[name]=max(0,len(wanted)-800)
            for va in wanted[:800]:
                if img.read(va,1) is None:continue
                result=cfg(img,va,va+len(BODIES[va]) if name=="MSVBVM60.DLL" and va in BODIES else None)
                analyses[(name,va)]=result
                for site,event in result["calls"].items():
                    if site in graph[name]:
                        observations[(name,site)].append({"entry":va,"bounded_convergence":not result["budget_exhausted"],**event})
        slot14=[]
        for row in prior["runtime_slot14_candidates"]:
            va=row["va"];obs=observations["MSVBVM60.DLL",va]
            matched=[o for o in obs if o["static_or_direct_target_hint"]==0x66085131]
            slot14.append({"va":va,"observations":obs,"classification":"static_factory_cell_candidate" if matched else "cfg_candidate" if obs else "uncovered",
                           "receiver_confirmed":False})
        factory=[];dsx=[];stream=[];descriptor=[];matched_controls=set()
        for (name,va),obs in observations.items():
            for event in obs:
                vals={v["constant"] for v in event["args"] if v is not None and v["constant"] is not None}
                root=event["target"]["root"] if event["target"] else ""
                if name=="MSVBVM60.DLL" and (event["static_or_direct_target_hint"]==0x66085131 or root in ("static_cell:0x6610dccc","static_cell:0x6610dd0c")):
                    factory.append({"va":va,**event,"status":"candidate_not_runtime_proof"})
                if name=="MSDERUN.DLL" and graph[name][va].get("iat_rva") in (0x572121D0-de.base,0x572121D4-de.base):stream.append({"va":va,**event})
                if name=="Sorteio.exe":
                    if controls.get(va) in vals:matched_controls.add(va)
                    # Register constants are separate observations, not proof of argument position.
                    regvals={v["constant"] for v in event["registers"].values() if v is not None and v["constant"] is not None}
                    for v in (vals|regvals) & (set(ids)|set(metadata)):
                        for k in ids.get(v,set())|metadata.get(v,set()):
                            dsx.append({"va":va,"dispid":k,"value":v,"location":"stack_candidate" if v in vals else "register_candidate",**event,"status":"candidate_not_receiver_proof"})
                    if (vals|regvals)&{0x40D8FC,0x40D900,0x40D92C,0x40EDDC}:descriptor.append({"va":va,**event})
        # Every candidate is persisted with its entry and source address.
        outputs={"locked_bodies":bodies,"slot14_review":slot14,"factory_candidates":factory,"descriptor_xrefs":xrefs,
                 "descriptor_call_candidates":descriptor,"stream_contexts":stream,"dsx_candidates":dsx,
                 "cfg_reports":[{"module":n,**v,"calls":[{"va":site,**event} for site,event in v["calls"].items()]} for (n,e),v in analyses.items()],
                 "positive_controls":anchored,"dsx_pending":queue}
        db.execute("CREATE TABLE cfg_interprocedural_evidence(kind TEXT,ordinal INTEGER,data TEXT NOT NULL,PRIMARY KEY(kind,ordinal))")
        for kind,v in outputs.items():
            write(out/(kind+".json"),v)
            items=v if isinstance(v,list) else [{"key":k,"data":x} for k,x in v.items()]
            db.executemany("INSERT INTO cfg_interprocedural_evidence VALUES(?,?,?)",((kind,i,json.dumps(x,sort_keys=True)) for i,x in enumerate(items)))
        db.commit();require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","output integrity")
        summary={"source_artifact":PIN["artifact"]["id"],"locked_bodies":len(bodies),"locked_body_bytes":sum(map(len,BODIES.values())),
                 "cfg_entries":len(analyses),"cfg_entries_truncated":truncated,"cfg_budget_exhausted":sum(v["budget_exhausted"] for v in analyses.values()),
                 "slot14_total":len(slot14),"slot14_classes":dict(collections.Counter(x["classification"] for x in slot14)),
                 "factory_candidates":len(factory),"descriptor_operand_candidates":len(xrefs),"descriptor_call_candidates":len(descriptor),
                 "stream_contexts":len(stream),"dsx_candidate_observations":len(dsx),"dsx_commands_with_candidates":len({x["dispid"] for x in dsx}),
                 "historical_controls_total":len(controls),"anchored_controls_matched":sum(x["matched"] for x in anchored),"cfg_controls_matched":len(matched_controls),
                 "dsx_pending":23,"new_confirmed_dsx_calls":0,"receiver_confirmed":False,"record_factory_consumer_confirmed":False,
                 "designer_base_confirmed":False,"descriptor_stream_producer_confirmed":False,"equivalence_certified":False,
                 "scope":"bounded CFG must-join; selected roots; conventional nonvolatile-register hypothesis; unknown calls invalidate prior memory and use a fresh relative stack root; direct constructor summaries only; not whole-program proof"}
        write(out/"summary.json",summary);print(json.dumps(summary,indent=2))
    finally:db.close()
if __name__=="__main__":main()
