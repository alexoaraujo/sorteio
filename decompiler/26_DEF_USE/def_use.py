#!/usr/bin/env python3
"""Conservative bounded x86 def-use candidates over audited original PE bytes."""
import argparse, collections, dataclasses, json, pathlib, shutil, sqlite3, sys, tempfile, zipfile
import capstone as cs
from capstone.x86_const import X86_OP_REG, X86_OP_IMM, X86_OP_MEM, X86_REG_INVALID
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/17_BASE_CONHECIMENTO"))
from historical_graph import require, CONTRACTS
from com_dsx_graph import PEImage
from recovery_engine import rows
from batch_knowledge import download, members, read_json, sha
PIN=json.loads((HERE/"pin.json").read_text())
MASK=0xffffffff
REGS={"eax","ebx","ecx","edx","esi","edi","ebp","esp"}
TABLES={0x6602AE88,0x6602D3D8,0x6602D3C8,0x66028D10,0x57212778}
RECORDS={0x6610DCB8,0x6610DCF8,0x6610DCCC,0x6610DD0C,0x6601A2C0}
DESCRIPTORS={0x40D8FC,0x40D900,0x40D92C,0x4283EC,0x40EDDC,0x40F1A8,0x40F1AC}
@dataclasses.dataclass(frozen=True)
class V:
    expr:str
    value:int|None=None
    origins:tuple=()
    def json(self): return {"expression":self.expr,"constant":self.value,"definitions":list(self.origins)}
def make(expr,value=None,*args,site=None):
    origins=tuple(dict.fromkeys([a for v in args for a in v.origins]+([site] if site is not None else [])))[-12:]
    return V(expr if len(expr)<=220 else "unknown_complex",value,origins)
def constant(n,site=None):
    n&=MASK
    return make(hex(n),n,site=site)
def combine(a,b,sign,site=None):
    val=(a.value+sign*b.value)&MASK if a.value is not None and b.value is not None else None
    if val is not None:return make(hex(val),val,a,b,site=site)
    if b.value==0:return make(a.expr,a.value,a,b,site=site)
    return make("("+a.expr+("+" if sign==1 else "-")+b.expr+")",None,a,b,site=site)
def decoder():
    m=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);m.detail=True;m.skipdata=True;return m
