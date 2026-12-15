#!/usr/bin/env python3
"""Byte-level static validation of the embedded Sorteio DataEnvironment stream and MSDERUN loaders."""
import argparse,csv,hashlib,json,struct,uuid
from pathlib import Path
def u16(b,o): return struct.unpack_from("<H",b,o)[0]
def u32(b,o): return struct.unpack_from("<I",b,o)[0]
class PE:
    def __init__(self,path):
        self.path=Path(path); self.data=self.path.read_bytes()
        pe=u32(self.data,0x3c)
        if self.data[pe:pe+4]!=b"PE\0\0": raise ValueError(f"{path}: invalid PE")
        self.nsec=u16(self.data,pe+6); opt=pe+24; self.opt_magic=u16(self.data,opt)
        if self.opt_magic!=0x10b: raise ValueError(f"{path}: expected PE32")
        self.image_base=u32(self.data,opt+28); sec=opt+u16(self.data,pe+20); self.sections=[]
        for i in range(self.nsec):
            o=sec+i*40; name=self.data[o:o+8].split(b"\0",1)[0].decode("ascii","replace")
            self.sections.append({"name":name,"va":u32(self.data,o+12),"raw_size":u32(self.data,o+16),"raw":u32(self.data,o+20)})
    def offset(self,va,n=1):
        rva=va-self.image_base
        for s in self.sections:
            if s["va"]<=rva and rva+n<=s["va"]+s["raw_size"]: return s["raw"]+(rva-s["va"])
        raise ValueError(f"{self.path.name}: VA {va:08X} not backed by raw section bytes")
    def read(self,va,n): return self.data[self.offset(va,n):self.offset(va,n)+n]
    def dword(self,va): return struct.unpack("<I",self.read(va,4))[0]
    def sha(self): return hashlib.sha256(self.data).hexdigest()
def rows(path):
    with Path(path).open(encoding="utf-8-sig",newline="") as f: return list(csv.DictReader(f))
def num(s): return int(str(s).strip().lower().replace("0x",""),16)
def verify(checks,name,ok,detail):
    checks.append({"check":name,"ok":bool(ok),"detail":detail})
    if not ok: raise AssertionError(f"{name}: {detail}")
