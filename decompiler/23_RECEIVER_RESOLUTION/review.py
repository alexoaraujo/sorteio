"""Verify residual artifacts and correlate DSX metadata without inventing receiver def-use."""
import argparse, collections, csv, hashlib, io, json, os, pathlib, sqlite3, struct, subprocess, sys, tempfile, zipfile
import capstone as cs
from capstone.x86_const import X86_OP_IMM
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/17_BASE_CONHECIMENTO"))
from historical_graph import Image, CONTRACTS
from com_dsx_graph import PEImage, slot_call
from recovery_engine import rows, digest
PIN=json.loads((HERE/"pin.json").read_text())
RUNTIME=json.loads((ROOT/"decompiler/19_MSVBVM60_RESUME/prior-artifacts.json").read_text())
def need(ok,msg):
    if not ok: raise ValueError(msg)
def write(path,data):
    path.write_text(json.dumps(data,ensure_ascii=False,indent=2,sort_keys=True)+"\n",encoding="utf-8")
def fetch(rec,tmp):
    p=tmp/(str(rec["id"])+".zip")
    with p.open("wb") as f:
        subprocess.run(["gh","api","repos/"+os.environ["GITHUB_REPOSITORY"]+"/actions/artifacts/"+str(rec["id"])+"/zip"],stdout=f,check=True)
    need(p.stat().st_size==rec["size"] and digest(p)==rec["sha256"],"archive identity: "+rec["name"])
    return p
def members(path):
    with zipfile.ZipFile(path) as z:
        names=[i.filename for i in z.infolist() if not i.is_dir()]
        need(len(names)==len(set(names)) and z.testzip() is None,"archive layout/CRC")
        return {n:z.read(n) for n in names}
def residual(data,rec,image):
    m=json.loads(data["manifest.json"]); v=json.loads(data["validation.json"])
    need(m["schema"]==2 and m["commit"]==PIN["commit"] and m["kind"]==rec["name"],"manifest identity")
    need(m["source_sha256"]==image.sha==RUNTIME["source_sha256"] and m["parent_project_sha256"]==RUNTIME["project_sha256"],"snapshot identity")
    need(set(data)==set(m["files"])|{"manifest.json"},"member set")
    for n,f in m["files"].items():
        need(len(data[n])==f["size"] and hashlib.sha256(data[n]).hexdigest()==f["sha256"],"member digest")
    need(v["source_sha256"]==image.sha and v["project_sha256"]==RUNTIME["project_sha256"],"validation identity")
    need(rec["name"]=="residual-"+v["rva"]+"-"+v["style"],"residual identity")
    ins=list(csv.DictReader(io.StringIO(data["instructions.tsv"].decode()),delimiter="\t"))
    need(len(ins)==v["instruction_bytes_verified"],"instruction count")
    by={}
    for row in ins:
        rva=int(row["rva"],16); raw=bytes.fromhex(row["bytes"])
        need(rva not in by and image.read(image.base+rva,len(raw))==raw,"original bytes")
        by[rva]=row
    return v,by
def control_edges(image,body):
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32); md.detail=True
    result=[]
    for rva,row in sorted(body.items()):
        raw=bytes.fromhex(row["bytes"]); ins=list(md.disasm(raw,image.base+rva))
        need(len(ins)==1 and ins[0].size==len(raw),"independent instruction boundary")
        i=ins[0]
        for group,kind in ((cs.CS_GRP_CALL,"call"),(cs.CS_GRP_JUMP,"jump"),(cs.CS_GRP_RET,"return")):
            if not i.group(group): continue
            dest=i.operands[0].imm & 0xffffffff if i.operands and i.operands[0].type==X86_OP_IMM else None
            target=image.rva(dest) if dest is not None else None
            status="return" if kind=="return" else "indirect_unresolved" if dest is None else "body" if target in body else "external_body_executable" if image.read(dest,1) else "unmapped_or_external_image"
            result.append({"source_rva":rva,"kind":kind,"mnemonic":i.mnemonic,"operand":i.op_str,"target_rva":target,"target_va":dest,"status":status})
    return result
def ptr(image,va):
    raw=image.read_raw(int(va,16),4)
    need(raw is not None,"unmapped pointer "+va)
    return int.from_bytes(raw,"little")
