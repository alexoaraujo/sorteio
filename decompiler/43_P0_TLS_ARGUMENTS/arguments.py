#!/usr/bin/env python3
"""Bounded static argument contracts for exact TLS call encodings."""
import argparse,json,pathlib,struct,sys
import capstone as cs
import pefile
ROOT=pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage,blob,require,import_at,own
# Each suffix is from the pinned original; the call itself is separately checked.
# Expressions denote local sources, not fully resolved runtime values.
CASES=[
(0x66003835,"ff7508ff7604","[ESI+4]","[EBP+8]"),
(0x66001E1D,"a150c010665650","[6610C050]","ESI"),
(0x66006343,"56ff357cee1066","[6610EE7C]","ESI"),
(0x6600EE3F,"53ff7604","[ESI+4]","EBX"),
(0x6601E9A1,"50ff7604","[ESI+4]","EAX"),
(0x660201E0,"5750","EAX","EDI"),
(0x660229AD,"8b0d50c010665651","[6610C050]","ESI"),
(0x66072D66,"53ff7604","[ESI+4]","EBX"),
(0x660CE87B,"56ff3574f91066","[6610F974]","ESI"),
(0x660EB35E,"56a150c0106650","[6610C050]","ESI"),
(0x660EE057,"a150c010666a0050","[6610C050]","0"),
]
def hx(x):return f"{x:08X}"
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    require(blob(rt)=="794c35890febf980e4d86402a72bb58d83139110","original source")
    require(import_at(rt,0x66001194)==("kernel32.dll","TlsSetValue"),"IAT")
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True
    def exact(va,h):
        b=bytes.fromhex(h);require(rt.read_raw(va,len(b))==b,"byte lock "+hx(va))
    def listing(start,n):
        return [{"va":hx(i.address),"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str} for i in md.disasm(rt.read_raw(start,n),start)]
    def direct(site,target):
        b=rt.read_raw(site,5);require(b[0]==0xe8 and (site+5+struct.unpack_from("<i",b,1)[0])&0xffffffff==target,"rel32 "+hx(site))
    rows=[]
    for site,h,index,value in CASES:
        b=bytes.fromhex(h);start=site-len(b);exact(start,h);exact(site,"ff1594110066")
        decoded=listing(start,len(b)+6)
        require(decoded[-1]["va"]==hx(site) and decoded[-1]["bytes"]=="ff1594110066","suffix decode")
        pushes=[i for i in decoded[:-1] if i["instruction"].startswith("push ")]
        require(len(pushes)==2,"two arguments")
        rows.append({"site":hx(site),"suffix_start":hx(start),"index_local_source":index,"value_local_source":value,"pushes_in_order":pushes,"listing":decoded,"scope":"conditional local instruction sequence; upstream boundary and actual values not proven"})
    # Full closed routine at first target, with prologue transferring this to ESI.
    exact(0x66003810,"558bec51568bf1")
    exact(0x6600382C,"ff5004")
    exact(0x6600383B,"ff4608ff4610")
    f=own.structural_cfg(rt,0x66003810,[(0x66003810,0x6600384E)],budget=128)
    require(not f["stops"] and not f["budget_exhausted"] and 0x66003835 in f["instructions"],"setter CFG closure")
    # Rel32 caller inventory; raw starts are not necessarily proven function roots.
    pe=pefile.PE(data=rt.data);callers=[]
    for sec in pe.sections:
        if not sec.Characteristics&0x20000000:continue
        data=sec.get_data();base=rt.base+sec.VirtualAddress
        for k in range(len(data)-4):
            if data[k]==0xe8 and (base+k+5+struct.unpack_from("<i",data,k+1)[0])&0xffffffff==0x66003810:
                callers.append(hx(base+k))
    require(callers==["660036BE","66072A50","66072D5D"],"setter raw caller inventory")
    # In the bounded local restore sequence EBX receives GetValue result, then
    # the setter is called and EBX is pushed for a second TlsSetValue.
    exact(0x66072D4F,"ff7604ff15b8100066578bce8bd8")
    direct(0x66072D5D,0x66003810)
    exact(0x66072D62,"53ff7604ff1594110066")
    restore=listing(0x66072D4F,0x66072D6C-0x66072D4F)
    exact(0x6600589E,"8b402c")
    summary={"status":"PASS_TLS_LOCAL_ARGUMENT_CONTRACTS","source_blob":blob(rt),"local_contracts":len(rows),"first_target":{"entry":"66003810","site":"66003835","index":"this+4","value":"stack argument 1","cfg":{"instructions":len(f["instructions"]),"edges":len(f["edges"]),"stops":f["stops"]},"raw_callers":callers},"restore_candidate":{"get":"66072D52","setter":"66072D5D","set":"66072D66","saved_value":"EBX","same_local_index":"[ESI+4]","scope":"bounded static sequence; assumes intervening call preserves EBX and ESI as observed/ABI; actual selector and execution unproven","listing":restore},"contracts":[{k:v for k,v in r.items() if k!="listing"} for r in rows],"context_plus_2c_writer_confirmed":False,"actual_receiver_confirmed":False,"dsx_pending":23}
    (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    (out/"arguments.json").write_text(json.dumps(rows,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