class State:
    def __init__(self): self.reset()
    def reset(self):
        self.reg={r:V(r+"_in") for r in REGS};self.mem={};self.stack=[]
    def addr(self,i,m):
        a=self.reg.get(i.reg_name(m.base),V(i.reg_name(m.base) or "unknown")) if m.base else constant(0)
        if m.index:
            idx=self.reg.get(i.reg_name(m.index),V(i.reg_name(m.index) or "unknown"))
            v=make("("+idx.expr+"*"+str(m.scale)+")",(idx.value*m.scale)&MASK if idx.value is not None else None,idx)
            a=combine(a,v,1)
        return combine(a,constant(m.disp),1) if m.disp else a
    def read(self,i,o):
        if o.type==X86_OP_IMM:return constant(o.imm,i.address)
        if o.type==X86_OP_REG:return self.reg.get(i.reg_name(o.reg),V(i.reg_name(o.reg) or "unknown"))
        if o.type==X86_OP_MEM:
            a=self.addr(i,o.mem)
            if o.size==4 and a.expr in self.mem:return self.mem[a.expr]
            return make("load"+str(o.size*8)+"("+a.expr+")",None,a,site=i.address)
        return V("unknown")
    def assign(self,i,o,v):
        v=make(v.expr,v.value,v,site=i.address)
        if o.type==X86_OP_REG:
            n=i.reg_name(o.reg)
            if n in REGS:
                if n=="esp": self.stack=[];self.mem={}
                self.reg[n]=v;return
            self.reset();return
        if o.type==X86_OP_MEM:
            a=self.addr(i,o.mem)
            # Unknown writes may alias previous stores. Keep only the latest exact dword.
            self.mem={}
            if o.size==4:self.mem[a.expr]=v
            return
        self.reset()
    def step(self,i):
        if not i.id:self.reset();return None
        op=i.operands; m=i.mnemonic
        if i.group(cs.CS_GRP_CALL):
            v=self.read(i,op[0]) if op else V("unknown")
            result={"target":v.json(),"pushes_latest_first":[x.json() for x in reversed(self.stack[-12:])]}
            self.reset();return ("call",result)
        if i.group(cs.CS_GRP_JUMP) or i.group(cs.CS_GRP_RET) or i.group(cs.CS_GRP_INT):
            self.reset();return None
        if m=="push" and len(op)==1:
            v=self.read(i,op[0]); self.stack.append(v)
            self.stack=self.stack[-24:]
            self.reg["esp"]=combine(self.reg["esp"],constant(4),-1,i.address)
            return None
        if m=="pop" and len(op)==1:
            v=self.stack.pop() if self.stack else V("unknown_pop")
            self.reg["esp"]=combine(self.reg["esp"],constant(4),1,i.address)
            self.assign(i,op[0],v);return None
        if m=="mov" and len(op)==2:
            v=self.read(i,op[1]); event=None
            if op[0].type==X86_OP_MEM:
                event=("store",{"address":self.addr(i,op[0].mem).json(),"value":v.json(),"size":op[0].size})
            self.assign(i,op[0],v);return event
        if m=="lea" and len(op)==2 and op[1].type==X86_OP_MEM:
            self.assign(i,op[0],self.addr(i,op[1].mem));return None
        if m in ("add","sub") and len(op)==2:
            self.assign(i,op[0],combine(self.read(i,op[0]),self.read(i,op[1]),1 if m=="add" else -1,i.address));return None
        if m=="xor" and len(op)==2 and op[0].type==op[1].type==X86_OP_REG and op[0].reg==op[1].reg:
            self.assign(i,op[0],constant(0,i.address));return None
        if m in ("cmp","test","nop","cld"):return None
        self.reset();return None
def inst(i):
    return {"va":i.address,"bytes":bytes(i.bytes).hex(),"mnemonic":i.mnemonic,"operand":i.op_str}
def refs(i,targets):
    if not i.id:return []
    res=[]
    for o in i.operands:
        if o.type==X86_OP_IMM:
            v=o.imm&MASK
            if v in targets:res.append({"kind":"immediate","target":v})
        elif o.type==X86_OP_MEM:
            v=o.mem.disp&MASK
            if v in targets:res.append({"kind":"memory_displacement","target":v,"base":i.reg_name(o.mem.base),"index":i.reg_name(o.mem.index),"scale":o.mem.scale})
    return res
