#!/usr/bin/env python3
"""Reproduz evidência de desmontagem estática; não carrega DLL."""
import argparse, hashlib, json, pathlib, struct, subprocess
p=argparse.ArgumentParser()
p.add_argument("dll", type=pathlib.Path)
p.add_argument("--output", required=True, type=pathlib.Path)
a=p.parse_args()
e=json.loads(pathlib.Path(__file__).with_name("EVIDENCIAS_RUNTIME.json").read_text(encoding="utf-8"))
b=a.dll.read_bytes()
assert hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()==e["runtime_blob"]
pe=struct.unpack_from("<I", b, 0x3c)[0]
assert b[pe:pe+4]==b"PE\0\0"
base=struct.unpack_from("<I", b, pe+24+28)[0]
assert base==int(e["image_base"],16)
nsec=struct.unpack_from("<H",b,pe+6)[0]
sec=pe+24+struct.unpack_from("<H",b,pe+20)[0]
sections=[struct.unpack_from("<IIII",b,sec+i*40+8) for i in range(nsec)]
def offset(va):
    r=va-base
    for vs, sv, rs, raw in sections:
        if sv<=r<sv+rs: return raw+r-sv
    raise ValueError(hex(va))
out=a.output.resolve()
if out==a.dll.resolve().parent or a.dll.resolve().is_relative_to(out):
    raise ValueError("use diretorio de saida separado dos originais")
out.mkdir(parents=True,exist_ok=True)
for w in e["windows"]:
    va=int(w["va"],16); raw=offset(va); expected=bytes.fromhex(w["hex"])
    assert raw==w["file_offset"] and b[raw:raw+len(expected)]==expected
    f=out/(w["va"]+".bin"); f.write_bytes(expected)
    with (out/(w["va"]+".asm")).open("w",encoding="utf-8") as dest:
        subprocess.run(["objdump","-D","-b","binary","-m","i386","-M","intel",f"--adjust-vma={va}",str(f)],stdout=dest,check=True)
for x in e["rel32"]:
    v=int(x["site"],16); r=offset(v)
    assert b[r]==0xe8 and v+5+struct.unpack_from("<i",b,r+1)[0]==int(x["target"],16)
for x in e["vtable"]:
    assert struct.unpack_from("<I",b,offset(0x6602ae88+int(x["offset"],16)))[0]==int(x["target"],16)
print("PASS: blob, janelas, rel32, vtable; sem execução VB6")
