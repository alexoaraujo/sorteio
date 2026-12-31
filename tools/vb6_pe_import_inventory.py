#!/usr/bin/env python3
"""Parse PE import descriptors and IAT slots from raw bytes; never loads the image."""
from __future__ import annotations
import argparse, hashlib, json, struct
from pathlib import Path

class PEFormatError(ValueError):
    pass

def parse_imports(data: bytes) -> dict:
    if len(data) < 0x40 or data[:2] != b"MZ":
        raise PEFormatError("missing DOS MZ header")
    pe = struct.unpack_from("<I", data, 0x3C)[0]
    if pe + 24 > len(data) or data[pe:pe+4] != b"PE\0\0":
        raise PEFormatError("invalid PE signature or truncated COFF header")
    machine, nsec, _, _, _, opt_size, _ = struct.unpack_from("<HHIIIHH", data, pe+4)
    opt = pe + 24
    if opt + opt_size > len(data):
        raise PEFormatError("truncated optional header")
    magic = struct.unpack_from("<H", data, opt)[0]
    if magic == 0x10B:
        is64, image_base, dd_off, thunk_size, ordinal_mask = False, struct.unpack_from("<I", data, opt+28)[0], opt+96, 4, 0x80000000
    elif magic == 0x20B:
        is64, image_base, dd_off, thunk_size, ordinal_mask = True, struct.unpack_from("<Q", data, opt+24)[0], opt+112, 8, 0x8000000000000000
    else:
        raise PEFormatError(f"unsupported optional-header magic 0x{magic:04X}")
    if dd_off + 16 > opt + opt_size:
        raise PEFormatError("optional header lacks import data directory")
    import_rva, import_size = struct.unpack_from("<II", data, dd_off+8)
    sec_off = opt + opt_size
    if sec_off + nsec*40 > len(data):
        raise PEFormatError("truncated section table")
    sections=[]
    for i in range(nsec):
        o=sec_off+i*40
        name=data[o:o+8].split(b"\0",1)[0].decode("ascii","replace")
        vs, va, raw_size, raw = struct.unpack_from("<IIII",data,o+8)
        sections.append({"name":name,"va":va,"virtual_size":vs,"raw":raw,"raw_size":raw_size})
    def offset(rva):
        if rva < 0:
            raise PEFormatError("negative RVA")
        for s in sections:
            span=max(s["virtual_size"],s["raw_size"])
            if s["va"] <= rva < s["va"]+span:
                off=s["raw"]+(rva-s["va"])
                if off >= len(data): raise PEFormatError("RVA maps beyond file")
                return off
        if rva < len(data) and not sections: return rva
        raise PEFormatError(f"RVA 0x{rva:X} is not backed by file data")
    def cstring(off):
        end=data.find(b"\0",off)
        if end<0: raise PEFormatError("unterminated import string")
        return data[off:end].decode("ascii","replace")
    imports=[]
    if import_rva:
        desc=offset(import_rva)
        max_desc=min(4096, (len(data)-desc)//20)
        for i in range(max_desc):
            o=desc+i*20
            oft, timestamp, chain, name_rva, first_thunk=struct.unpack_from("<IIIII",data,o)
            if not (oft or timestamp or chain or name_rva or first_thunk): break
            dll=cstring(offset(name_rva))
            source=oft or first_thunk
            thunk_off=offset(source)
            items=[]
            for j in range(100000):
                pos=thunk_off+j*thunk_size
                if pos+thunk_size>len(data): raise PEFormatError("truncated thunk table")
                value=struct.unpack_from("<Q" if is64 else "<I",data,pos)[0]
                if not value: break
                if value & ordinal_mask:
                    symbol={"ordinal":value & 0xFFFF,"name":None,"hint":None}
                else:
                    hint_name=offset(value)
                    hint=struct.unpack_from("<H",data,hint_name)[0]
                    symbol={"ordinal":None,"name":cstring(hint_name+2),"hint":hint}
                items.append({"iat_va":image_base+first_thunk+j*thunk_size,
                              "iat_rva":first_thunk+j*thunk_size,**symbol})
            imports.append({"dll":dll,"descriptor_rva":import_rva+i*20,"items":items})
        else:
            raise PEFormatError("import descriptor table has no terminator")
    flat=[{"dll":lib["dll"],**item} for lib in imports for item in lib["items"]]
    return {"format":"pe-import-inventory","machine":machine,"pe_bits":64 if is64 else 32,
            "image_base":image_base,"section_count":nsec,"import_directory_rva":import_rva,
            "import_directory_size":import_size,"imports":imports,"iat":flat}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("binary",type=Path);ap.add_argument("--out",type=Path)
    ap.add_argument("--lookup",action="append",default=[],help="IAT VA, e.g. 0x4011D4 (repeatable)")
    a=ap.parse_args(); data=a.binary.read_bytes(); result=parse_imports(data)
    result["input"]={"path":str(a.binary),"size":len(data),"sha256":hashlib.sha256(data).hexdigest()}
    if a.lookup:
        wanted={int(x,0) for x in a.lookup}
        result["lookup"]=[x for x in result["iat"] if x["iat_va"] in wanted]
        result["lookup_missing"]=[f"0x{x:08X}" for x in sorted(wanted-{x["iat_va"] for x in result["lookup"]})]
    payload=json.dumps(result,ensure_ascii=False,indent=2)+"\n"
    if a.out: a.out.write_text(payload,encoding="utf-8")
    else: print(payload,end="")
if __name__=="__main__": main()