def snapshot_at(img,begin,end):
    raw=img.read(begin,end-begin)
    require(raw is not None,"window unmapped")
    state=State(); trace=[]; last=None
    for i in decoder().disasm(raw,begin):
        event=state.step(i)
        trace.append({**inst(i),"event":event})
        last=i.address+i.size
    require(last==end,"window boundary "+hex(begin))
    return trace
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",required=True,type=pathlib.Path);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    with tempfile.TemporaryDirectory() as tmp:
        with zipfile.ZipFile(download(PIN["artifact"],pathlib.Path(tmp))) as z:
            require({"recovery.sqlite","summary.json","receiver_focus.json","dsx_priority_queue.json"}<=members(z),"input members")
            s=read_json(z,"summary.json");queue=read_json(z,"dsx_priority_queue.json")
            require(s["dsx_pending"]==len(queue)==23 and s["new_confirmed_dsx_calls"]==0 and s["istream_slots_verified"]==14,"input scope")
            with z.open("recovery.sqlite") as f,(out/"recovery.sqlite").open("wb") as g:shutil.copyfileobj(f,g)
    imgs={n:PEImage(ROOT/"decompiler/sorteio_original"/n) for n in ("Sorteio.exe","MSVBVM60.DLL","MSDERUN.DLL")}
    exe=imgs["Sorteio.exe"];rt=imgs["MSVBVM60.DLL"]
    db=sqlite3.connect(out/"recovery.sqlite")
    try:
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","source SQLite")
        require(db.execute("SELECT count(*) FROM com_global_calls").fetchone()[0]==124538,"source graph")
        for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
            if not path.endswith("/ULTIMO_PONTO.md"):require(sha(ROOT/path)==h,"historical source changed")
        for name,img in imgs.items():
            require(db.execute("SELECT count(*) FROM batch_checkpoints WHERE target=? AND json_extract(data,'$.source_sha256')=?",("decompiler/sorteio_original/"+name,img.sha)).fetchone()[0]==3,"PE identity")
        # Positive controls are explicit byte-verified historical push-to-call windows, not a whole-image recall claim.
        controls=[]
        for row in rows(CONTRACTS/"DSX_RESCAN_DISPID_CANDIDATOS.csv"):
            begin=int(row["push_va"],16);site=int(row["call_va"],16);raw=bytes.fromhex(row["call_hex"])
            require(exe.read(site,len(raw))==raw,"control call bytes")
            trace=snapshot_at(exe,begin,site+len(raw))
            last=trace[-1]["event"]
            expected=int(row["pushed_dispid_candidate"],16)
            found=last is not None and last[0]=="call" and any(x["constant"]==expected for x in last[1]["pushes_latest_first"])
            controls.append({"call_va":site,"dispid":expected,"found":found,"trace":trace})
        require(len(controls)==32 and len({x["call_va"] for x in controls})==32,"positive control coverage")
        # Explicit local receiver origin, with exact frame offsets.
        windows={}
        for name,begin,end in [("slot30_receiver",0x6606D4E9,0x6606D4F6),("slot34_receiver",0x6606D4D0,0x6606D4DA),
                               ("caller_push_order",0x6605AEFB,0x6605AF11),("collection_lookup",0x66064882,0x6606489A),
                               ("record_index_load",0x66008097,0x6600809E),("methodlink_copy",0x660CA1ED,0x660CA1F8)]:
            windows[name]=snapshot_at(rt,begin,end)
        pending=collections.defaultdict(set)
        for item in queue:
            for k in ("dispid","recordset"):
                value=int(item[k],16)
                if value!=MASK:pending[value].add(item["dispid"])
        findings=[];dsx=[];stores=[];factory=[];stream=[];whole_controls=set()
        controls_by_site={x["call_va"]:x["dispid"] for x in controls}
        for name,img in imgs.items():
            calls={rva:json.loads(data) for rva,data in db.execute("SELECT rva,data FROM com_global_calls WHERE binary_sha256=?",(img.sha,))}
            boundaries=set()
            for raw, in db.execute("SELECT data FROM batch_evidence WHERE binary_sha256=? AND kind='linear_edge'",(img.sha,)):
                row=json.loads(raw)
                if row.get("target_rva") not in ("",None):boundaries.add(img.base+int(row["target_rva"]))
            for rva, in db.execute("SELECT rva FROM batch_evidence WHERE binary_sha256=? AND kind='ghidra_function'",(img.sha,)):
                if rva is not None:boundaries.add(img.base+rva)
            targets=TABLES|RECORDS|DESCRIPTORS|{0x660851EF,0x66085131,0x66054C60,0x66053E8B,0x660E3763,0x660CA189,0x572121D0,0x572121D4}
            md=decoder()
            for rva,n,raw in img.sections:
                state=State()
                for i in md.disasm(img.data[raw:raw+n],img.base+rva):
                    if i.address in boundaries:state.reset()
                    reference=refs(i,targets)
                    event=state.step(i)
                    common=None
                    if reference:
                        common={"module":name,**inst(i),"references":reference,"status":"linear_candidate"}
                        findings.append(common)
                    if not event:continue
                    kind,e=event
                    if kind=="store" and e["size"]==4 and e["value"]["constant"] in TABLES:
                        stores.append({"module":name,**inst(i),**e,"status":"local_constant_store_candidate"})
                    if kind!="call":continue
                    anchor=calls.get(i.address-img.base)
                    if not anchor or bytes(i.bytes).hex()!=anchor["bytes"].lower():continue
                    c={"module":name,**inst(i),**e,"call_kind":anchor["kind"],"slot":anchor["slot"],"import_symbol":anchor.get("import_symbol"),"receiver_confirmed":False}
                    # Exact absolute record field or symbolic reference to table base; no dereference of mutable data as runtime fact.
                    target=e["target"]["expression"]
                    if name=="MSVBVM60.DLL" and (e["target"]["constant"]==0x66085131 or any(hex(v) in target for v in RECORDS)):
                        factory.append({**c,"status":"record_or_factory_reference_candidate"})
                    if name=="MSDERUN.DLL" and anchor.get("iat_rva") in (0x572121D0-img.base,0x572121D4-img.base):
                        stream.append(c)
                    if name!="Sorteio.exe":continue
                    values={x["constant"] for x in e["pushes_latest_first"] if x["constant"] is not None}
                    if controls_by_site.get(i.address) in values:whole_controls.add(i.address)
                    # Retain literal or propagated constants at actual graph callsites, regardless of receiver.
                    for value in values & pending.keys():
                        for dispid in pending[value]:
                            dsx.append({**c,"dispid":dispid,"propagated_value":value,"status":"argument_constant_candidate"})
        counts=collections.Counter(x["dispid"] for x in dsx)
        queue=[{**x,"def_use_candidates":counts[x["dispid"]],"status":"inconclusive","receiver_def_use":False} for x in queue]
        output={"controls":controls,"target_windows":windows,"operand_references":findings,"vtable_store_candidates":stores,
                "factory_consumer_candidates":factory,"stream_call_contexts":stream,"dsx_def_use_candidates":dsx,"dsx_priority_queue":queue}
        db.execute("CREATE TABLE def_use_evidence(kind TEXT,ordinal INTEGER,data TEXT NOT NULL,PRIMARY KEY(kind,ordinal))")
        for k,v in output.items():
            vals=v if isinstance(v,list) else [{"name":n,"trace":t} for n,t in v.items()]
            db.executemany("INSERT INTO def_use_evidence VALUES(?,?,?)",((k,i,json.dumps(x,sort_keys=True)) for i,x in enumerate(vals)))
            (out/(k+".json")).write_text(json.dumps(v,indent=2,sort_keys=True)+"\n")
        db.commit();require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","output SQLite")
        summary={"source_artifact":PIN["artifact"]["id"],"positive_controls":len(controls),
                 "anchored_controls_matched":sum(x["found"] for x in controls),"whole_image_controls_matched":len(whole_controls),
                 "operand_references":len(findings),"vtable_store_candidates":len(stores),
                 "reader_vtable_store_candidates":[{"module":x["module"],"va":hex(x["va"]),"address":x["address"]} for x in stores if x["value"]["constant"]==0x6602AE88],
                 "factory_consumer_candidates":len(factory),"stream_call_contexts":len(stream),"dsx_def_use_candidates":len(dsx),
                 "dsx_commands_with_candidates":len(counts),"dsx_pending":23,"new_confirmed_dsx_calls":0,
                 "receiver_confirmed":False,"designer_base_confirmed":False,"descriptor_stream_producer_confirmed":False,
                 "equivalence_certified":False,"scope":"bounded linear symbolic candidates; no CFG fixed point, alias/ABI or runtime proof"}
        (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n");print(json.dumps(summary,indent=2))
    finally:db.close()
if __name__=="__main__":main()
