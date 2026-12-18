#!/usr/bin/env python3
"""Decode SQLSRV32.DLL's fixed-width Unicode connection-keyword table."""
import hashlib,json,pathlib,struct,sys

EXPECTED_SHA256="9da99f3d542674caa1ce7e476bc30c329ac70f455b37b94dce539b7a0aca3a6d"
IMAGE_BASE=0x41230000
TABLE_VA=0x4128E740
ENTRY_COUNT=36
ENTRY_SIZE=0x2C
NAME_BYTES=0x28

def pe_layout(data):
    if data[:2]!=b"MZ": raise ValueError("MZ signature missing")
    peoff=struct.unpack_from("<I",data,0x3c)[0]
    if data[peoff:peoff+4]!=b"PE\0\0": raise ValueError("PE signature missing")
    nsec=struct.unpack_from("<H",data,peoff+6)[0]
    optsz=struct.unpack_from("<H",data,peoff+20)[0]
    opt=peoff+24
    imagebase=struct.unpack_from("<I",data,opt+28)[0]
    sectab=opt+optsz
    sections=[]
    for i in range(nsec):
        p=sectab+i*40
        name=data[p:p+8].rstrip(b"\0").decode("ascii","replace")
        virtual_size,virtual_address,raw_size,raw_ptr=struct.unpack_from("<IIII",data,p+8)
        sections.append((name,virtual_address,virtual_size,raw_ptr,raw_size))
    return imagebase,sections

def va_to_offset(va,imagebase,sections):
    rva=va-imagebase
    for name,vaddr,vsize,rptr,rsize in sections:
        span=max(vsize,rsize)
        if vaddr<=rva<vaddr+span:
            off=rptr+(rva-vaddr)
            if off+4>rptr+rsize: raise ValueError(f"{hex(va)} outside raw bytes of {name}")
            return off
    raise ValueError(f"VA {hex(va)} not in a section")

def main():
    if len(sys.argv)!=3: raise SystemExit("usage: sqlsrv32_keyword_table.py SQLSRV32.DLL OUT_DIR")
    src=pathlib.Path(sys.argv[1]);out=pathlib.Path(sys.argv[2]);out.mkdir(parents=True,exist_ok=True)
    data=src.read_bytes();digest=hashlib.sha256(data).hexdigest()
    if digest!=EXPECTED_SHA256: raise SystemExit(f"SHA-256 mismatch: {digest}")
    imagebase,sections=pe_layout(data)
    if imagebase!=IMAGE_BASE: raise SystemExit(f"ImageBase mismatch: {hex(imagebase)}")
    start=va_to_offset(TABLE_VA,imagebase,sections)
    rows=[]
    for i in range(ENTRY_COUNT):
        off=start+i*ENTRY_SIZE
        raw=data[off:off+ENTRY_SIZE]
        if len(raw)!=ENTRY_SIZE: raise SystemExit(f"short entry {i}")
        name=raw[:NAME_BYTES].decode("utf-16le","replace").split("\0",1)[0]
        ident=struct.unpack_from("<i",raw,NAME_BYTES)[0]
        rows.append({"index":i,"table_va":hex(TABLE_VA+i*ENTRY_SIZE),
                     "file_offset":hex(off),"keyword":name,"keyword_id":ident})
    expected_ids=list(range(27))+[3,12,13]
    if [r["keyword_id"] for r in rows[:30]]!=expected_ids:
        raise SystemExit("unexpected primary/alias keyword IDs")
    if any(r["keyword_id"]!=-2 for r in rows[30:35]):
        raise SystemExit("unexpected special keyword IDs")
    if rows[35]["keyword"]!="":
        raise SystemExit("expected empty sentinel in final entry")
    result={"source":str(src),"sha256":digest,"image_base":hex(imagebase),
            "table_va":hex(TABLE_VA),"entry_size":ENTRY_SIZE,"entry_count":ENTRY_COUNT,
            "entries":rows}
    (out/"sqlsrv32-keyword-table.json").write_text(json.dumps(result,indent=2)+"\n")
    with (out/"sqlsrv32-keyword-table.tsv").open("w") as f:
        f.write("index\ttable_va\tfile_offset\tkeyword\tkeyword_id\n")
        for r in rows:
            f.write("\t".join(str(r[k]) for k in ["index","table_va","file_offset","keyword","keyword_id"])+"\n")
    print(json.dumps({"sha256":digest,"entries":len(rows),"keywords":[r["keyword"] for r in rows if r["keyword"]]},indent=2))

if __name__=="__main__": main()
