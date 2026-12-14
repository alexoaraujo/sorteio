#!/usr/bin/env python3
"""Focused static receiver review and DSX candidate queue; no semantic promotion."""
import argparse, collections, json, pathlib, sqlite3, struct, sys, tempfile, uuid, zipfile, shutil
import capstone as cs
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_INVALID
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/17_BASE_CONHECIMENTO"))
from historical_graph import require, relative, CONTRACTS
from com_dsx_graph import PEImage, slot_call
from recovery_engine import rows
from batch_knowledge import download, members, read_json, sha
PIN=json.loads((HERE/"pin.json").read_text())
def write(path,obj):
    path.write_text(json.dumps(obj,ensure_ascii=False,indent=2,sort_keys=True)+"\n",encoding="utf-8")
def ptr(img,va):
    b=img.read_raw(va,4); require(b is not None,"pointer unmapped "+hex(va))
    return int.from_bytes(b,"little")
def raw_refs(img,value):
    result=[]; needle=struct.pack("<I",value)
    for rva,n,raw in img.raw_sections:
        data=img.data[raw:raw+n]; start=0
        while (i:=data.find(needle,start))>=0:
            result.append(img.base+rva+i); start=i+1
    return sorted(set(result))
def call_target(img,va):
    raw=img.read(va,5); p=relative(raw,va)
    require(p is not None and p[0]=="call","expected rel32 at "+hex(va))
    return p[1]
def verified_jump(img,va):
    p=relative(img.read(va,5),va)
    require(p is not None and p[0]=="jump","expected jump")
    return p[1]
def operands(i):
    for op in i.operands:
        if op.type==X86_OP_IMM: yield ("immediate",op.imm & 0xffffffff)
        elif op.type==X86_OP_MEM and op.mem.base==X86_REG_INVALID and op.mem.index==X86_REG_INVALID:
            yield ("absolute_memory",op.mem.disp & 0xffffffff)
def decoder():
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32); md.detail=True; md.skipdata=True
    return md
def instruction_record(i):
    return {"va":i.address,"bytes":bytes(i.bytes).hex(),"mnemonic":i.mnemonic,"operand":i.op_str}
def window(img,start,size):
    raw=img.read(start,size)
    require(raw is not None,"window unmapped "+hex(start))
    return [instruction_record(i) for i in decoder().disasm(raw,start) if i.id]
def scan(img,targets,dispids=None,known_calls=None):
    md=decoder(); references=[]; pending=[]; candidates=[]
    for rva,n,raw in img.sections:
        pending=[]
        for i in md.disasm(img.data[raw:raw+n],img.base+rva):
            if not i.id:
                pending=[]; continue
            for kind,value in operands(i):
                if value in targets:
                    references.append({**instruction_record(i),"target":value,"reference_kind":kind,"status":"linear_operand_candidate"})
            if dispids is None: continue
            pending=[x for x in pending if i.address-x["push_va"]<=64]
            if i.mnemonic=="push" and len(i.operands)==1 and i.operands[0].type==X86_OP_IMM:
                value=i.operands[0].imm & 0xffffffff
                for cmd in dispids.get(value,()):
                    pending.append({"command_dispid":cmd,"literal_dispid":value,"push_va":i.address,"push_bytes":bytes(i.bytes).hex()})
            if i.group(cs.CS_GRP_CALL):
                anchor=known_calls.get(i.address-img.base)
                if anchor and bytes(i.bytes).hex().lower()==anchor["bytes"].lower():
                    for x in pending:
                        candidates.append({**x,"call_va":i.address,"call_bytes":bytes(i.bytes).hex(),"call_kind":anchor["kind"],
                            "slot":anchor["slot"],"import_symbol":anchor.get("import_symbol"),
                            "historical_anchors":anchor["historical_anchors"],"receiver_confirmed":False,
                            "status":"literal_proximity_only"})
                pending=[]
            elif i.group(cs.CS_GRP_JUMP) or i.group(cs.CS_GRP_RET) or i.group(cs.CS_GRP_INT):
                pending=[]
    return references,candidates
def load_calls(db,img):
    return {rva:json.loads(data) for rva,data in db.execute("SELECT rva,data FROM com_global_calls WHERE binary_sha256=?",(img.sha,))}
