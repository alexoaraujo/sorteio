#!/usr/bin/env python3
"""Recheck original bytes, caller provenance and widened stream CFG. No execution of PE."""
import argparse, hashlib, json, pathlib, struct, sys, uuid
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/31_P0_OWNERSHIP"))
import ownership_review as own
from ownership_review import PEImage, require, rows, CONTRACTS, methodlinks
import capstone as cs
from capstone.x86_const import X86_OP_MEM
E=json.loads((HERE/"evidence.json").read_text())
def va(s): return int(s,16)
def hx(n): return f"{n:08X}"
def raw_rel32(img,targets):
    out={s:[] for s in targets}
    lookup={va(s):s for s in targets}
    p=struct.unpack_from("<I",img.data,60)[0]
    count=struct.unpack_from("<H",img.data,p+6)[0]
    start=p+24+struct.unpack_from("<H",img.data,p+20)[0]
    for i in range(count):
        o=start+i*40
        rva,n,off=struct.unpack_from("<III",img.data,o+12)
        flags=struct.unpack_from("<I",img.data,o+36)[0]
        if not flags&0x20000000: continue
        for j in range(off,off+n-4):
            if img.data[j] not in (0xe8,0xe9): continue
            site=img.base+rva+j-off
            target=(site+5+struct.unpack_from("<i",img.data,j+1)[0])&0xffffffff
            if target in lookup: out[lookup[target]].append(hx(site))
    return out
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",required=True,type=pathlib.Path);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    exe=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe")
    blob=hashlib.sha1(("blob "+str(len(rt.data))+"\0").encode()+rt.data).hexdigest()
    require(blob==E["source_blob"] and len(rt.data)==E["source_size"],"runtime blob identity")
    for addr,h in E["locks"].items():
        require(rt.read_raw(va(addr),len(bytes.fromhex(h)))==bytes.fromhex(h),"raw lock "+addr)
    for site,target in E["direct_calls"].items():
        b=rt.read_raw(va(site),5)
        require(b[0]==0xe8 and (va(site)+5+struct.unpack_from("<i",b,1)[0])&0xffffffff==va(target),"rel32 "+site)
    observed=raw_rel32(rt,E["raw_rel32_candidates"])
    require(observed==E["raw_rel32_candidates"],"raw candidate drift")
    for cell,target in E["raw_pointer_cells"].items():
        require(struct.unpack("<I",rt.read_raw(va(cell),4))[0]==va(target),"pointer cell "+cell)
    flows={
        "stream_caller":own.structural_cfg(rt,0x6607cbde,[(0x6607cbde,0x6607cd99)]),
        "residual_wrapper_a":own.structural_cfg(rt,0x66006e1d,[(0x66006e1d,0x66006e62),(0x6601fb9d,0x6601fc07)]),
        "residual_wrapper_b":own.structural_cfg(rt,0x660c7fc2,[(0x660c7fc2,0x660c8015)]),
        "stream_read_helper":own.structural_cfg(rt,0x6607d117,[(0x6607d117,0x6607d270)]),
    }
    flows["initializer"]=own.structural_cfg(rt,0x660069a0,[(0x660069a0,0x66006a16)])
    flows["writer"]=own.structural_cfg(rt,0x66006a16,[(0x66006a16,0x66006a76),(0x6601fad0,0x6601faed)])
    require(rt.read_raw(0x660069aa,7)==bytes.fromhex("c7400498a00166"),"vtable installer")
    require(rt.read_raw(0x66006a65,3)==bytes.fromhex("ff5004"),"arg2 reference helper")
    require(rt.read_raw(0x66006a6a,3)==bytes.fromhex("895e1c"),"receiver field writer")
    require(rt.read_raw(0x66006a6d,2)==bytes.fromhex("8937"),"publication")
    require(struct.unpack("<I",rt.read_raw(0x6601a098+0x1c,4))[0]==0x660c7fc2,"wrapper slot")
    md=own.cfg.decoder()
    # Report field references, not proof of object identity or reaching definitions.
    fields=[]
    for label,f in flows.items():
        for addr in sorted(f["instructions"]):
            i=own.cfg.decode(rt,md,addr)
            for op in i.operands:
                if op.type==X86_OP_MEM and op.mem.base and op.mem.disp in (0x1c,0x28,0x54):
                    fields.append({"scope":label,"va":hx(addr),"instruction":i.mnemonic+" "+i.op_str,"displacement":op.mem.disp,"access":op.access,"semantic_status":"candidate"})
    links=methodlinks(exe);require(len(links)==122 and all(x["pointer_matches"] for x in links),"MethodLinks regression")
    pending=list(rows(CONTRACTS/"DSX_PENDENTES_PRIORIDADE_V2.csv"));require(len(pending)==23,"DSX queue regression")
    summary={"source_blob":blob,"locks":len(E["locks"]),"direct_calls_verified":len(E["direct_calls"]),"raw_rel32_candidates":sum(map(len,observed.values())),"stream_cfg_stops":flows["stream_caller"]["stops"],"stream_cfg_budget_exhausted":flows["stream_caller"]["budget_exhausted"],"stream_cfg_instructions":len(flows["stream_caller"]["instructions"]),"stream_cfg_edges":len(flows["stream_caller"]["edges"]),"stream_qi_iid":str(uuid.UUID(bytes_le=rt.read_raw(0x66030710,16))),"methodlinks_pointers_verified":len(links),"dsx_pending":len(pending),"new_confirmed_dsx_calls":0,"receiver_confirmed":False,"ownership_confirmed":False,"descriptor_stream_producer_confirmed":False,"designer_base_confirmed":False,"semantic_status":"PARTIAL","residual_wrapper_vtable":"6601A098","residual_receiver_writer":"66006A6A","residual_writer_arg":2,"initializer_cfg_stops":flows["initializer"]["stops"]}
    for name,val in (("summary",summary),("flows",flows),("field_candidates",fields),("raw_rel32_candidates",observed),("methodlinks_env",[x for x in links if x["form"]=="envJogoBingo"]),("dsx_pending",pending)):
        (out/(name+".json")).write_text(json.dumps(val,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
