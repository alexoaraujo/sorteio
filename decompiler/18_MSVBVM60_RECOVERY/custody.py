#!/usr/bin/env python3
"""Verify historical ZIPs without extraction; record source and exact archive identity."""
import argparse,csv,hashlib,json,pathlib,subprocess,zipfile,os
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
import sys
sys.path.insert(0, str(ROOT / "decompiler/16_AUTOMACAO"))
from original_custody import verify_relocation, historical_target
PIN=json.loads((HERE/"historical-artifacts.json").read_text())
LOCK=json.loads((ROOT/"decompiler/16_AUTOMACAO/toolchain.lock.json").read_text())
TARGET="decompiler/sorteio_original/MSVBVM60.DLL"
SHA="3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"

def require(ok,msg):
    if not ok: raise ValueError(msg)
def digest(p):
    with p.open("rb") as f: return hashlib.file_digest(f,"sha256").hexdigest()
def pack(p,data):
    p.write_text(json.dumps(data,indent=2,sort_keys=True)+"\n",encoding="utf-8")
def source_guard():
    verify_relocation(ROOT, PIN["commit"])
    require(digest(ROOT/TARGET)==SHA,"DLL source digest")
def verify_zip(path,record,target,phase):
    require(path.stat().st_size==record["size"] and digest(path)==record["sha256"],"archive size or digest")
    with zipfile.ZipFile(path) as z:
        names=[i.filename for i in z.infolist() if not i.is_dir()]
        require(len(names)==len(set(names)),"duplicate ZIP member")
        require(z.testzip() is None,"CRC failure")
        m=json.loads(z.read("checkpoint.json"))
        require(m["schema"]==1 and m["status"]=="complete" and m["commit"]==PIN["commit"],"historical identity")
        require(m["target"]==historical_target(target) and m["phase"]==phase,"target/phase mismatch")
        require(m["source_sha256"]==digest(ROOT/target),"source mismatch")
        require(set(names)==set(m["files"])|{"checkpoint.json"},"file set mismatch")
        for n,v in m["files"].items():
            require(z.getinfo(n).file_size==v["size"],"file size "+n)
            with z.open(n) as f: require(hashlib.file_digest(f,"sha256").hexdigest()==v["sha256"],"file digest "+n)
        return {"source_sha256":m["source_sha256"],"files":len(m["files"])}
def historical(out,only=False):
    source_guard()
    out.mkdir(parents=True,exist_ok=True)
    expected={"recovery-"+pathlib.Path(t).name+"-"+p:(t,p) for t in LOCK["targets"] for p in ("contracts","disassembly","decompilation")}
    require(len(expected)==42,"unexpected target inventory")
    require(set(expected)-{x["name"] for x in PIN["artifacts"]}=={"recovery-MSVBVM60.DLL-decompilation"},"unexpected missing artifacts")
    selected=[r for r in PIN["artifacts"] if not only or r["name"] in ("recovery-MSVBVM60.DLL-contracts","recovery-MSVBVM60.DLL-disassembly")]
    records=[]
    for r in selected:
        p=out/(str(r["id"])+".zip")
        try:
            with p.open("wb") as f:
                subprocess.run(["gh","api","repos/"+os.environ["GITHUB_REPOSITORY"]+"/actions/artifacts/"+str(r["id"])+"/zip"],stdout=f,check=True)
            details=verify_zip(p,r,*expected[r["name"]])
            records.append({**r,**details,"status":"PASS"})
        except (OSError,ValueError,KeyError,zipfile.BadZipFile,subprocess.CalledProcessError) as e:
            records.append({**r,"status":"HOLD","reason":str(e)})
        finally:
            p.unlink(missing_ok=True)
    pack(out/"historical-report.json",{"original_run":PIN["run"],"original_commit":PIN["commit"],"records":records,"verified":sum(x["status"]=="PASS" for x in records),"expected":len(selected)})
    require(all(x["status"]=="PASS" for x in records),"historical custody HOLD")
def seal(folder):
    pack(folder/"manifest.json",{"commit":os.environ["GITHUB_SHA"],"source_sha256":SHA,"files":{p.relative_to(folder).as_posix():{"size":p.stat().st_size,"sha256":digest(p)} for p in sorted(folder.rglob("*")) if p.is_file() and p.name!="manifest.json"}})
def verify(folder):
    m=json.loads((folder/"manifest.json").read_text())
    require(m["commit"]==os.environ["GITHUB_SHA"] and m["source_sha256"]==SHA,"recovery identity")
    actual={p.relative_to(folder).as_posix():{"size":p.stat().st_size,"sha256":digest(p)} for p in sorted(folder.rglob("*")) if p.is_file() and p.name!="manifest.json"}
    require(actual==m["files"],"recovery manifest mismatch")
def table(p):
    with p.open(newline="",encoding="utf-8") as f: return list(csv.DictReader(f,delimiter="\t"))
def consolidate(folder,out):
    source_guard()
    history=folder/"msvbvm60-historical"/"historical-report.json"
    h=json.loads(history.read_text())
    require(h["verified"]==41 and h["original_commit"]==PIN["commit"],"historical custody incomplete")
    require({(r["id"],r["sha256"]) for r in h["records"] if r["status"]=="PASS"}=={(r["id"],r["sha256"]) for r in PIN["artifacts"]},"historical identity mismatch")
    project=folder/"msvbvm60-project"
    verify(project)
    analysis=(project/"analysis-status.txt").read_text().strip()
    index=[x["rva"] for x in table(project/"functions.tsv")]
    expected=set(index)
    partition={r:i%16 for i,r in enumerate(index)}
    require(len(expected)==len(index),"duplicate index")
    require(expected,"empty Ghidra index")
    found={}
    for i in range(16):
        d=folder/("msvbvm60-shard-"+str(i))
        verify(d)
        require((d/"complete.txt").read_text().strip()==str(i),"shard marker")
        for r in table(d/"functions.tsv"):
            require(r["rva"] not in found and partition.get(r["rva"])==i,"shard duplicate or mismatch")
            found[r["rva"]]=r["status"]
    require(set(found)==expected,"function inventory coverage mismatch")
    from collections import Counter
    counts=dict(Counter(found.values()))
    complete=analysis=="complete" and not any(counts.get(k,0) for k in ("budget_exhausted","unavailable"))
    out.mkdir(parents=True,exist_ok=True)
    pack(out/"report.json",{"historical_verified":41,"analysis":analysis,"functions":len(expected),"statuses":counts,"recovery_checkpoint":"PASS" if complete else "HOLD","equivalence_certified":False,"scope":"all indexed functions; candidates only; unrecognized functions not excluded"})
    seal(out)
    require(complete,"Ghidra recovery partial")
def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("history","restore","seal","verify","consolidate"))
    p.add_argument("directory",type=pathlib.Path)
    p.add_argument("--out",type=pathlib.Path)
    a=p.parse_args()
    if a.mode in ("history","restore"): historical(a.directory,a.mode=="restore")
    elif a.mode=="seal": seal(a.directory)
    elif a.mode=="verify": verify(a.directory)
    else: consolidate(a.directory,a.out)
if __name__=="__main__": main()
