#!/usr/bin/env python3
"""Ordered P0 audit, 1-8. Static original-byte evidence only."""
import argparse, collections, csv, json, pathlib, struct, subprocess, sys
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage, blob, require, own, rd32
import capstone as cs
from capstone.x86_const import X86_OP_MEM, X86_OP_IMM
REG=json.loads((ROOT/"decompiler/37_P0_THREAD_REGISTRY_QI/class_registry_evidence.json").read_text())
QI=json.loads((ROOT/"decompiler/37_P0_THREAD_REGISTRY_QI/msderun_qi_evidence.json").read_text())
CP=json.loads((ROOT/"decompiler/21_RECOVERY_CONTROL/marco05_checkpoint.json").read_text())
CON=ROOT/"decompiler/15_SORTEIO_EXE/03_CONTRATOS"
def hx(x): return f"{x:08X}"
def read_csv(p):
    with p.open(encoding="utf-8-sig",newline="") as f: return list(csv.DictReader(f))
def run_script(path,*args):
    subprocess.run([sys.executable,str(ROOT/path),*map(str,args)],cwd=ROOT,check=True,stdout=subprocess.DEVNULL)
def readj(p): return json.loads(p.read_text(encoding="utf-8"))
def writej(p,x): p.write_text(json.dumps(x,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
def cfg(img,entry,ranges):
    c=own.structural_cfg(img,entry,ranges,budget=16000)
    require(not c["stops"] and not c["budget_exhausted"],"CFG closure "+hx(entry))
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True
    listing=[]
    for a,raw in sorted(c["instructions"].items()):
        i=next(md.disasm(bytes.fromhex(raw),a))
        listing.append({"va":hx(a),"bytes":raw,"instruction":i.mnemonic+" "+i.op_str})
    return {"entry":hx(entry),"instructions":len(listing),"edges":len(c["edges"]),"stops":c["stops"],"listing":listing,"calls":c["calls"]}
def anchor(img,va,raw):
    b=bytes.fromhex(raw)
    require(img.read_raw(va,len(b))==b,"anchor "+hx(va))
def executable_sections(img):
    p=struct.unpack_from("<I",img.data,60)[0]
    start=p+24+struct.unpack_from("<H",img.data,p+20)[0]
    for i in range(struct.unpack_from("<H",img.data,p+6)[0]):
        o=start+i*40
        rva,n,off=struct.unpack_from("<III",img.data,o+12)
        if struct.unpack_from("<I",img.data,o+36)[0]&0x20000000:
            yield img.base+rva,img.data[off:off+n]
def raw_refs(img,value):
    needle=struct.pack("<I",value); found=[]
    for base,raw in executable_sections(img):
        pos=0
        while (off:=raw.find(needle,pos))>=0:
            found.append(hx(base+off));pos=off+1
    return found
def mem_operand_candidates(img,disp):
    # Decode every possible start within 15 bytes before each raw disp32;
    # instruction boundary not known, so report only candidates, never callsite proof.
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True
    needle=struct.pack("<I",disp);found={}
    for base,raw in executable_sections(img):
        pos=0
        while (off:=raw.find(needle,pos))>=0:
            pos=off+1
            for begin in range(max(0,off-11),off):
                i=next(md.disasm(raw[begin:begin+15],base+begin,count=1),None)
                if not i or i.disp_size!=4 or begin+i.disp_offset!=off: continue
                if not any(o.type==X86_OP_MEM and o.mem.disp&0xffffffff==disp for o in i.operands): continue
                found[hx(i.address)]={"va":hx(i.address),"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str}
    return list(sorted(found.values(),key=lambda x:x["va"]))
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output outside repo");out.mkdir(parents=True)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    exe=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe")
    de=PEImage(ROOT/"decompiler/sorteio_original/MSDERUN.DLL")
    require(blob(rt)==REG["blobs"]["runtime"] and blob(exe)==REG["blobs"]["exe"] and blob(de)==QI["blobs"]["msderun"],"original blobs")
    steps=[]
    def stage(n,target,status,detail):
        steps.append({"order":n,"target":target,"status":status,**detail})
        print("STAGE",n,target,status,flush=True)
    # 1. Cache key and read. Revalidate existing proof, expand disassembly.
    run_script("decompiler/37_P0_THREAD_REGISTRY_QI/class_registry.py","--out",out/"registry")
    cache_get=cfg(rt,0x6600C165,REG["ranges"]["cache_get"])
    find=cfg(rt,0x6600C194,REG["ranges"]["cache_find"])
    anchor(rt,0x6601C659,"3b7c2410");anchor(rt,0x6601C647,"8b4004")
    stage(1,"6600C165","PASS_STATIC_CACHE_CONTRACT",{"key_compare":"6601C659","value_read":"6601C647","cfg":[cache_get,find],"runtime_key_confirmed":False})
    # 2. Cache publication.
    put=cfg(rt,0x6605BD62,REG["ranges"]["cache_put"])
    anchor(rt,0x6605BE1D,"8930897804")
    stage(2,"6605BD62","PASS_STATIC_CACHE_PUBLICATION",{"publication":"6605BE1D","pair_layout":["metadata_pointer","factory_pointer"],"cfg":put,"actual_factory_identity_confirmed":False})
    # 3. Factory branches and identity.
    factory=cfg(rt,0x6606E3BC,[(0x6606E3BC,0x6606E544)])
    anchor(rt,0x6606E3F7,"85c00f859a000000")
    post=[i for i in factory["listing"] if 0x6606E499<=int(i["va"],16)]
    require(post and post[0]["va"]=="6606E499","factory cache-hit join")
    stage(3,"6606E499","PASS_STATIC_FACTORY_JOIN",{"post_join_listing":post,"cfg_instructions":factory["instructions"],"cfg_edges":factory["edges"],"runtime_factory_confirmed":False})
    # 4. Publication and candidate consumers; raw starts not proven instructions.
    anchor(rt,0x6606E525,"8981bc0e0000")
    consumers=mem_operand_candidates(rt,0xEBC)
    require(any(c["va"]=="6606E525" for c in consumers),"positive control EBC")
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True
    candidate_detail=[]
    for c in consumers:
        a=int(c["va"],16)
        i=next(md.disasm(bytes.fromhex(c["bytes"]),a))
        accesses=[]
        for o in i.operands:
            if o.type==X86_OP_MEM and o.mem.disp==0xEBC:
                accesses.append({"read":bool(o.access&cs.CS_AC_READ),"write":bool(o.access&cs.CS_AC_WRITE)})
        candidate_detail.append({**c,"access":accesses})
    # Decode the bounded bytes immediately after the previously verified factory range.
    # This is a local listing, not a proven function entry or reachable execution.
    following=[{"va":hx(i.address),"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str}
               for i in md.disasm(rt.read_raw(0x6606E544,0x50),0x6606E544)]
    # Closed accessor body, starting at the prologue following the factory.
    accessor=cfg(rt,0x6606E544,[(0x6606E544,0x6606E581)])
    anchor(rt,0x6606E54B,"b970e41066")
    anchor(rt,0x6606E551,"e83173f9ff")
    anchor(rt,0x6606E55D,"8b80bc0e0000")
    anchor(rt,0x6606E563,"8b4d0885c08901")
    anchor(rt,0x6606E56C,"8b0850ff5104")
    anchor(rt,0x6606E578,"33c0ebe76a0158ebf3")
    # Factory publication uses same context selector and helper, not a runtime equality proof.
    require(any(i["bytes"]=="b970e41066" and 0x6606E499<=int(i["va"],16)<0x6606E525 for i in factory["listing"]),"same context selector in publication path")
    from review import raw_rel32
    accessor_refs=raw_rel32(rt,["6606E544"])["6606E544"]
    stage(4,"6606E525","PASS_STATIC_ACCESSOR_RUNTIME_UNPROVEN",{"context_field":"EBC","candidate_count":len(consumers),"candidates":candidate_detail,"following_factory_window":following,"accessor_cfg":accessor,"raw_rel32_accessor_references":accessor_refs,"scope":"possible instruction starts with disp32 EBC; no interprocedural ownership proof","actual_consumer_confirmed":False})
    # 5. Conditional IDispatch QI; independent original class proof.
    run_script("decompiler/37_P0_THREAD_REGISTRY_QI/msderun_qi.py","--out",out/"qi")
    anchor(rt,0x660CACD1,QI["runtime_anchors"]["external_qi"]["bytes"])
    anchor(rt,0x660CACFD,QI["runtime_anchors"]["internal_qi"]["bytes"])
    require(rt.read_raw(0x66030710,16)==bytes.fromhex("0004020000000000c000000000000046"),"runtime IID_IDispatch")
    stage(5,"660CACDD","PARTIAL_CONDITIONAL_IDISPATCH",{"external_out":"association+10h","internal_out":"association+18h","original_class_dispatch_vtable":"57212740","actual_receiver_confirmed":False})
    # 6. MethodLinks structural tables and expanded literal/encoded memory candidate inventory.
    run_script("decompiler/16_AUTOMACAO/methodlinks_scope.py","--root",ROOT,"--out",out/"methodlinks.json")
    ml=readj(out/"methodlinks.json")
    extra={hx(v):raw_refs(exe,v) for v in (0x40EAB0,0x40F1A8,0x40F1AC,0x40F878,0x40F885)}
    slot_candidates={hx(v):mem_operand_candidates(exe,v) for v in (0x6F8,0x6FC)}
    require(rd32(exe,0x40EDDC+0x68)==0x40F1A8,"env ObjectInfo methodlink pointer")
    require(rd32(exe,0x40F1A8)==0x40F878 and rd32(exe,0x40F1AC)==0x40F885,"env table cells")
    metadata_cells={"0040EE44":"ObjectInfo+68h -> 0040F1A8","0040F1A8":"MethodLink table[0] -> 0040F878","0040F1AC":"MethodLink table[1] -> 0040F885"}
    stage(6,"MethodLinks +6F8/+6FC","PARTIAL_STATIC_TABLES",{"pointers":ml["pointers"],"objects":ml["objects"],"raw_pointer_operand_locations":extra,"confirmed_metadata_cells":metadata_cells,"slot_candidates":slot_candidates,"env_default_iid_calls":ml["raw_calls_with_env_default_iid"],"actual_env_base_confirmed":False})
    # 7. Revalidate static stream format; exact descriptor references distinct from runtime producer.
    run_script("decompiler/16_AUTOMACAO/validate_msderun_load_init.py","--root",ROOT,"--out",out/"stream.json")
    stream=readj(out/"stream.json")
    stage(7,"IStream","PARTIAL_STATIC_FORMAT_LINK",{"checks":len(stream["checks"]),"passed":sum(x["ok"] for x in stream["checks"]),"payload":stream["payload_prologue"],"descriptor_raw_exec_refs":raw_refs(exe,0x40D8FC),"resource_raw_exec_refs":raw_refs(exe,0x4283EC),"actual_producer_confirmed":False})
    # 8. All 23 pending commands, schema and raw descriptor/controlinfo candidates.
    run_script("decompiler/17_BASE_CONHECIMENTO/dsx_schema_crosswalk.py","--contracts",CON,"--schema",ROOT/"decompiler/17_BASE_CONHECIMENTO/dbbingo_mdf_dsx_schema.json","--out",out/"dsx_schema.json")
    schema=readj(out/"dsx_schema.json")
    pending=read_csv(CON/"DSX_PENDENTES_PRIORIDADE_V2.csv")
    coverage=read_csv(CON/"DSX_CALL_COVERAGE.csv")
    require(len(pending)==23 and len(coverage)==34,"DSX inventory")
    require({r["id"] for r in pending}=={r["command_dispid"] for r in coverage if r["status"]!="corroborated_static"},"DSX pending identity")
    per=[]
    for r in pending:
        refs={k:raw_refs(exe,int(r[k],16)) for k in ("descriptor","controlinfo") if r[k]}
        if r["descriptor"] and r["controlinfo"]:
            desc=int(r["descriptor"],16); ctrl=int(r["controlinfo"],16)
            require(rd32(exe,ctrl+0x18)==desc and rd32(exe,desc+4)==ctrl,"reciprocal descriptor/controlinfo "+r["id"])
        metadata_xrefs={}
        for k,sites in refs.items():
            metadata_xrefs[k]=[va for va in sites if 0x40EDDC<=int(va,16)<0x40F878]
        per.append({"id":r["id"],"command":r["command"],"recordset_id":r["recordset_id"],"priority":r["priority"],"raw_pointer_operand_locations":refs,"locations_inside_metadata_address_window":metadata_xrefs,"status":"PENDING_RECEIVER_PROOF"})
    stage(8,"23 DSX","PARTIAL_SCHEMA_AND_CANDIDATES",{"commands":per,"sql_schema_matched":schema["sql_schema_matched"],"stored_procedure_commands":schema["pending_stored_procedure_commands"],"new_confirmed":0,"pending":23})
    require([x["order"] for x in steps]==list(range(1,9)),"ordered audit")
    report={"status":"PASS_ORDERED_STATIC_AUDIT","semantic_status":"PARTIAL","blobs":{"runtime":blob(rt),"exe":blob(exe),"msderun":blob(de)},"steps":steps,"first_unclosed":6,"actual_receiver_confirmed":False,"methodlink_base_confirmed":False,"descriptor_stream_producer_confirmed":False,"new_confirmed_dsx_calls":0,"dsx_pending":23,"equivalence_certified":False}
    writej(out/"ordered_audit.json",report)
    # Compact log readback; full per-instruction evidence remains in artifact.
    summary={k:v for k,v in report.items() if k!="steps"}
    summary["steps"]=[{"order":s["order"],"target":s["target"],"status":s["status"]} for s in steps]
    summary.update({"cache_get_cfg":[cache_get["instructions"],cache_get["edges"]],"cache_find_cfg":[find["instructions"],find["edges"]],"cache_put_cfg":[put["instructions"],put["edges"]],"factory_post_join_instructions":len(post),"context_ebc_candidates":len(consumers),"context_ebc_candidate_sites":[c["va"] for c in consumers],"methodlink_candidate_counts":{k:len(v) for k,v in slot_candidates.items()},"methodlink_literal_refs":extra,"stream_checks":len(stream["checks"]),"pending_recordsets":sum(r["recordset_id"]!="FFFFFFFF" for r in pending),"pending_command_only":sum(r["recordset_id"]=="FFFFFFFF" for r in pending),"pending_descriptor_raw_refs":sum(len(v) for r in per for v in r["raw_pointer_operand_locations"].values()),"sql_schema_matched":schema["sql_schema_matched"]})
    summary["accessor_cfg"]=[accessor["instructions"],accessor["edges"]]
    summary["raw_rel32_accessor_references"]=accessor_refs
    summary["dsx_reciprocal_pairs_verified"]=sum(bool(r["descriptor"] and r["controlinfo"]) for r in pending)
    summary["context_ebc_candidate_detail"]=candidate_detail
    summary["following_factory_window"]=following
    summary["methodlink_confirmed_metadata_cells"]=metadata_cells
    summary["pending_refs_inside_metadata_address_window"]=sum(len(v) for r in per for v in r["locations_inside_metadata_address_window"].values())
    summary["pending_descriptor_refs_by_command"]=[{"id":r["id"],"refs":r["raw_pointer_operand_locations"]} for r in per if r["raw_pointer_operand_locations"]]
    writej(out/"summary.json",summary);print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