def main():
    ap=argparse.ArgumentParser(); ap.add_argument("--root",type=Path,default=Path(".")); ap.add_argument("--out",type=Path,required=True); a=ap.parse_args()
    root=a.root.resolve(); checks=[]
    ms=PE(root/"decompiler/sorteio_original/MSDERUN.DLL"); exe=PE(root/"decompiler/sorteio_original/Sorteio.exe")
    verify(checks,"MSDERUN PE32 image base",ms.image_base==0x57200000,f"{ms.image_base:08X}")
    verify(checks,"Sorteio PE32 image base",exe.image_base==0x00400000,f"{exe.image_base:08X}")
    storage_va=0x57212678; persist_va=0x572126A0
    storage=[ms.dword(storage_va+4*i) for i in range(10)]
    storage_expected=[0x57205808,0x57205812,0x5720581C,0x57205826,0x57205830,0x57204E9C,0x57204EA7,0x57204F62,0x57204F6A,0x57204C31]
    verify(checks,"IPersistStorage ten vtable slots",storage==storage_expected,[f"{x:08X}" for x in storage])
    persist=[ms.dword(persist_va+4*i) for i in range(9)]
    persist_expected=[0x572057EA,0x572057F4,0x572057FE,0x57204C36,0x57204EA1,0x57204C4C,0x57204F62,0x57204E9C,0x57204C31]
    verify(checks,"IPersistStreamInit vtable bytes",persist==persist_expected,[f"{x:08X}" for x in persist])
    layout=rows(root/"decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_MSDERUN_OBJECT_LAYOUT.csv")
    layout_map={num(x["offset"]):num(x["vtable"]) for x in layout}
    verify(checks,"object +48 IPersistStreamInit",layout_map.get(0x48)==persist_va,layout_map)
    verify(checks,"object +4C IPersistStorage",layout_map.get(0x4C)==storage_va,layout_map)
    iid=str(uuid.UUID(bytes_le=ms.read(0x57213060,16))).upper()
    verify(checks,"IPersistStorage IID",iid=="0000010A-0000-0000-C000-000000000046",iid)
    verify(checks,"QI compares IID and selects +4C",ms.read(0x57204B63,27)==bytes.fromhex("390d60302157751b6a10bf603021575933dbf3a6750d8bca83c24c"),"57204B63")
    verify(checks,"constructor installs IPersistStorage",ms.read(0x57204517,7)==bytes.fromhex("c7464c78262157"),"57204517")
    tlb=json.loads((root/"decompiler/15_SORTEIO_EXE/03_CONTRATOS/MSDERUN_TYPELIB_ORIGINAL.json").read_text(encoding="utf-8"))
    h=next(x for x in tlb["types"] if x["name"]=="_HDataEnvironment")
    verify(checks,"TypeLib _HDataEnvironment IID",h["iid"]=="C0E45033-5775-11D0-B388-00A0C9055D8E",h)
    funcs=[x for x in tlb["funcs"] if x["interface"]=="_HDataEnvironment"]
    verify(checks,"distinct hidden TypeLib IID",h["iid"]!=iid,h["iid"])
    # No native target is inferred from the unrelated TypeLib relative slots.
    verify(checks,"IPersistStorage Load entry",ms.read(0x57204EA7,3)==bytes.fromhex("558bec"),ms.read(0x57204EA7,8).hex())
    verify(checks,"IStorage::OpenStream slot call",ms.read(0x57204EBF,3)==bytes.fromhex("ff5110"),ms.read(0x57204EBF,3).hex())
    stream_name=ms.read(0x57215068,34).decode("utf-16-le").rstrip("\0")
    verify(checks,"named storage stream",stream_name=="RuntimeSaveStream",stream_name)
    verify(checks,"IPersistStreamInit::Load slot call",ms.read(0x57204ED3,3)==bytes.fromhex("ff5114"),ms.read(0x57204ED3,3).hex())
    verify(checks,"opened stream Release",ms.read(0x57204EDE,3)==bytes.fromhex("ff5108"),ms.read(0x57204EDE,3).hex())
    verify(checks,"IPersistStreamInit::Load reads IStream",ms.read(0x57204C63,3)==bytes.fromhex("ff500c"),ms.read(0x57204C63,3).hex())
    verify(checks,"loader checks stream magic",ms.read(0x57204C6E,7)==bytes.fromhex("817dd817340827"),ms.read(0x57204C6E,7).hex())
    verify(checks,"loader checks stream version",ms.read(0x57204C77,7)==bytes.fromhex("817ddc01000200"),ms.read(0x57204C77,7).hex())
    verify(checks,"IPersistStorage Save / IPersistStreamInit Save returns E_NOTIMPL",ms.read(0x57204F62,8)==bytes.fromhex("b801400080c20c00"),ms.read(0x57204F62,8).hex())
    verify(checks,"IPersistStorage Load stack cleanup",ms.read(0x57204EE5,3)==bytes.fromhex("c20800"),ms.read(0x57204EE5,3).hex())
    verify(checks,"IPersistStorage InitNew ret8",ms.read(0x57204E9C,5)==bytes.fromhex("33c0c20800"),"57204E9C")
    verify(checks,"IPersistStorage SaveCompleted ret8",ms.read(0x57204F6A,8)==bytes.fromhex("b801400080c20800"),"57204F6A")
    verify(checks,"IPersistStorage HandsOffStorage ret4",ms.read(0x57204C31,5)==bytes.fromhex("33c0c20400"),"57204C31")
    descriptor=0x0040D8FC; resource=exe.dword(descriptor+0x48)
    verify(checks,"descriptor resource pointer",resource==0x004283EC,f"{resource:08X}")
    clsid=str(uuid.UUID(bytes_le=exe.read(descriptor+0x30,16))).upper()
    verify(checks,"descriptor DataEnvironment CLSID",clsid=="3D5C6BF2-69A3-11D0-B393-00A0C9055D8E",clsid)
    header_va=resource+0xA3; magic,version,payload=struct.unpack("<III",exe.read(header_va,12))
    verify(checks,"embedded stream magic",magic==0x27083417,f"{magic:08X}")
    verify(checks,"embedded stream version",version==0x00020001,f"{version:08X}")
    verify(checks,"embedded stream declared payload size",payload==0x3BD8,f"{payload:08X}")
    dsx=rows(root/"decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_DSX_EMBEDDED_RUNTIME_MAP.csv")
    first=next(x for x in dsx if x["name"].casefold()=="conbingo"); first_va=num(first["pe_va"])
    verify(checks,"first embedded DSX command follows stream header",first_va==0x004284AB and first_va-header_va==0x1C,
           {"first_command":f"{first_va:08X}","header":f"{header_va:08X}"})
    # Read the four DWORDs consumed by the decompiled persistence parser.
    payload_start=header_va+12
    payload_end=payload_start+payload
    prologue=struct.unpack("<IIII",exe.read(payload_start,16))
    verify(checks,"payload prologue DWORDs",prologue==(0,1,34,0),list(prologue))
    verify(checks,"entire payload raw-backed",len(exe.read(payload_start,payload))==payload,payload)
    verify(checks,"embedded inventory matches parser counts",len(dsx)==prologue[1]+prologue[2],len(dsx))
    addresses=[num(r["pe_va"]) for r in dsx]
    verify(checks,"entries ordered inside declared payload",addresses==sorted(set(addresses)) and all(payload_start+16<=x<payload_end for x in addresses),[f"{x:08X}" for x in addresses])
    verify(checks,"entry identities unique",len({num(r["dispid"]) for r in dsx})==len(dsx),len(dsx))
    load_type=next(x for x in funcs if x["member"]=="Load"); init_type=next(x for x in funcs if x["member"]=="Init")
    summary={"status":"PASS_STATIC_RESOURCE_STREAM_FORMAT","source":{"msderun_sha256":ms.sha(),"sorteio_sha256":exe.sha()},
      "persiststorage":{"iid":iid,"vtable_va":f"{storage_va:08X}","load_va":f"{storage[6]:08X}","save_va":f"{storage[7]:08X}","qi_anchor":"57204B63","constructor":"57204517"},
      "hidden_interface":{"iid":h["iid"],"native_vtable_confirmed":False},
      "persiststreaminit":{"vtable_va":f"{persist_va:08X}","load_va":f"{persist[5]:08X}","load_reads_istream":True},
      "storage_stream":{"method":"IStorage::OpenStream candidate","name":stream_name,"callsite":"57204EBF","mode":"00000010"},
      "resource":{"descriptor_va":"0040D8FC","pointer_field":"0040D944","resource_va":f"{resource:08X}","header_va":f"{header_va:08X}","magic":f"{magic:08X}","version":f"{version:08X}","declared_payload_size":f"{payload:08X}","first_dsx_command":f"{first_va:08X}"},
      "payload_prologue":{"start_va":f"{payload_start:08X}","end_exclusive_va":f"{payload_end:08X}","dwords":list(prologue),"inventory_entries":len(dsx),"scope":"static bytes and inventory agreement, not successful deserialization"},
      "abi_discrepancy":{"status":"RESOLVED_WRONG_INTERFACE_ATTRIBUTION","hidden_typelib_load_argc":load_type["argc"],"hidden_typelib_init_argc":init_type["argc"],"storage_load_ret_cleanup_bytes":8,"storage_save_ret_cleanup_bytes":12,"hidden_native_implementation_unproven":True},
      "runtime_callsite_confirmed":False,"actual_sorteio_external_receiver_confirmed":False,"semantic_status":"PARTIAL","checks":checks}
    a.out.parent.mkdir(parents=True,exist_ok=True); a.out.write_text(json.dumps(summary,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:v for k,v in summary.items() if k!="checks"},indent=2))
    print(f"checks: {sum(x['ok'] for x in checks)}/{len(checks)} PASS")
if __name__=="__main__": main()
