"""Recover only newly indexed functions and low-level diagnostics. Distinct snapshots stay distinct."""
import argparse,collections,csv,hashlib,io,json,os,pathlib,re,subprocess,tarfile,zipfile
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
import sys
sys.path.insert(0, str(ROOT / "decompiler/16_AUTOMACAO"))
from original_custody import verify_relocation, historical_target
PIN=json.loads((HERE/"pin.json").read_text())
PENDING={"fd05d","103c99"}
def need(ok,msg):
    if not ok: raise ValueError(msg)
def digest(p):
    with p.open("rb") as f: return hashlib.file_digest(f,"sha256").hexdigest()
def sha(b): return hashlib.sha256(b).hexdigest()
def dump(p,d): p.write_text(json.dumps(d,indent=2,sort_keys=True)+"\n",encoding="utf-8")
def rows(data):
    r=list(csv.DictReader(io.StringIO(data.decode("utf-8")),delimiter="\t"))
    out={}
    for x in r:
        k=x["rva"]
        need(re.fullmatch("[0-9a-f]+",k) and k==format(int(k,16),"x") and k not in out,"bad or duplicate RVA")
        need(None not in x and None not in x.values(),"bad TSV")
        out[k]=x
    return out
def guard():
    verify_relocation(ROOT, PIN["commit"])
    need(digest(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")==PIN["source_sha256"],"source changed")
def fetch(record,out):
    p=out/(record["name"]+".zip")
    with p.open("wb") as f:
        subprocess.run(["gh","api","repos/"+os.environ["GITHUB_REPOSITORY"]+"/actions/artifacts/"+str(record["id"])+"/zip"],stdout=f,check=True)
    need(p.stat().st_size==record["size"] and digest(p)==record["sha256"],"archive digest")
    with zipfile.ZipFile(p) as z:
        n=[i.filename for i in z.infolist() if not i.is_dir()]
        need(len(n)==len(set(n)) and z.testzip() is None,"archive CRC or duplicate")
        m=json.loads(z.read("manifest.json"))
        need(m["commit"]==PIN["commit"] and m["source_sha256"]==PIN["source_sha256"],"archive identity")
        need(set(n)==set(m["files"])|{"manifest.json"},"archive members")
        for k,v in m["files"].items():
            b=z.read(k)
            need(len(b)==v["size"] and sha(b)==v["sha256"],"member digest "+k)
    return p
def plan(old,new):
    need(set(old)<=set(new),"old entries removed")
    need(all(old[k]==new[k]["name"] for k in old),"renamed entries")
    added=sorted(set(new)-set(old),key=lambda k:int(k,16))
    need(len(added)==82 and len(new)==4875 and len(old)==4793,"unexpected delta")
    need(PENDING<=set(old),"missing pending functions")
    return {**{"delta-"+str(i):added[i::4] for i in range(4)},**{"low-"+k:[k] for k in sorted(PENDING)}}
def prepare(out):
    guard()
    out.mkdir(parents=True,exist_ok=True)
    paths={r["name"]:fetch(r,out) for r in PIN["artifacts"]}
    with zipfile.ZipFile(paths["resume-baseline"]) as z: old=json.loads(z.read("baseline.json"))["index"]
    with zipfile.ZipFile(paths["resume-analysis"]) as z:
        new=rows(z.read("functions.tsv"))
        need(z.read("analysis-status.txt").decode().strip()=="timeout","unexpected analysis state")
        need(sha(z.read("project.tar.gz"))==PIN["project_sha256"],"project digest")
    with zipfile.ZipFile(paths["resume-report-1"]) as z:
        r=json.loads(z.read("report.json"))
        need(r["reanalyzed_project"]["project_sha256"]==PIN["project_sha256"] and r["original_candidates"]==4791,"report mismatch")
        need(set(r["reanalyzed_project"]["added"])==set(new)-set(old),"delta mismatch")
    batches=plan(old,new)
    dump(out/"plan.json",{"project_sha256":PIN["project_sha256"],"source_sha256":PIN["source_sha256"],"batches":batches,"names":{k:new[k]["name"] for keys in batches.values() for k in keys},"analysis":"timeout"})
    for p in paths.values(): p.unlink()
    seal(out,"plan")
def restore(out,batch,plan_dir):
    guard()
    verify(plan_dir,"plan")
    p=json.loads((plan_dir/"plan.json").read_text())
    need(p["project_sha256"]==PIN["project_sha256"] and batch in p["batches"],"plan identity")
    out.mkdir(parents=True,exist_ok=True)
    arc=fetch(PIN["artifacts"][0],out)
    with zipfile.ZipFile(arc) as z:
        b=z.read("project.tar.gz")
        need(sha(b)==PIN["project_sha256"],"project changed")
        with tarfile.open(fileobj=io.BytesIO(b),mode="r:gz") as t:
            need(all(m.isfile() or m.isdir() for m in t.getmembers()),"unsafe tar")
            t.extractall(out,filter="data")
    arc.unlink()
    (out/"targets.txt").write_text("\n".join(p["batches"][batch])+"\n")
def manifest(folder):
    need(not any(p.is_symlink() for p in folder.rglob("*")),"symlink")
    return {p.relative_to(folder).as_posix():{"size":p.stat().st_size,"sha256":digest(p)} for p in sorted(folder.rglob("*")) if p.is_file() and p!=folder/"manifest.json"}
def seal(folder,kind):
    dump(folder/"manifest.json",{"schema":3,"commit":os.environ["GITHUB_SHA"],"project_sha256":PIN["project_sha256"],"source_sha256":PIN["source_sha256"],"kind":kind,"files":manifest(folder)})
def verify(folder,kind):
    m=json.loads((folder/"manifest.json").read_text())
    need(m["schema"]==3 and m["commit"]==os.environ["GITHUB_SHA"] and m["project_sha256"]==PIN["project_sha256"] and m["source_sha256"]==PIN["source_sha256"] and m["kind"]==kind and m["files"]==manifest(folder),"manifest mismatch")
def validate_batch(folder,batch,expected,names):
    verify(folder,batch)
    result=rows((folder/"results.tsv").read_bytes())
    need(set(result)==set(expected),"batch coverage")
    allowed={"low_level_candidate","unavailable"} if batch.startswith("low-") else {"candidate","unavailable"}
    for k,r in result.items():
        need(r["status"] in allowed and r["name"]==names[k],"unknown state or function")
        code=folder/(k+".c")
        need((code.is_file() and code.stat().st_size>0)==(r["status"]!="unavailable"),"code mismatch")
        need((folder/(k+".instructions.tsv")).is_file(),"missing instruction evidence")
    need({x.name for x in folder.glob("*.c")}=={k+".c" for k,r in result.items() if r["status"]!="unavailable"},"extra code")
    return result
def consolidate(folder,out):
    verify(folder/"delta-plan","plan")
    p=json.loads((folder/"delta-plan/plan.json").read_text())
    records={}
    for batch,expected in p["batches"].items():
        try: records[batch]={"status":"verified","functions":validate_batch(folder/("delta-"+batch),batch,expected,p["names"])}
        except (OSError,ValueError,KeyError) as e: records[batch]={"status":"HOLD","error":str(e)}
    counts=collections.Counter(r["status"] for b in records.values() for r in b.get("functions",{}).values())
    out.mkdir(parents=True,exist_ok=True)
    dump(out/"report.json",{"project_sha256":PIN["project_sha256"],"analysis":"timeout","delta_expected":82,"low_expected":2,"counts":dict(counts),"batches":records,"full_snapshot_gate":"HOLD","equivalence_certified":False,"note":"low-level output is not full decompilation; prior 4791 candidates remain in different snapshot"})
    seal(out,"report")
    need(all(r["status"]=="verified" for r in records.values()) and counts["candidate"]==82 and counts["low_level_candidate"]==2,"delta or low-level evidence incomplete")
def main():
    a=argparse.ArgumentParser()
    a.add_argument("mode",choices=("prepare","restore","seal","consolidate"))
    a.add_argument("directory",type=pathlib.Path)
    a.add_argument("--kind")
    a.add_argument("--plan",type=pathlib.Path)
    a.add_argument("--out",type=pathlib.Path)
    x=a.parse_args()
    if x.mode=="prepare": prepare(x.directory)
    elif x.mode=="restore": restore(x.directory,x.kind,x.plan)
    elif x.mode=="seal": seal(x.directory,x.kind)
    else: consolidate(x.directory,x.out)
if __name__=="__main__": main()
