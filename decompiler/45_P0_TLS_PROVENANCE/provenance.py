#!/usr/bin/env python3
"""Pinned TLS caller-path register evidence; no original execution."""
import argparse,json,pathlib,struct,sys
import capstone as cs
from capstone.x86_const import X86_OP_MEM
ROOT=pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage,blob,require
def hx(v):return f"{v:08X}"
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    require(blob(rt)=="794c35890febf980e4d86402a72bb58d83139110","original")
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True
    def exact(va,h):
        raw=bytes.fromhex(h);require(rt.read_raw(va,len(raw))==raw,"lock "+hx(va))
    def direct(site,target):
        b=rt.read_raw(site,5);require(b[0]==0xe8 and (site+5+struct.unpack_from("<i",b,1)[0])&0xffffffff==target,"edge "+hx(site))
    def decode(start,end):
        return list(md.disasm(rt.read_raw(start,end-start),start))
    def fmt(i):return {"va":hx(i.address),"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str}
    # Startup caller passes the global selector, and the local allocation
    # result reaches EBX on the bounded successful path.
    exact(0x660035CB,"be70e410668bce90")
    direct(0x660035D3,0x66003634)
    exact(0x66003634,"558bec518b450c5356578b7d088bf1")
    direct(0x66003690,0x660036F0)
    exact(0x66003695,"8bd885db0f8443b30100")
    exact(0x660036BB,"538bce");direct(0x660036BE,0x66003810)
    # Alternate wrapper uses incoming ECX in EBX and the same constructor
    # return in ESI on the branch to the setter.
    exact(0x660729C0,"558bec518065ff005356578bd9")
    direct(0x66093AB4,0x660729C0)
    direct(0x66072A01,0x660036F0)
    exact(0x66072A06,"8bf085f67533")
    exact(0x66072A4D,"568bcb");direct(0x66072A50,0x66003810)
    # Third wrapper uses ECX as ESI and constructor result as EDI.
    exact(0x66072CD6,"558bec518b45085356578b3dc8e6106683200068040100006a088bf1")
    direct(0x66072E1C,0x66072CD6)
    direct(0x66072D0A,0x660036F0)
    exact(0x66072D0F,"8bf885ff7510")
    exact(0x66072D58,"578bce8bd8");direct(0x66072D5D,0x66003810)
    exact(0x6600589E,"8b402c")
    # Inventory local +2C memory writes in the verified function prefixes.
    # No claim of exhaustive interprocedural search or identical receivers.
    windows=[(0x66003634,0x660036F0),(0x660036F0,0x66003770),(0x660729C0,0x66072A6D),(0x66072CD6,0x66072D88),(0x66003810,0x6600384E)]
    listing=[];writes=[]
    for start,end in windows:
        ins=decode(start,end)
        listing.append({"start":hx(start),"end":hx(end),"instructions":[fmt(i) for i in ins]})
        for i in ins:
            if any(o.type==X86_OP_MEM and o.mem.disp==0x2c and o.access&cs.CS_AC_WRITE for o in i.operands):writes.append(fmt(i))
    summary={"status":"PASS_TLS_UPSTREAM_LOCAL_PROVENANCE","source_blob":blob(rt),"startup":{"selector_literal":"6610E470","selector_call":"660035D3","wrapper":"66003634","constructor_call":"66003690","constructor":"660036F0","value_register":"EBX","setter_call":"660036BE","scope":"bounded success path, preserved registers assumed across intervening calls"},"other_wrappers":[{"wrapper":"660729C0","incoming_call":"66093AB4","selector_register":"EBX","constructor_call":"66072A01","value_register":"ESI","setter_call":"66072A50"},{"wrapper":"66072CD6","incoming_call":"66072E1C","selector_register":"ESI","constructor_call":"66072D0A","value_register":"EDI","setter_call":"66072D5D"}],"shared_constructor":"660036F0","bounded_windows":len(windows),"local_2c_write_candidates":writes,"actual_context_writer_proven":False,"actual_com_receiver_proven":False,"dsx_pending":23}
    (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    (out/"listings.json").write_text(json.dumps(listing,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
