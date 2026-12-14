#!/usr/bin/env python3
"""Reproduce bounded normal/descriptor-seeded CFG; verify original utility bytes."""
import argparse,csv,hashlib,io,json,pathlib,re,struct,zipfile
def need(ok,msg):
    if not ok:raise ValueError(msg)
def sha(b):return hashlib.sha256(b).hexdigest()
def main(folder,binary,out):
    e=json.loads(pathlib.Path(__file__).with_name("MARCO05_REV7_SEH.json").read_text(encoding="utf-8"))
    z={}
    for r in e["archives"]:
        raw=(folder/f"github-actions-artifact-{r['id']}.zip").read_bytes();need(sha(raw)==r["sha256"],"archive hash")
        with zipfile.ZipFile(io.BytesIO(raw)) as f:
            need(len(f.namelist())==len(set(f.namelist())),"duplicate member")
            z[r["id"]]={n:f.read(n) for n in f.namelist()}
        files=z[r["id"]];m=json.loads(files["checkpoint.json"])
        need(m["commit"]==e["artifact_commit"] and m["source_sha256"]==(e["source_sha256"] if r["id"]==16797424078 else e["runtime_sha256"]),"source identity")
        need(set(files)==set(m["files"])|{"checkpoint.json"},"manifest set")
        for n,v in m["files"].items():need(sha(files[n])==v["sha256"] and len(files[n])==v["size"],"manifest file")
    d=z[16797424078];rt=z[16798995959];ct=z[16798509711];base=0x400000
    b=binary.read_bytes();need(sha(b)==e["source_sha256"],"original hash")
    u=lambda p:struct.unpack_from("<I",b,p)[0]
    pe=u(60);opt=pe+24;s=opt+struct.unpack_from("<H",b,pe+20)[0]
    need(b[s:s+8].rstrip(b"\0")==b".text" and u(s+12)==u(s+20)==0x1000,"raw mapping")
    def obj(data,base):
        return {int(m[1],16)-base:bytes.fromhex(m[2]) for l in data.decode().splitlines() if (m:=re.match(r"\s*([0-9a-fA-F]+):\s*((?:[0-9a-fA-F]{2}\s+)+)",l))}
    a={int(l.split("\t")[0],16)-base:l.split("\t")[1:] for l in d["capstone.asm"].decode().splitlines()}
    o=obj(d["objdump.asm"],base);ro=obj(rt["objdump.asm"],0x66000000);rm={k+i:v for k,raw in ro.items() for i,v in enumerate(raw)}
    ex={x["name"]:x for x in json.loads(ct["contracts.json"])["exports"] if x["name"]}
    need(ex["__vbaErrorOverflow"]["ordinal"]==217 and ex["__vbaErrorOverflow"]["rva"]==0xce3ee and ex["__vbaExceptHandler"]["rva"]==0xe3ca4,"runtime exports")
    im={int(x["iat_rva"]):x["symbol"] for x in csv.DictReader(io.StringIO(d["imports.csv"].decode()))}
    ri={int(x["iat_rva"]):x["symbol"] for x in csv.DictReader(io.StringIO(rt["imports.csv"].decode()))}
    need(im[0x1148]=="MSVBVM60.DLL!__vbaErrorOverflow" and im[0x10fc]=="MSVBVM60.DLL!__vbaExceptHandler" and ri[0x1028].lower()=="kernel32.dll!raiseexception","IAT")
    for x in e["runtime_checks"]:
        v=bytes.fromhex(x["bytes"]);need(bytes(rm[x["rva"]+i] for i in range(len(v)))==v,"runtime chain")
    def same(x):
        if x not in a:return False
        raw=bytes.fromhex(a[x][0]);return o.get(x)==raw and b[x:x+len(raw)]==raw
    def target(op):return int(op,16)-base if re.fullmatch(r"0x[0-9a-f]+",op) else None
    need(b[0x1ab6:0x1abc].hex()=="ff25fc104000","SEH thunk")
    for x in e["overflow"]["sites"]:
        p=x["rva"];need(b[p:p+7].hex()=="ff1548114000cc","overflow call/padding")
        for v in x["branch_rvas"]:need(same(v) and a[v][1]=="jo" and target(a[v][2])==p,"overflow branch")
    ranges=[(0x71f0,0x8430),(0x8430,0x8ba0),(0x8ba0,0xa5b0),(0xa5b0,0xab30),(0xab30,0xae30),(0xae30,0xb130),(0xb130,0xb5d0),(0xb5d0,0xc150),(0xd200,0xd330)]
    def walk(lo,hi,cont,entries,stop_overflow):
        q=list(entries);seen=set();stops=set()
        while q:
            x=q.pop()
            if x in seen:continue
            if x not in a or not lo<=x<hi:stops.add(x);continue
            seen.add(x);raw,m,op=a[x];fall=x+len(bytes.fromhex(raw));t=target(op)
            if stop_overflow and m=="call" and op=="dword ptr [0x401148]":continue
            if m.startswith("ret"):continue
            if m in ("int3","int","ud2","hlt",".byte"):stops.add(x);continue
            if m.startswith(("j","loop")):
                if t is not None and lo<=t<hi:q.append(t)
                if m!="jmp":q.append(fall)
                if x in cont:q.append(cont[x])
            else:q.append(fall)
        need(all(same(x) for x in seen),"instruction bytes disagree")
        return seen,stops
    totals={"prior":0,"normal":0,"handler_seeded":0,"handler_only":0,"normal_stops":0,"handler_seeded_stops":0,"handler_entries":0,"guard_calls_reached":0,"handler_seeded_objdump_equal":0}
    records=[]
    for (lo,hi),f in zip(ranges,e["functions"]):
        need(lo==f["entry_rva"],"entry")
        p=f["descriptor_rva"];site=f["descriptor_load_rva"]
        need(same(site) and u(site+3)==base+p,"descriptor operand")
        need(struct.unpack_from("<HH",b,p)==(f["flags"],f["frame_word"]),"descriptor header")
        cont={}
        for x in sorted(a):
            if not lo<=x<hi:continue
            raw,m,op=a[x];y=x+len(bytes.fromhex(raw));t=target(op)
            if m=="push" and t is not None and lo<=t<hi and y in a and a[y][1]=="jmp" and (k:=target(a[y][2])) is not None and lo<=k<hi and all(same(v) for v in (x,y,t,k)):cont[y]=t
        handlers=[];tab=f["handler_table_rva"];guard=f["guard_rva"]
        if tab is not None:
            dest=f["handler_entry_rva"];need(u(p+0x10)==base+tab and u(tab)==u(tab+4)==1 and u(tab+8)==base+dest,"handler table")
            need(same(dest) and same(guard) and target(a[guard][2])==0xb5d0,"guard")
            handlers=[dest]
        old,_=walk(lo,hi,cont,[lo],False);normal,ns=walk(lo,hi,cont,[lo],True);expanded,es=walk(lo,hi,cont,[lo,*handlers],True)
        need(len(normal)==f["normal_reached"] and len(expanded)==f["handler_seeded_reached"],"CFG counts")
        need(guard is None or guard in expanded,"guard reached")
        totals["prior"]+=len(old);totals["normal"]+=len(normal);totals["handler_seeded"]+=len(expanded);totals["handler_only"]+=len(expanded-normal)
        totals["normal_stops"]+=len(ns);totals["handler_seeded_stops"]+=len(es);totals["handler_entries"]+=len(handlers);totals["guard_calls_reached"]+=int(guard is not None);totals["handler_seeded_objdump_equal"]+=len(expanded)
        records.append({"entry_rva":lo,"normal":len(normal),"handler_seeded":len(expanded),"normal_stops":sorted(ns),"handler_seeded_stops":sorted(es)})
    need(totals==e["totals"],"aggregate regression")
    out.mkdir(parents=True,exist_ok=False)
    result={"source_sha256":sha(b),"archives_verified":3,"original_bytes_checked":True,"totals":totals,"functions":records,"exact_slot_destinations_confirmed":0,"semantic_equivalence":False}
    (out/"summary.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n",encoding="utf-8");print(json.dumps(result))
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--archives",type=pathlib.Path,required=True);p.add_argument("--binary",type=pathlib.Path,required=True);p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args();main(a.archives,a.binary,a.out)
