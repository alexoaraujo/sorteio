#!/usr/bin/env python3
"""Verify bounded caller argument sources and independent TLS allocation cells."""
import argparse,json,pathlib,struct,sys
import capstone as cs
ROOT=pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage,blob,require,import_at
def hx(x):return f"{x:08X}"
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    require(blob(rt)=="794c35890febf980e4d86402a72bb58d83139110","source identity")
    require(import_at(rt,0x6600119C)==("kernel32.dll","TlsAlloc"),"allocator import")
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32)
    def exact(va,h):
        b=bytes.fromhex(h);require(rt.read_raw(va,len(b))==b,"byte lock "+hx(va))
    def listing(start,end):
        return [{"va":hx(i.address),"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str} for i in md.disasm(rt.read_raw(start,end-start),start)]
    def direct(site,target):
        b=rt.read_raw(site,5);require(b[0]==0xe8 and (site+5+struct.unpack_from("<i",b,1)[0])&0xffffffff==target,"rel32 "+hx(site))
    callers=[]
    for site,suffix,selector,value in [(0x660036BE,"538bce","ESI","EBX"),(0x66072A50,"568bcb","EBX","ESI"),(0x66072D5D,"578bce8bd8","ESI","EDI")]:
        start=site-len(bytes.fromhex(suffix));exact(start,suffix);direct(site,0x66003810)
        callers.append({"site":hx(site),"selector_local":selector,"value_local":value,"listing":listing(start,site+5),"upstream_identity_proven":False})
    # Local producer immediately preceding each call; the registers' full
    # reaching definitions are intentionally not inferred beyond this window.
    # Use exact byte slices relative to the known call site, not guessed roots.
    # Each slice begins at an instruction anchor verified against the original.
    cases=[
        (0x66001DEC,0x6610C050),
        (0x660062DB,0x6610EE7C),
        (0x660CEB35,0x6610F974),
    ]
    indices=[]
    for site,cell in cases:
        seq="ff159c11006683f8ffa3"+struct.pack("<I",cell).hex()
        exact(site,seq)
        indices.append({"allocator_call":hx(site),"writer":hx(site+9),"cell":hx(cell),"value":"TlsAlloc return EAX","listing":listing(site,site+len(bytes.fromhex(seq))),"actual_index_proven":False})
    exact(0x660034C1,"ff159c11006683f8ff894604")
    exact(0x66005887,"8b410483f8ff741a")
    exact(0x6600589E,"8b402c")
    # Verify the global teardown/reset sequences separately.
    resets=[]
    for cell,start,seq in [(0x6610C050,0x6600F3D5,"c70550c01066ffffffff"),(0x6610EE7C,0x6600E104,"830d7cee1066ff"),(0x6610F974,0x660CEDD8,"830d74f91066ff")]:
        exact(start,seq)
        resets.append({"cell":hx(cell),"site":hx(start),"reset_value":"FFFFFFFF","listing":listing(start,start+len(bytes.fromhex(seq)))})
    summary={"status":"PASS_TLS_CALLER_AND_INDEX_CONTRACTS","source_blob":blob(rt),"callers":callers,"global_allocations":indices,"global_resets":resets,"selector_allocation":{"site":"660034C1","store":"660034CA","field":"this+4"},"context_reader":{"site":"6600589E","field":"TLS value+2C"},"selector_identity_proven":False,"context_writer_proven":False,"actual_com_receiver_proven":False,"dsx_pending":23}
    (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