def main():
    p=argparse.ArgumentParser(description=__doc__); p.add_argument("--out",required=True,type=pathlib.Path); a=p.parse_args()
    out=a.out.resolve(); require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output"); out.mkdir(parents=True)
    with tempfile.TemporaryDirectory() as t:
        with zipfile.ZipFile(download(PIN["graph"],pathlib.Path(t))) as z:
            require(members(z)=={"recovery.sqlite","summary.json","methodlink_candidates.json","receiver_pending.json","runtime_control_edges.json"},"graph archive members")
            s=read_json(z,"summary.json"); prior=read_json(z,"receiver_pending.json")
            require(s["calls"]==124538 and s["phase_checkpoints"]==42 and s["dsx_pending"]==23 and s["new_confirmed_receivers"]==0,"graph identity")
            with z.open("recovery.sqlite") as f,(out/"recovery.sqlite").open("wb") as g: shutil.copyfileobj(f,g)
    imgs={n:PEImage(ROOT/"decompiler/sorteio_original"/n) for n in ("Sorteio.exe","MSVBVM60.DLL","MSDERUN.DLL")}
    exe,rt,de=(imgs[n] for n in ("Sorteio.exe","MSVBVM60.DLL","MSDERUN.DLL"))
    db=sqlite3.connect(out/"recovery.sqlite")
    try:
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","input SQLite")
        require(db.execute("SELECT count(*) FROM com_global_calls").fetchone()[0]==124538,"global call count")
        for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
            if not path.endswith("/ULTIMO_PONTO.md"): require(sha(ROOT/path)==h,"historical evidence changed")
        for name,img in imgs.items():
            require(db.execute("SELECT count(*) FROM batch_checkpoints WHERE target=? AND json_extract(data,'$.source_sha256')=?",("decompiler/sorteio_original/"+name,img.sha)).fetchone()[0]==3,"binary identity")
        calls={n:load_calls(db,img) for n,img in imgs.items()}
        links=[]
        for row in rows(CONTRACTS/"DE_METHODLINKS_VERIFICADOS.csv"):
            l,t,d=(int(row[k],16) for k in ("link","thunk","target"))
            require(ptr(exe,l)==t and verified_jump(exe,t)==d and exe.read(t,5)==bytes.fromhex(row["bytes"]),"MethodLink bytes")
            links.append({"link":l,"thunk":t,"target":d,"slot_candidate":int(row["slot_candidate"],16),"pointer_and_jump_verified":True,"absolute_base_confirmed":False})
        sites=[]
        for row in rows(CONTRACTS/"DE_METHODLINK_SLOT_CANDIDATES.csv"):
            va=int(row["va"],16); raw=bytes.fromhex(row["bytes"]); slot=int(row["slot"],16)
            require(exe.read(va,len(raw))==raw and slot_call(raw)==slot,"slot bytes")
            call=calls["Sorteio.exe"][va-exe.base]; require(call["slot"]==slot,"global slot")
            sites.append({"va":va,"slot":slot,"receiver_historical":row["receiver"],"status":"other_receiver_candidate","graph":call})
        observed=[(n,img.base+rva,c["slot"]) for n,img in imgs.items() for rva,c in calls[n].items() if c["slot"] in (0x6f8,0x6fc)]
        require(len(links)==2 and len(sites)==3 and set(observed)=={("Sorteio.exe",x["va"],x["slot"]) for x in sites},"MethodLink coverage")
        # The event sink's 1Ch dispatch is distinct from designer slots.
        require(ptr(exe,0x40F3D8)==0x40F870 and verified_jump(exe,0x40F878)==0x47ACD0,"event sink")
        methodlinks={"links":links,"other_receiver_sites":sites,"event_sink_slot":0x1c,"event_sink_target":0x47acd0,"designer_base_confirmed":False}
        chain={}
        for site,target in [(0x66064883,0x660A5D65),(0x66064895,0x6605AE3D),(0x6605AF0C,0x6606D477),(0x6606D4BE,0x66054C60),(0x66054C69,0x66053E8B),(0x6606D4E4,0x66054848),(0x6606D4FB,0x6605437B)]:
            require(call_target(rt,site)==target,"runtime chain "+hex(site)); chain[hex(site)]=hex(target)
        for site,slot in [(0x6606D4D7,0x34),(0x6606D4F3,0x30)]:
            c=calls["MSVBVM60.DLL"][site-rt.base]; require(c["slot"]==slot,"runtime slot")
        require(ptr(rt,0x6602AEB8)==0x660851EF,"reader table cell")
        require(ptr(rt,0x6602D418)==0x6606752A,"child collection slot")
        table=[{"cell":0x6602AE88+i*4,"slot":i*4,"value":ptr(rt,0x6602AE88+i*4)} for i in range(14)]
        stream=[]
        for row in rows(CONTRACTS/"DE_ISTREAM_VTABLE.csv"):
            cell,target=int(row["cell"],16),int(row["target"],16); require(ptr(rt,cell)==target,"IStream slot")
            stream.append({**row,"pointer_verified":True})
        require(len(stream)==14,"IStream table coverage")
        guid=lambda img,va:str(uuid.UUID(bytes_le=img.read_raw(va,16))).upper()
        require(guid(rt,0x66030980)=="0000000C-0000-0000-C000-000000000046","IStream IID")
        descriptor={"va":0x40D8FC,"raw":exe.read_raw(0x40D8FC,0x50).hex(),
                    "guid_04":guid(exe,0x40D900),"dword_2c":ptr(exe,0x40D928),"clsid_30":guid(exe,0x40D92C)}
        require(descriptor["guid_04"]=="EE42864D-B17A-4963-A5C4-2B75BD3A2894" and descriptor["dword_2c"]==0 and descriptor["clsid_30"]=="3D5C6BF2-69A3-11D0-B393-00A0C9055D8E","descriptor identity")
        targets={"Sorteio.exe":{0x40D8FC,0x40D900,0x40D92C,0x40EDDC,0x40F1A8,0x40F1AC},
                 "MSVBVM60.DLL":{0x6602AE88,0x6602AEB8,0x660851EF,0x66028D10,0x66030980,0x6610DCB8,0x6610DCF8,0x6610DCCC,0x6610DD0C,0x66054C60,0x66053E8B,0x6606D477,0x660A5D65},
                 "MSDERUN.DLL":{0x572121D4,0x572121D0,0x57212778}}
        ids=collections.defaultdict(set)
        for row in prior["dsx_pending"]:
            for key in ("dispid","recordset"):
                v=int(row[key],16)
                if v!=0xffffffff: ids[v].add(row["dispid"])
        require(len(prior["dsx_pending"])==23,"DSX coverage")
        refs={}; literals={}; dsx=[]
        for n,img in imgs.items():
            refs[n],new=scan(img,targets[n],ids if n=="Sorteio.exe" else None,calls[n])
            literals[n]={hex(v):raw_refs(img,v) for v in sorted(targets[n])}
            dsx.extend(new)
        windows={}
        for n,addresses in {"MSVBVM60.DLL":[0x6606D477,0x660851EF,0x660A5D65,0x66054C60,0x66053E8B,0x66008109,0x6608526D,0x6605A425,0x6605B589,0x6606DA5B,0x660E3763],
                            "Sorteio.exe":[0x47ACD0,0x47B890]}.items():
            windows[n]={hex(v):window(imgs[n],v,128) for v in addresses}
        stream_calls=[{**c,"va":de.base+rva} for rva,c in calls["MSDERUN.DLL"].items() if c.get("iat_rva") in (0x572121D4-de.base,0x572121D0-de.base)]
        require(len(stream_calls)>=5,"historical stream import calls")
        counts=collections.Counter(x["command_dispid"] for x in dsx)
        queue=[{**x,"literal_proximity_candidates":counts[x["dispid"]],"status":"inconclusive","receiver_def_use":False} for x in prior["dsx_pending"]]
        result={"methodlinks":methodlinks,"runtime_chain":chain,"reader_table":table,"reader_slot30_target":0x660851EF,
                "receiver_at_6606D4F3_confirmed":False,"istream_vtable":stream,"descriptor":descriptor,
                "msderun_stream_calls":stream_calls,"descriptor_stream_producer_confirmed":False}
        db.executescript("""
        CREATE TABLE dsx_literal_candidates(id INTEGER PRIMARY KEY,dispid TEXT,call_va INTEGER,data TEXT NOT NULL);
        CREATE TABLE dsx_priority_queue(dispid TEXT PRIMARY KEY,data TEXT NOT NULL);
        CREATE TABLE focused_receiver_review(name TEXT PRIMARY KEY,data TEXT NOT NULL);
        CREATE INDEX dsx_literal_dispid ON dsx_literal_candidates(dispid);
        """)
        db.executemany("INSERT INTO dsx_literal_candidates(dispid,call_va,data) VALUES(?,?,?)",((x["command_dispid"],x["call_va"],json.dumps(x)) for x in dsx))
        db.executemany("INSERT INTO dsx_priority_queue VALUES(?,?)",((x["dispid"],json.dumps(x)) for x in queue))
        db.executemany("INSERT INTO focused_receiver_review VALUES(?,?)",((k,json.dumps(v)) for k,v in result.items()))
        db.commit(); require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","output SQLite")
    finally: db.close()
    for name,obj in (("receiver_focus",result),("operand_references",refs),("raw_literal_references",literals),("bounded_windows",windows),("dsx_literal_candidates",dsx),("dsx_priority_queue",queue)): write(out/(name+".json"),obj)
    summary={"source_run":PIN["source_run"],"source_artifact":PIN["graph"]["id"],"methodlink_structural":len(links),
             "methodlink_other_receiver_candidates":len(sites),"methodlink_base_confirmed":False,
             "runtime_direct_chain_verified":len(chain),"reader_slot30_pointer_verified":True,"runtime_receiver_confirmed":False,
             "istream_slots_verified":len(stream),"msderun_stream_calls":len(stream_calls),"descriptor_stream_producer_confirmed":False,
             "operand_references":{n:len(v) for n,v in refs.items()},"descriptor_literal_refs":len(literals["Sorteio.exe"][hex(0x40D8FC)]),
             "dsx_pending":len(queue),"dsx_literal_candidates":len(dsx),"dsx_commands_with_literal_candidates":len(counts),
             "new_confirmed_dsx_calls":0,"equivalence_certified":False}
    write(out/"summary.json",summary); print(json.dumps(summary,indent=2))
if __name__=="__main__": main()
