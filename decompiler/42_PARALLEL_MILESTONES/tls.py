#!/usr/bin/env python3
"""Original PE TLS reference inventory, not runtime ownership proof."""
import argparse,json,pathlib,struct,sys
import capstone as cs
from capstone.x86_const import X86_OP_MEM,X86_OP_IMM
import pefile
ROOT=pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage,blob,own,import_at,require
def hx(v):return f"{v:08X}"
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    img=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    require(blob(img)=="794c35890febf980e4d86402a72bb58d83139110","source identity")
    pe=pefile.PE(data=img.data)
    imports={i.name.decode():i.address for d in pe.DIRECTORY_ENTRY_IMPORT for i in d.imports if i.name and i.name.startswith(b"Tls")}
    require(imports["TlsGetValue"]==0x660010B8,"IAT control")
    targets={0x6610E470:"context_selector",0x6610E474:"tls_index_field",**{va:name for name,va in imports.items()}}
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True
    refs={label:[] for label in targets.values()}
    for sec in pe.sections:
        if not sec.Characteristics&0x20000000:continue
        data=sec.get_data();base=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
        for value,label in targets.items():
            pos=0;needle=struct.pack("<I",value)
            while (off:=data.find(needle,pos))>=0:
                pos=off+1;dec={}
                for start in range(max(0,off-11),off):
                    i=next(md.disasm(data[start:start+15],base+start,count=1),None)
                    if i is None:continue
                    for o in i.operands:
                        absolute=o.type==X86_OP_MEM and not o.mem.base and not o.mem.index and o.mem.disp&0xffffffff==value and i.disp_size==4 and start+i.disp_offset==off
                        immediate=o.type==X86_OP_IMM and o.imm&0xffffffff==value and i.imm_size==4 and start+i.imm_offset==off
                        if absolute or immediate:
                            dec[hx(i.address)]={"va":hx(i.address),"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str,"kind":"absolute_mem" if absolute else "immediate","read":bool(o.access&cs.CS_AC_READ),"write":bool(o.access&cs.CS_AC_WRITE)}
                refs[label].append({"operand_location":hx(base+off),"candidate_decodes":list(dec.values())})
    # Decode forward from each exact indirect CALL encoding to the allocator.
    # This is local instruction evidence, not a proven function root or path.
    allocation_windows=[]
    for r in refs["TlsAlloc"]:
        for c in r["candidate_decodes"]:
            if c["bytes"]!="ff15"+struct.pack("<I",imports["TlsAlloc"]).hex():continue
            site=int(c["va"],16)
            listing=[{"va":hx(i.address),"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str}
                     for i in md.disasm(img.read_raw(site,96),site)]
            allocation_windows.append({"site":hx(site),"listing":listing})
    # Recheck an exact known helper; do not infer writer from a literal occurrence.
    require(img.read_raw(0x66005887,8)==bytes.fromhex("8b410483f8ff741a"),"helper index read")
    require(img.read_raw(0x66005890,6)==bytes.fromhex("ff15b8100066"),"helper TLS call")
    require(img.read_raw(0x6600589E,3)==bytes.fromhex("8b402c"),"thread context +2C")
    f=own.structural_cfg(img,0x66005887,[(0x66005887,0x660058B8)],budget=128)
    require(not f["stops"] and not f["budget_exhausted"],"helper closure")
    require(any(c["va"]=="66005890" for r in refs["TlsGetValue"] for c in r["candidate_decodes"]),"scan positive control")
    summary={"status":"PASS_TLS_REFERENCE_INVENTORY","source_blob":blob(img),"imports":{k:hx(v) for k,v in imports.items()},"raw_operand_counts":{k:len(v) for k,v in refs.items()},"direct_index_write_candidates":[c for r in refs["tls_index_field"] for c in r["candidate_decodes"] if c["kind"]=="absolute_mem" and c["write"]],"selector_candidate_sites_count":sum(c["kind"]=="immediate" for r in refs["context_selector"] for c in r["candidate_decodes"]),"allocation_windows":allocation_windows,"helper":{"entry":"66005887","iat":"TlsGetValue","index":"selector+4","thread_context":"TLS value+2C","cfg":[len(f["instructions"]),len(f["edges"])]},"runtime_tls_index_writer_confirmed":False,"actual_com_receiver_confirmed":False,"dsx_pending":23,"scope":"raw operand matches and possible instruction boundaries; register-computed references not excluded"}
    (out/"tls_references.json").write_text(json.dumps({"summary":summary,"refs":refs},indent=2)+"\n")
    (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
