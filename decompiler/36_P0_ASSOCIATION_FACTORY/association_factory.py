#!/usr/bin/env python3
"""P0: exact cold CFG, conditional COM construction, resource gate and DSX candidate audit."""
import argparse,collections,json,pathlib,struct,sys
import capstone as cs
from capstone.x86_const import X86_OP_IMM,X86_OP_REG
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import blob,import_at,PEImage,require,va,hx,rd16,rd32,own,methodlinks,rows,CONTRACTS
E=json.loads((HERE/"evidence.json").read_text())
def rel(img,site,opcode):
    b=img.read_raw(site,5)
    require(b[0]==opcode,"opcode "+hx(site))
    return (site+5+struct.unpack_from("<i",b,1)[0])&0xffffffff
def summarize(f):
    return {"instructions":len(f["instructions"]),"edges":len(f["edges"]),"stops":f["stops"],"budget_exhausted":f["budget_exhausted"]}
def dsx_audit(exe,pending):
    # Walk only declared procedure entries, never treat a raw byte coincidence as a call.
    inventory=ROOT/"decompiler/15_SORTEIO_EXE/00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv"
    controls=list(rows(CONTRACTS/"DSX_CALLS_CORROBORADOS.csv"))
    roots=sorted({int(r["entry_va"],16) for r in rows(inventory)}|{int(r["procedure_va"],16) for r in controls})
    roots=[x for x in roots if 0x40cc20<=x<0x4dc000 and exe.read_raw(x,1)]
    target_ids=collections.defaultdict(list)
    for r in pending:
        for field in ("id","recordset_id"):
            if r[field]!="FFFFFFFF":target_ids[int(r[field],16)].append({"command":r["command"],"field":field})
    helper_ids={int(k,16):v for k,v in E["dsx_helpers"].items()}
    for site,name in helper_ids.items():require(import_at(exe,site)==("msvbvm60.dll",name),"helper import "+hx(site))
    positive={int(r["call_va"],16):int(r["dispid"],16) for r in controls}
    md=own.cfg.decoder();found={};observed_controls=set();reached_controls=set();coverage=[];all_sites=set()
    for index,entry in enumerate(roots):
        end=min(roots[index+1] if index+1<len(roots) else 0x4dc000,entry+0x10000)
        f=own.structural_cfg(exe,entry,[(entry,end)],budget=16000)
        preds=collections.defaultdict(set)
        for src,dst in f["edges"]:preds[dst].add(src)
        coverage.append({"entry":hx(entry),"end_exclusive":hx(end),**summarize(f)})
        for call in f["calls"]:
            site=call["va"];raw=bytes.fromhex(call["bytes"])
            if len(raw)!=6 or raw[:2]!=bytes.fromhex("ff15"):continue
            iat=struct.unpack_from("<I",raw,2)[0]
            if iat not in helper_ids:continue
            all_sites.add(site)
            if site in positive:reached_controls.add(site)
            path=[];cur=site
            for _ in range(28):
                prev=preds.get(cur,set())
                if len(prev)!=1:break
                prev=next(iter(prev))
                if prev not in f["instructions"]:break
                ins=own.cfg.decode(exe,md,prev)
                if ins is None or prev+ins.size!=cur or ins.group(cs.CS_GRP_CALL) or ins.group(cs.CS_GRP_JUMP):break
                path.append(ins);cur=prev
            constants={};pushes=[]
            for ins in reversed(path):
                ops=ins.operands
                if ins.mnemonic=="push" and ops:
                    op=ops[0]
                    value=(op.imm&0xffffffff,ins.address) if op.type==X86_OP_IMM else constants.get(op.reg) if op.type==X86_OP_REG else None
                    if value is not None:pushes.append({"push":hx(ins.address),"value":value[0],"producer":hx(value[1])})
                # Propagate only exact full 32-bit register constants, invalidate aliases on any other write.
                try:_,writes=ins.regs_access()
                except cs.CsError:writes=[]
                aliases={"eax":("eax","ax","al","ah"),"ebx":("ebx","bx","bl","bh"),"ecx":("ecx","cx","cl","ch"),"edx":("edx","dx","dl","dh"),"esi":("esi","si"),"edi":("edi","di"),"ebp":("ebp","bp"),"esp":("esp","sp")}
                written={ins.reg_name(x) for x in writes}
                old=dict(constants)
                for reg in list(constants):
                    if written.intersection(aliases.get(ins.reg_name(reg),(ins.reg_name(reg),))):constants.pop(reg,None)
                if len(ops)==2 and ops[0].type==X86_OP_REG and ins.reg_name(ops[0].reg) in aliases and ops[0].size==4:
                    dest=ops[0].reg;src=ops[1]
                    if ins.mnemonic=="mov":
                        if src.type==X86_OP_IMM:constants[dest]=(src.imm&0xffffffff,ins.address)
                        elif src.type==X86_OP_REG and src.reg in old:constants[dest]=old[src.reg]
                    elif ins.mnemonic in ("add","sub") and src.type==X86_OP_IMM and dest in old:
                        constants[dest]=((old[dest][0]+(1 if ins.mnemonic=="add" else -1)*src.imm)&0xffffffff,ins.address)
                    elif ins.mnemonic=="xor" and src.type==X86_OP_REG and src.reg==dest:constants[dest]=(0,ins.address)
            if site in positive and any(p["value"]==positive[site] for p in pushes):observed_controls.add(site)
            for p in pushes:
                if p["value"] in target_ids:
                    key=(site,p["push"],p["value"])
                    found[key]={"entry":hx(entry),"call":hx(site),"iat":hx(iat),"helper":helper_ids[iat],**p,"commands":target_ids[p["value"]],"status":"candidate_only_argument_role_and_receiver_unproven"}
    return {"roots":len(roots),"reachable_helper_sites":len(all_sites),"positive_controls":len(positive),"positive_controls_reached":len(reached_controls),"positive_controls_value_observed":len(observed_controls),"observed_control_sites":[hx(v) for v in sorted(observed_controls)],"coverage":coverage,"pending_candidate_observations":list(found.values()),"new_confirmed_dsx_calls":0,"scope":"bounded intraprocedural CFG; unique-fallthrough predecessor, exact register constants; no interprocedural receiver or argument-position proof"}
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);ap.add_argument("--skip-dsx",action="store_true");a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    exe=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe")
    de=PEImage(ROOT/"decompiler/sorteio_original/MSDERUN.DLL")
    for img,key in ((rt,"runtime"),(exe,"exe"),(de,"msderun")):require(blob(img)==E[key+"_blob"],key+" blob")
    for img,key in ((rt,"rt_locks"),(exe,"exe_locks"),(de,"msderun_locks")):
        for site,raw in E[key].items():require(img.read_raw(va(site),len(bytes.fromhex(raw)))==bytes.fromhex(raw),"lock "+site)
    for site,target in E["direct_calls"].items():require(rel(rt,va(site),0xe8)==va(target),"call "+site)
    for site,target in E["jumps"].items():require(rel(rt,va(site),0xe9)==va(target),"jump "+site)
    for site,name in E["imports"].items():require(list(import_at(rt,va(site)))==name,"import "+site)
    require(rd32(rt,0x660289d0)==0x6604f2d3 and rd32(rt,0x660289d8)==0x6604df57,"type20 owner dispatch")
    require(rt.read_raw(0x6604deca,7)==bytes.fromhex("c7461cd0890266"),"final type20 subinterface store")
    require(rt.read_raw(0x6601ba84,6)==bytes.fromhex("8b35c8e61066"),"type20 selector allocation")
    require(rd32(exe,0x40d8fc+0x44)==0 and rd32(exe,0x40d8fc+0x48)==0x4283ec,"payload gate input")
    require(rt.read_raw(0x6606e2ec,10)==bytes.fromhex("83784400750433c05ec3"),"zero payload gate")
    require(rd32(de,0x572126b4)==0x57204c4c,"MSDERUN Load slot")
    require(rd16(exe,0x40eddc+0x60)==2 and rd16(exe,0x40eddc+0x62)==0 and rd32(exe,0x40eddc+0x68)==0x40f1a8,"MethodLinks input")
    require(rd32(exe,0x40f1a8)==0x40f878 and rd32(exe,0x40f1ac)==0x40f885,"MethodLinks pointer cells")
    for site,target in ((0x40f878,0x47acd0),(0x40f885,0x47b890)):require(rel(exe,site,0xe9)==target,"MethodLinks thunk")
    require(rt.read_raw(0x6601bb32,3)==bytes.fromhex("89463c"),"entry save")
    require(rt.read_raw(0x6601bb8d,8)==bytes.fromhex("8946208b0389781c"),"old link and owner backlink")
    require(rt.read_raw(0x6601bb75,5)==bytes.fromhex("e82f510300"),"record lookup")
    require(rt.read_raw(0x6607805e,5)==bytes.fromhex("e8f859ffff"),"tag13 lookup")
    flows={name:own.structural_cfg(rt,ranges[0][0],ranges) for name,ranges in E["ranges"].items()}
    for name in ("association","lookup","insertion","host_creation","type20_constructor","type20_init","com_factory","nonnull_allocator","payload_gate","basic_methodlinks_builder","owner_base_init"):
        require(not flows[name]["stops"] and not flows[name]["budget_exhausted"],"CFG closure "+name)
    links=methodlinks(exe);require(len(links)==122 and all(x["pointer_matches"] for x in links),"MethodLinks regression")
    pending=list(rows(CONTRACTS/"DSX_PENDENTES_PRIORIDADE_V2.csv"));require(len(pending)==23,"DSX queue regression")
    dsx=dsx_audit(exe,pending) if not a.skip_dsx else {"skipped":True,"new_confirmed_dsx_calls":0}
    summary={"semantic_status":"PARTIAL","locks":sum(len(E[k]) for k in ("rt_locks","exe_locks","msderun_locks")),"direct_calls_verified":len(E["direct_calls"]),"cold_jumps_verified":len(E["jumps"]),"cfg":{name:summarize(f) for name,f in flows.items()},"association_cfg_closed":True,"lookup_insertion_cfg_closed":True,"type20_owner_path_specific":True,"type20_owner_vtable":"660289D0","type20_init_target":"6604F2D3","conditional_factory_paths_verified":True,"owner_backlink_patch_path_specific":True,"owner_base_init":"66009BF6","owner_backlink_patch":"6601BB92","owner_record_identity_confirmed":False,"descriptor_zero_gate_excludes_payload_read":True,"descriptor_stream_producer_confirmed":False,"methodlinks_pointers_verified":len(links),"basic_class_conditional_slots":["1C","20"],"public_designer_base_confirmed":False,"dsx_pending":len(pending),"new_confirmed_dsx_calls":0,"dsx_audit":{k:v for k,v in dsx.items() if k not in ("coverage","pending_candidate_observations","observed_control_sites")},"dsx_pending_candidate_observations":len(dsx.get("pending_candidate_observations",[])),"receiver_confirmed":False,"ownership_confirmed":False,"equivalence_certified":False}
    for name,val in (("summary",summary),("flows",flows),("dsx_candidate_audit",dsx),("type20_owner",E["type20"]),("methodlinks_env",[x for x in links if x["form"]=="envJogoBingo"]),("dsx_pending",pending)):
        (out/(name+".json")).write_text(json.dumps(val,indent=2,sort_keys=True)+chr(10),encoding="utf-8")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
