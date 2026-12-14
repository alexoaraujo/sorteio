#!/usr/bin/env python3
"""Verify residual SEH regions and literal global operand inventory; never run originals."""
import argparse,csv,hashlib,io,json,pathlib,re,struct,zipfile
def sha(x):return hashlib.sha256(x).hexdigest()
def need(ok,msg):
    if not ok:raise ValueError(msg)
def read_pe(path,expected,base):
    b=path.read_bytes();need(sha(b)==expected,"binary SHA256")
    p=struct.unpack_from("<I",b,60)[0];o=p+24
    need(b[p:p+4]==b"PE\0\0" and struct.unpack_from("<H",b,o)[0]==0x10b,"PE32")
    need(struct.unpack_from("<I",b,o+28)[0]==base,"base")
    s=o+struct.unpack_from("<H",b,p+20)[0]
    sections=[struct.unpack_from("<IIII",b,s+40*i+8) for i in range(struct.unpack_from("<H",b,p+6)[0])]
    def read(r,n):
        for _,va,size,raw in sections:
            if va<=r and r+n<=va+size:return b[raw+r-va:raw+r-va+n]
        raise ValueError("RVA not mapped")
    return read
def main(folder,binary,runtime,out):
    e=json.loads(pathlib.Path(__file__).with_name("MARCO05_REV9_RESIDUAL.json").read_text(encoding="utf-8"))
    files={}
    for r in e["archives"]:
        raw=(folder/f"github-actions-artifact-{r['id']}.zip").read_bytes();need(sha(raw)==r["sha256"],"archive hash")
        with zipfile.ZipFile(io.BytesIO(raw)) as z:files[r["id"]]={n:z.read(n) for n in z.namelist()}
    rt=read_pe(runtime,e["runtime_sha256"],0x66000000);app=read_pe(binary,e["source_sha256"],0x400000)
    d=files[16798995959]
    a={int(l.split("\t")[0],16)-0x66000000:l.split("\t")[1:] for l in d["capstone.asm"].decode().splitlines()}
    o={int(m[1],16)-0x66000000:bytes.fromhex(m[2]) for l in d["objdump.asm"].decode().splitlines() if (m:=re.match(r"\s*([0-9a-fA-F]+):\s*((?:[0-9a-fA-F]{2}\s+)+)",l))}
    n=length=0
    for r in e["regions"]:
        lo,hi=r["start_rva"],r["end_rva"];cur=lo;count=0;buf=bytearray()
        while cur<hi:
            raw=bytes.fromhex(a[cur][0]);need(o.get(cur)==raw and rt(cur,len(raw))==raw,"instruction mismatch")
            buf.extend(raw);cur+=len(raw);count+=1
        need(cur==hi and count==r["instructions"] and sha(buf)==r["sha256"],"region")
        n+=count;length+=len(buf)
    need((n,length)==(144,344),"aggregate")
    g=e["global_scan"];found={}
    d=files[16797424078]
    for l in d["capstone.asm"].decode().splitlines():
        va,raw,_,op=l.split("\t");r=int(va,16)-0x400000
        if not g["code_start"]<=r<g["code_end"]:continue
        for x in re.findall(r"0x[0-9a-f]+",op):
            v=int(x,16)
            if g["global_start_va"]<=v<g["global_end_va"]:
                need(app(r,len(bytes.fromhex(raw)))==bytes.fromhex(raw),"global instruction mismatch")
                found.setdefault(hex(v),[]).append(r)
    need(found==g["operand_occurrences"],"operand inventory")
    imports=list(csv.DictReader(io.StringIO(d["imports.csv"].decode())))
    need(len(imports)==116 and {x["symbol"].split("!")[0].upper() for x in imports}=={"MSVBVM60.DLL"},"import inventory")
    out.mkdir(parents=True,exist_ok=False)
    result={"runtime_regions":len(e["regions"]),"runtime_instructions":n,"runtime_bytes":length,"original_bytes_verified":True,"global_operand_occurrences":sum(map(len,found.values())),"confirmed_global_consumers":0,"static_steps_resolved":7,"semantic_equivalence":False}
    (out/"summary.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n",encoding="utf-8");print(json.dumps(result))
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--archives",type=pathlib.Path,required=True);p.add_argument("--binary",type=pathlib.Path,required=True);p.add_argument("--runtime",type=pathlib.Path,required=True);p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args();main(a.archives,a.binary,a.runtime,a.out)