def graph(db,image):
    def records(kind):
        return [json.loads(x[0]) for x in db.execute("SELECT data FROM integrated_evidence WHERE kind=? ORDER BY identity",(kind,))]
    links=records("methodlinks"); slots=records("de_slot_candidates"); dsx=records("dsx_join")
    need(len(links)==122 and len(dsx)==34 and len(slots)==3,"graph coverage")
    env=[r for r in links if r["form"]=="envJogoBingo" and r["index"] in (0,1)]
    need(len(env)==2,"env links")
    for r in env:
        need(r["binary_sha256"]==image.sha and r["pointer_matches"] and r["native_jump_matches"],"MethodLink structural match")
        va=image.base+r["link_rva"]; raw=image.read_raw(va,4)
        need(raw==struct.pack("<I",image.base+r["thunk_rva"]),"MethodLink pointer")
        jump=image.read(image.base+r["thunk_rva"],5)
        need(jump and jump[0]==0xe9 and image.base+r["thunk_rva"]+5+struct.unpack("<i",jump[1:])[0]==image.base+r["target_rva"],"MethodLink jump")
    exclusions=[]
    owners={r["va"]:r for r in rows(CONTRACTS/"DE_METHODLINK_SLOT_CANDIDATES.csv")}
    for r in slots:
        raw=r["evidence"]["raw"]; site=raw["site"]; owner=owners[site]
        need(r["binary_sha256"]==image.sha and r["bytes_match"] and owner["slot"]==raw["slot"] and owner["bytes"]==raw["bytes"],"slot provenance")
        b=bytes.fromhex(raw["bytes"])
        need(image.read(int(site,16),len(b))==b and slot_call(b)==int(raw["slot"],16),"slot bytes")
        exclusions.append({"site":site,"slot":raw["slot"],"historical_receiver":owner["receiver"],"status":"historical_other_receiver_candidate","env_dispatch_proven":False})
    descriptors={r["dispid"]:r for r in rows(CONTRACTS/"DE_DESCRIPTOR_XREF_FULL.csv")}
    pending=[]
    for r in dsx:
        if not r["priority"]: continue
        q={"command":r["command"],"dispid":r["command_dispid"],"recordset":r["recordset_dispid"],"priority":r["priority"],"status":"inconclusive","receiver_def_use":False}
        d=descriptors.get(r["recordset_dispid"])
        if d:
            need(d["command"]==r["command"] and d["descriptor"]==r["descriptor"],"descriptor identity")
            need(ptr(image,d["forward_pointer_va"])==int(d["descriptor"],16),"forward pointer")
            need(ptr(image,d["back_pointer_va"])==int(d["controlinfo"],16),"back pointer")
            need(ptr(image,d["owner_pointer_va"])==0x40eddc,"owner pointer")
            q.update(descriptor=d["descriptor"],controlinfo=d["controlinfo"],object_offset=d["object_offset"],metadata_verified=True)
        else:
            need(r["recordset_dispid"]=="FFFFFFFF","missing recordset")
            q.update(metadata_verified=False,independent_binder=r["independent_binder"])
        pending.append(q)
    need(len(pending)==23 and sum(r["metadata_verified"] for r in pending)==11,"pending coverage")
    return {"env_methodlinks":env,"slot_exclusions":exclusions,"dsx_pending":pending,
            "com_slot30_chain":rows(CONTRACTS/"DE_SLOT30_RECEIVER_TRACE.csv"),
            "new_confirmed_dsx_calls":0,"env_slot_base_confirmed":False}
def main():
    p=argparse.ArgumentParser(); p.add_argument("--out",required=True,type=pathlib.Path); a=p.parse_args()
    out=a.out.resolve(); need(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output")
    out.mkdir(parents=True)
    image=Image(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    with tempfile.TemporaryDirectory() as d:
        tmp=pathlib.Path(d); bodies={}; runtime=[]
        for rec in PIN["artifacts"]:
            data=members(fetch(rec,tmp))
            if rec["name"]=="recovery-integrated-graph":
                (out/"recovery.sqlite").write_bytes(data["recovery.sqlite"]); continue
            v,body=residual(data,rec,image); key=v["rva"]
            if key in bodies: need(bodies[key]==body,"snapshot instruction disagreement")
            bodies[key]=body; runtime.append({**v,"artifact_id":rec["id"]})
        need(set(bodies)=={"fd05d","103c99"} and len(runtime)==4,"residual coverage")
        cfg={key:control_edges(image,body) for key,body in bodies.items()}
        write(out/"runtime_control_edges.json",cfg); write(out/"runtime_attempts.json",runtime)
        db=sqlite3.connect(out/"recovery.sqlite")
        try:
            result=graph(db,PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe"))
            db.executescript("CREATE TABLE residual_control_edges(engine_rva TEXT, data TEXT); CREATE TABLE dsx_receiver_review(dispid TEXT PRIMARY KEY,data TEXT);")
            for key,edges in cfg.items():
                db.executemany("INSERT INTO residual_control_edges VALUES(?,?)",[(key,json.dumps(e)) for e in edges])
            db.executemany("INSERT INTO dsx_receiver_review VALUES(?,?)",[(r["dispid"],json.dumps(r)) for r in result["dsx_pending"]])
            db.commit(); need(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","SQLite integrity")
        finally: db.close()
        write(out/"receiver_review.json",result)
        summary={"runtime_instructions":{k:len(v) for k,v in bodies.items()},"runtime_edges":{k:len(v) for k,v in cfg.items()},
                 "runtime_pseudocode_candidates":sum(v["status"]=="candidate" for v in runtime),"env_methodlink_structural":len(result["env_methodlinks"]),
                 "other_receiver_candidates":len(result["slot_exclusions"]),"dsx_descriptor_verified":11,"dsx_pending":23,
                 "new_confirmed_dsx_calls":0,"phase_checkpoints":41,"phase_expected":42,"full_snapshot_gate":"HOLD","equivalence_certified":False}
        write(out/"summary.json",summary); print(json.dumps(summary,indent=2))
if __name__=="__main__": main()
