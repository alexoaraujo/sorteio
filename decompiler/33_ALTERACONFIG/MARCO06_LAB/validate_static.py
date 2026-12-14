#!/usr/bin/env python3
"""Static project and original PE checks; not a VB6 compiler."""
import argparse, hashlib, json, pathlib, re, struct
def need(ok,msg):
    if not ok: raise ValueError(msg)
def main(out):
    lab=pathlib.Path(__file__).resolve().parent; component=lab.parent
    e=json.loads((component/"MARCO05_REV5_EVIDENCE.json").read_text(encoding="utf-8"))
    b=(component.parent/"utilitários"/"AlteraConfig.exe").read_bytes()
    need(hashlib.sha256(b).hexdigest()==e["source_sha256"],"original SHA256")
    u=lambda p:struct.unpack_from("<I",b,p)[0]
    w=lambda p:struct.unpack_from("<H",b,p)[0]
    p=u(60);o=p+24
    need(b[p:p+4]==b"PE\0\0" and w(p+4)==332 and w(o)==267,"PE32")
    need(w(p+22)==e["characteristics"] and w(p+22)&1,"relocations stripped")
    need(u(o+28)==e["image_base"] and (u(o+136),u(o+140))==(0,0),"relocation directory")
    s=o+w(p+20);need(b[s:s+8].rstrip(b"\0")==b".text" and u(s+12)==u(s+20)==0x1000,"text RVA/raw mapping")
    for t in e["descriptor_tables"]:
        need(u(t["reference_offset"])==e["image_base"]+t["rva"],"descriptor reference")
        need([f"{u(t['rva']+4*i):08X}" for i in range(12)]==t["words"],"descriptor words")
    needle=struct.pack("<I",0x40e038)
    need([i for i in range(len(b)-3) if b[i:i+4]==needle]==e["global_0040E038_literal_offsets"],"global references")
    v=(lab/"AlteraConfigLab.vbp").read_text(encoding="ascii")
    need('Startup="Sub Main"' in v and 'Type=Exe' in v and 'ExeName32="AlteraConfigLab.exe"' in v,"project type/startup")
    need(not re.search(r"(?im)^(Object|Reference)=",v),"unexpected external dependency")
    need(re.findall(r"(?m)^Form=(.+)$",v)==["frmConfigura.frm","frmVBGuard.frm"],"forms")
    need(re.findall(r"(?m)^Module=(.+)$",v)==["modVBGuard; modVBGuard.bas"],"module")
    names=["AlteraConfigLab.vbp","frmConfigura.frm","frmVBGuard.frm","modVBGuard.bas"]
    for n in names[1:]:
        t=(lab/n).read_text(encoding="ascii")
        need(f'Attribute VB_Name = "{pathlib.Path(n).stem}"' in t and "Option Explicit" in t,"name/explicit")
        code=t.split("Option Explicit",1)[1]
        code="\n".join(l.strip() for l in code.splitlines() if l.strip() and not l.lstrip().startswith("'"))
        need(code==("Public Sub Main()\nEnd Sub" if n.endswith(".bas") else ""),"unexpected executable code")
    result={"static_preflight":"PASS","source_sha256":e["source_sha256"],"descriptor_tables":4,"descriptor_words":48,"project_sources":{n:hashlib.sha256((lab/n).read_bytes()).hexdigest() for n in names},"compiler_verified":False,"compile_executed":False,"runtime_executed":False,"equivalence":False}
    out.parent.mkdir(parents=True,exist_ok=True);out.write_text(json.dumps(result,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print(json.dumps(result))
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args();main(a.out)
