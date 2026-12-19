#!/usr/bin/env python3
import hashlib,json,pathlib,sys
import pefile
EXPECTED="3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
TARGETS={601,681,689,690}
p=pathlib.Path(sys.argv[1]);out=pathlib.Path(sys.argv[2]);out.mkdir(parents=True,exist_ok=True)
raw=p.read_bytes();digest=hashlib.sha256(raw).hexdigest()
if digest!=EXPECTED: raise SystemExit(f"SHA-256 mismatch: {digest}")
pe=pefile.PE(data=raw,fast_load=False)
syms=[]
for s in getattr(getattr(pe,"DIRECTORY_ENTRY_EXPORT",None),"symbols",[]):
 if s.ordinal in TARGETS:
  syms.append({"ordinal":s.ordinal,"name":s.name.decode("ascii","replace") if s.name else None,"rva":hex(s.address),"va":hex(pe.OPTIONAL_HEADER.ImageBase+s.address)})
result={"source_sha256":digest,"image_base":hex(pe.OPTIONAL_HEADER.ImageBase),"target_exports":syms,"exports_total":len(getattr(getattr(pe,"DIRECTORY_ENTRY_EXPORT",None),"symbols",[]))}
(out/"runtime-ordinal-lookup.json").write_text(json.dumps(result,indent=2)+"\n")
print(json.dumps(result,indent=2))
if {x["ordinal"] for x in syms}!=TARGETS: raise SystemExit("one or more target ordinals absent from export table")
