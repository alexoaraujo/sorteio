#!/usr/bin/env python3
"""Reproduce resume/SEH and cross-executable registry-to-ADO evidence; no binary execution."""
import argparse,csv,hashlib,io,json,pathlib,re,struct,uuid,zipfile
def need(ok,msg):
    if not ok:raise ValueError(msg)
def sha(b):return hashlib.sha256(b).hexdigest()
class PE:
    def __init__(self,p,expected,base):
        b=p.read_bytes();need(sha(b)==expected,"PE hash")
        q=struct.unpack_from("<I",b,60)[0];o=q+24
        need(b[q:q+4]==b"PE\0\0" and struct.unpack_from("<H",b,o)[0]==267 and struct.unpack_from("<I",b,o+28)[0]==base,"PE format")
        s=o+struct.unpack_from("<H",b,q+20)[0];self.sections=[struct.unpack_from("<IIII",b,s+40*i+8) for i in range(struct.unpack_from("<H",b,q+6)[0])];self.b=b;self.base=base
    def read(self,r,n):
        for vs,va,size,raw in self.sections:
            if va<=r and r+n<=va+size:return self.b[raw+r-va:raw+r-va+n]
        raise ValueError(f"unmapped {r:x}")
    def u(self,r):return struct.unpack("<I",self.read(r,4))[0]
def load(folder,x,commit):
    raw=(folder/f"github-actions-artifact-{x['id']}.zip").read_bytes();need(sha(raw)==x["sha256"],"archive")
    with zipfile.ZipFile(io.BytesIO(raw)) as z:
        need(len(z.namelist())==len(set(z.namelist())),"duplicate")
        f={n:z.read(n) for n in z.namelist()}
    m=json.loads(f["checkpoint.json"]);need(m["source_sha256"]==x["source_sha256"] and m["commit"]==commit,"manifest identity")
    need(set(f)==set(m["files"])|{"checkpoint.json"},"manifest membership")
    for n,v in m["files"].items():need(len(f[n])==v["size"] and sha(f[n])==v["sha256"],"payload")
    return f
def parse(f,p):
    a={int(l.split("\t")[0],16)-p.base:l.split("\t")[1:] for l in f["capstone.asm"].decode().splitlines()}
    o={int(m[1],16)-p.base:bytes.fromhex(m[2]) for l in f["objdump.asm"].decode().splitlines() if (m:=re.match(r"\s*([0-9a-fA-F]+):\s*((?:[0-9a-fA-F]{2}\s+)+)",l))}
    def check(r):
        raw=bytes.fromhex(a[r][0]);need(o.get(r)==raw and p.read(r,len(raw))==raw,"instruction agreement")
        return raw
    imports={int(x["iat_rva"]):x["symbol"] for x in csv.DictReader(io.StringIO(f["imports.csv"].decode()))}
    return a,check,imports
