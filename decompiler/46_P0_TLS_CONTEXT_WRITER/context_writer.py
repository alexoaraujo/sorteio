#!/usr/bin/env python3
"""Static startup constructor, initializer and TLS field provenance."""
import argparse,json,pathlib,struct,sys
import capstone as cs
from capstone.x86_const import X86_OP_MEM
ROOT=pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage,blob,require,own,import_at
def hx(v):return f"{v:08X}"
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    require(blob(rt)=="794c35890febf980e4d86402a72bb58d83139110","original")
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True
    def exact(va,h):
        b=bytes.fromhex(h);require(rt.read_raw(va,len(b))==b,"lock "+hx(va))
    def direct(site,target):
        b=rt.read_raw(site,5);require(b[0]==0xe8 and (site+5+struct.unpack_from("<i",b,1)[0])&0xffffffff==target,"edge "+hx(site))
    def fmt(i):return {"va":hx(i.address),"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str}
    def listing(start,end):return [fmt(i) for i in md.disasm(rt.read_raw(start,end-start),start)]
    # Complete direct-edge constructor, excluding callees and subsequent function.
    exact(0x660036F0,"5333db395c2408568bf17407")
    exact(0x66003772,"c706d09401668bc65e5bc20400")
    c=own.structural_cfg(rt,0x660036F0,[(0x660036F0,0x6600377F)],budget=256)
    require(not c["stops"] and not c["budget_exhausted"],"constructor closure")
    # Original startup selector and receiver chain.
    exact(0x660035CB,"be70e410668bce90");direct(0x660035D3,0x66003634)
    direct(0x66003690,0x660036F0)
    exact(0x66003695,"8bd885db0f8443b30100")
    exact(0x660036A5,"568bcb894624");direct(0x660036AB,0x660037A6)
    exact(0x660036BB,"538bce");direct(0x660036BE,0x66003810)
    exact(0x660037A6,"568bf157c7463001000000")
    exact(0x660037FA,"89462c")
    exact(0x66003810,"558bec51568bf1")
    exact(0x6600382F,"ff7508ff7604ff1594110066")
    exact(0x66005887,"8b410483f8ff741a")
    exact(0x6600589E,"8b402c")
    # Bounded initializer CFG; retain cold destinations instead of pretending
    # all paths are resolved. Check the store is on its structural success path.
    init=own.structural_cfg(rt,0x660037A6,[(0x660037A6,0x66003810)],budget=256)
    require(0x660037FA in init["instructions"],"store reachable")
    i=next(md.disasm(rt.read_raw(0x660037FA,3),0x660037FA))
    require(i.mnemonic=="mov" and i.operands[0].type==X86_OP_MEM and i.operands[0].mem.disp==44 and i.operands[0].access&cs.CS_AC_WRITE,"field write")
    # Locate the allocation call and the instruction chain on its normal path.
    li=listing(0x660037A6,0x66003810)
    alloc=[v for v in li if v["instruction"]=="call dword ptr [0x660010d0]"]
    require(len(alloc)==1,"allocator call")
    direct(0x66093AB4,0x660729C0);direct(0x66072E1C,0x66072CD6)
    def cfg_report(f):return {"instructions":len(f["instructions"]),"edges":len(f["edges"]),"stops":[[hx(v),reason] for v,reason in f["stops"]],"returns":[hx(v) for v in f["returns"]],"calls":f["calls"],"budget_exhausted":f["budget_exhausted"]}
    summary={"status":"PASS_TLS_STARTUP_CONTEXT_WRITER","source_blob":blob(rt),"constructor":cfg_report(c),"initializer":cfg_report(init),"initializer_allocator":{"site":alloc[0]["va"],"iat":"660010D0","import":list(import_at(rt,0x660010D0))},"startup_chain":{"selector":"6610E470","constructor":"660036F0","return_register":"EAX","saved_in":"EBX","initializer_call":"660036AB","initializer":"660037A6","field_writer":"660037FA","field":"[ESI+2C]","setter_call":"660036BE","setter":"66003835","reader":"6600589E","scope":"conditional local startup path; assumes successful branches and preserved nonvolatile registers, actual runtime instance unobserved"},"other_wrapper_edges":["66093AB4->660729C0","66072E1C->66072CD6"],"local_context_field_writer_confirmed":True,"actual_context_writer_observed":False,"actual_com_receiver_proven":False,"dsx_pending":23}
    for n,o in (("summary",summary),("initializer_listing",li),("constructor_listing",listing(0x660036F0,0x6600377F)),("startup_listing",listing(0x66003634,0x660036F0))):
        (out/(n+".json")).write_text(json.dumps(o,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
