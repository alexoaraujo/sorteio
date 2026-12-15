#!/usr/bin/env python3
"""Bounded static TLS producer and context field audit; no original execution."""
import argparse,json,pathlib,struct,sys
import capstone as cs
from capstone.x86_const import X86_OP_MEM,X86_OP_IMM
import pefile
ROOT=pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage,blob,require,import_at
def hx(x):return f"{x:08X}"
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    require(blob(rt)=="794c35890febf980e4d86402a72bb58d83139110","source identity")
    require(import_at(rt,0x66001194)==("kernel32.dll","TlsSetValue"),"IAT")
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True
    def insn(i):return {"va":hx(i.address),"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str}
    pe=pefile.PE(data=rt.data)
    sections=[(rt.base+s.VirtualAddress,s.get_data()) for s in pe.sections if s.Characteristics&0x20000000]
    needle=struct.pack("<I",0x66001194);refs=[]
    for base,data in sections:
        pos=0
        while (off:=data.find(needle,pos))>=0:
            pos=off+1
            # Exact indirect IAT calls; other operand forms kept unresolved.
            if off<2 or data[off-2:off]!=b"\xff\x15":continue
            site=base+off-2
            prior=[]
            for start in range(max(0,off-34),off-2):
                decoded=list(md.disasm(data[start:off+4],base+start))
                if not decoded or decoded[-1].address!=site or decoded[-1].size!=6:continue
                if decoded[-1].address+6!=base+off+4:continue
                prior.append(decoded)
            # Multiple possible boundaries; choose no unique predecessor.
            suffixes={}
            for seq in prior:
                for i in seq[:-1]:
                    if i.address>=site-16:suffixes[hx(i.address)+":"+bytes(i.bytes).hex()]=insn(i)
            after=list(md.disasm(data[off-2:off+50],site))
            refs.append({"site":hx(site),"bytes":data[off-2:off+4].hex(),"possible_predecessor_decodes":list(suffixes.values()),"forward_window":[insn(i) for i in after],"unique_predecessor_proven":False})
    require(refs,"nonempty exact calls")
    # Reader contract from previous original-byte audit.
    require(rt.read_raw(0x66005887,8)==bytes.fromhex("8b410483f8ff741a"),"selector index read")
    require(rt.read_raw(0x6600589E,3)==bytes.fromhex("8b402c"),"context field read")
    summary={"status":"PASS_TLS_SET_CALL_INVENTORY","source_blob":blob(rt),"iat":"66001194","exact_indirect_call_count":len(refs),"sites":[r["site"] for r in refs],"reader":"66005887","context_field_reader":"6600589E","context_field_offset":44,"actual_thread_value_proven":False,"actual_context_writer_proven":False,"actual_com_receiver_proven":False,"dsx_pending":23}
    for n,o in (("summary",summary),("tls_set_windows",refs)):
        (out/(n+".json")).write_text(json.dumps(o,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