def main(folder,utility,runtime,sorteio,ado,out):
    e=json.loads(pathlib.Path(__file__).with_name("MARCO05_REV10_RESUME_SQL.json").read_text(encoding="utf-8"));ar=e["archives"]
    f=[load(folder,x,e["artifact_commit"]) for x in ar]
    rt,app,so=[PE(p,x["source_sha256"],b) for p,x,b in zip([runtime,utility,sorteio],ar,[0x66000000,0x400000,0x400000])]
    ra,rc,ri=parse(f[0],rt);a,ac,ai=parse(f[1],app);sa,sc,si=parse(f[2],so)
    need(ri[0x10b8].lower()=="kernel32.dll!tlsgetvalue" and ri[0x1148].lower()=="kernel32.dll!virtualprotect","callback imports")
    count=length=0
    for r in e["regions"]:
        p=r["start"];n=0;buf=bytearray()
        while p<r["end"]:
            v=rc(p);buf.extend(v);p+=len(v);n+=1
        need(p==r["end"] and n==r["instructions"] and sha(buf)==r["sha256"],"region")
        count+=n;length+=len(buf)
    need((count,length)==(176,536),"runtime totals")
    entries=writes=handlers=0
    for d in e["descriptors"]:
        p=d["descriptor"];t=d["handler_table"]
        need(app.u(p+16)==app.base+t and (app.u(t),app.u(t+4),app.u(t+8))==(1,1,app.base+d["handler"]),"handler table")
        ac(d["handler"]);need(ac(d["on_error"])==bytes.fromhex("ff1578104000") and ac(d["on_error"]-2)==b"\x6a\x01","OnError")
        need(app.u(p+12)==app.base+d["callback1"] and app.u(p+8)==(app.base+d["callback2"] if d["callback2"] else 0),"cleanup pointers")
        ac(d["callback1"])
        if d["callback2"]:ac(d["callback2"])
        handlers+=1
        if d["resume_table"] is None:continue
        t=d["resume_table"];n=d["count"];need(app.u(p+20)==app.base+t and app.u(t)==n,"resume table")
        need(sha(app.read(t,4*(n+1)))==d["table_sha256"],"resume table hash")
        v=[app.u(t+4*i)-app.base for i in range(1,n+1)]
        for dest in v:need(d["start"]<=dest<d["end"],"resume destination range");ac(dest)
        labels=[]
        for r,(raw,m,op) in a.items():
            if d["start"]<=r<d["end"] and m=="mov" and re.fullmatch(r"dword ptr \[ebp - 4\], (?:0x[0-9a-f]+|[0-9]+)",op):
                i=int(op.split(", ")[-1],0);need(1<=i<n,"resume index");ac(r);ac(v[i-1]);ac(v[i]);labels.append(i)
        need(len(labels)==d["index_writes"] and max(labels)==d["max_index"],"index writes")
        for field,arg in [("resume_minus2",b"\x6a\xfe"),("resume_minus1",b"\x6a\xff")]:
            r=d[field];need(ac(r)==bytes.fromhex("ff1548104000") and ac(r-2)==arg,"Resume call")
        entries+=n;writes+=len(labels)
    need((handlers,entries,writes)==(7,267,119),"handler totals")
    s=e["sorteio"]
    def bstr(r,v):
        raw=v.encode("utf-16le");need(so.u(r-4)==len(raw) and so.read(r,len(raw))==raw,"BSTR name")
    bstr(s["section_rva"],s["section"])
    need(si[s["get_iat_rva"]]=="MSVBVM60.DLL!#689" and si[s["save_iat_rva"]]=="MSVBVM60.DLL!#690" and si[0x1358]=="MSVBVM60.DLL!__vbaStrMove" and si[0x10a8]=="MSVBVM60.DLL!__vbaHresultCheckObj","Sorteio imports")
    ordered=sorted(sa);pos={v:i for i,v in enumerate(ordered)}
    for x in s["calls"]:
        bstr(x["literal_rva"],x["key"])
        for method,iat in [("get",s["get_iat_rva"]),("save",s["save_iat_rva"])]:
            r=x[method];need(sc(r)==b"\xff\x15"+struct.pack("<I",so.base+iat),"setting call")
            preceding=ordered[pos[r]-9:pos[r]]
            k=[p for p in preceding if sa[p][1:]==["push",hex(so.base+x["literal_rva"])]]
            q=[p for p in preceding if sa[p][1:]==["push",hex(so.base+s["section_rva"])]]
            need(bool(k) and bool(q) and k[-1]<q[-1],"section/key");sc(k[-1]);sc(q[-1])
    need(str(uuid.UUID(bytes_le=so.read(s["ado_iid_rva"],16)))==s["ado_iid"],"ADO IID")
    for x in s["instruction_checks"]:need(sc(x["rva"])==bytes.fromhex(x["bytes"]),"connection evidence")
    with ado.open(encoding="utf-8-sig",newline="") as f:rows=list(csv.DictReader(f))
    for x in s["boundary"]:
        match=[r for r in rows if r["receiver_iid"].lower()==s["ado_iid"] and int(r["slot"],16)==x["slot"] and r["member"]==x["member"] and r["invkind"]==str(x["invkind"])]
        need(len(match)==1,"ADO 2.5 contract")
    out.mkdir(parents=True,exist_ok=False)
    result={"runtime_instructions":count,"runtime_bytes":length,"handlers":handlers,"resume_entries":entries,"index_writes":writes,"shared_keys":len(s["calls"]),"sorteio_setting_sites":2*len(s["calls"]),"ado_boundary_calls":len(s["boundary"]),"original_bytes_verified":True,"confirmed_utility_global_consumers":0,"live_sql_verified":False,"semantic_equivalence":False}
    (out/"summary.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n",encoding="utf-8");print(json.dumps(result))
if __name__=="__main__":
    p=argparse.ArgumentParser()
    for name in ("archives","utility","runtime","sorteio","ado","out"):p.add_argument("--"+name,type=pathlib.Path,required=True)
    a=p.parse_args();main(a.archives,a.utility,a.runtime,a.sorteio,a.ado,a.out)
