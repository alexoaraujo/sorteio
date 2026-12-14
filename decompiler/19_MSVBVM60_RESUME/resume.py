#!/usr/bin/env python3
"""Pinned evidence, selective retry and independent reanalysis. Never certify equivalence."""
import argparse,collections,csv,hashlib,io,json,os,pathlib,re,subprocess,tarfile,zipfile
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
import sys
sys.path.insert(0, str(ROOT / "decompiler/16_AUTOMACAO"))
from original_custody import verify_relocation, historical_target
PIN=json.loads((HERE/"prior-artifacts.json").read_text())
SHA=PIN["source_sha256"]
PENDING={"fd05d","103c99"}
STATES={"candidate","unavailable","budget_exhausted"}
def need(ok,msg):
    if not ok: raise ValueError(msg)
def digest(p):
    with p.open("rb") as f: return hashlib.file_digest(f,"sha256").hexdigest()
def bsha(b): return hashlib.sha256(b).hexdigest()
def dump(p,data):
    p.write_text(json.dumps(data,indent=2,sort_keys=True)+"\n",encoding="utf-8")
def source_guard():
    verify_relocation(ROOT, PIN["commit"])
    need(digest(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")==SHA,"source SHA mismatch")
def read_rows(b):
    r=list(csv.DictReader(io.StringIO(b.decode("utf-8")),delimiter="\t"))
    need(all(None not in x and None not in x.values() for x in r),"malformed table")
    return r
def entries(rows):
    out={}
    for r in rows:
        k=r["rva"]
        need(re.fullmatch("[0-9a-f]+",k) and k==format(int(k,16),"x") and k not in out,"invalid/duplicate RVA")
        out[k]=r
    return out
def candidates(rows,files):
    by=entries(rows)
    need(all(r["status"] in STATES for r in by.values()),"unknown state")
    expected={"pseudocode/"+k+".c" for k,r in by.items() if r["status"]=="candidate"}
    need(expected=={n for n in files if n.startswith("pseudocode/")},"pseudocode set mismatch")
    return by
def verify_archive(p,rec):
    need(p.stat().st_size==rec["size"] and digest(p)==rec["sha256"],"archive digest/size mismatch")
    with zipfile.ZipFile(p) as z:
        names=[i.filename for i in z.infolist() if not i.is_dir()]
        need(len(set(names))==len(names) and z.testzip() is None,"duplicate or CRC")
        need(all(not n.startswith("/") and ".." not in pathlib.PurePosixPath(n).parts and "\\" not in n for n in names),"unsafe path")
        if rec["name"]=="msvbvm60-historical":
            need(set(names)=={"historical-report.json"},"historical report layout")
            h=json.loads(z.read("historical-report.json"))
            need(h["verified"]==41 and len(h["records"])==41 and all(r["status"]=="PASS" for r in h["records"]),"historic HOLD")
        else:
            m=json.loads(z.read("manifest.json"))
            need(m["commit"]==PIN["commit"] and m["source_sha256"]==SHA,"identity mismatch")
            need(set(names)==set(m["files"])|{"manifest.json"},"member set mismatch")
            for n,v in m["files"].items():
                data=z.read(n)
                need(len(data)==v["size"] and bsha(data)==v["sha256"],"member hash mismatch: "+n)
            if rec["name"].startswith("msvbvm60-shard-"):
                candidates(read_rows(z.read("functions.tsv")),names)
    return p
def fetch(name,folder):
    rec=next(r for r in PIN["artifacts"] if r["name"]==name)
    p=folder/(name+".zip")
    with p.open("wb") as f:
        subprocess.run(["gh","api","repos/"+os.environ["GITHUB_REPOSITORY"]+"/actions/artifacts/"+str(rec["id"])+"/zip"],stdout=f,check=True)
    return verify_archive(p,rec)
def baseline(out):
    source_guard()
    out.mkdir(parents=True,exist_ok=True)
    work=out/"archives"
    work.mkdir()
    paths={r["name"]:fetch(r["name"],work) for r in PIN["artifacts"]}
    with zipfile.ZipFile(paths["msvbvm60-project"]) as z:
        need(bsha(z.read("project.tar.gz"))==PIN["project_sha256"],"project binding")
        index=entries(read_rows(z.read("functions.tsv")))
        analysis=z.read("analysis-status.txt").decode().strip()
        need(analysis in {"timeout","complete"},"unknown analysis status")
    seen={}
    for i in range(16):
        with zipfile.ZipFile(paths["msvbvm60-shard-"+str(i)]) as z:
            need(z.read("complete.txt").decode().strip()==str(i),"wrong shard")
            for k,r in candidates(read_rows(z.read("functions.tsv")),z.namelist()).items():
                need(k not in seen and k in index,"duplicate/unexpected function")
                seen[k]=r["status"]
    need(set(seen)==set(index),"missing functions")
    pending={k for k,v in seen.items() if v!="candidate"}
    need(pending==PENDING,"pending set changed")
    with zipfile.ZipFile(paths["msvbvm60-final-report-1"]) as z:
        r=json.loads(z.read("report.json"))
        need(r["functions"]==len(index) and r["statuses"]==dict(collections.Counter(seen.values())) and r["analysis"]==analysis,"report mismatch")
    dump(out/"baseline.json",{"prior_commit":PIN["commit"],"project_sha256":PIN["project_sha256"],"artifacts":len(paths),"analysis":analysis,"functions":len(index),"statuses":dict(collections.Counter(seen.values())),"pending":sorted(pending),"index":{k:v["name"] for k,v in index.items()},"provenance":"prior shard manifests bind run commit and source, not explicit project hash"})
    import shutil
    shutil.rmtree(work)
def restore(out):
    source_guard()
    out.mkdir(parents=True,exist_ok=True)
    p=fetch("msvbvm60-project",out)
    with zipfile.ZipFile(p) as z:
        data=z.read("project.tar.gz")
        need(bsha(data)==PIN["project_sha256"],"project hash")
        (out/"functions-original.tsv").write_bytes(z.read("functions.tsv"))
        with tarfile.open(fileobj=io.BytesIO(data),mode="r:gz") as t:
            need(all(m.isfile() or m.isdir() for m in t.getmembers()),"unsafe tar type")
            t.extractall(out,filter="data")
    p.unlink()
    need((out/"recovery.gpr").is_file() and (out/"recovery.rep").is_dir(),"project layout")
def files(folder):
    need(not any(p.is_symlink() for p in folder.rglob("*")),"symlink")
    return {p.relative_to(folder).as_posix():{"size":p.stat().st_size,"sha256":digest(p)} for p in sorted(folder.rglob("*")) if p.is_file() and p!=folder/"manifest.json"}
def seal(folder,kind):
    dump(folder/"manifest.json",{"schema":2,"commit":os.environ["GITHUB_SHA"],"source_sha256":SHA,"parent_project_sha256":PIN["project_sha256"],"kind":kind,"files":files(folder)})
def verify(folder,kind):
    m=json.loads((folder/"manifest.json").read_text())
    need(m["schema"]==2 and m["commit"]==os.environ["GITHUB_SHA"] and m["source_sha256"]==SHA and m["parent_project_sha256"]==PIN["project_sha256"] and m["kind"]==kind,"manifest identity")
    need(m["files"]==files(folder),"manifest files")
    return m
def validate_retry(folder,rva):
    verify(folder,"retry-"+rva)
    rows=entries(read_rows((folder/"result.tsv").read_bytes()))
    need(set(rows)=={rva},"retry RVA mismatch")
    r=rows[rva]
    need(r["status"] in {"candidate","unavailable"},"unknown retry status")
    pseudo=folder/(rva+".c")
    need((pseudo.is_file() and pseudo.stat().st_size>0)==(r["status"]=="candidate"),"retry pseudocode mismatch")
    return r
def consolidate(folder,out):
    source_guard()
    base=folder/"resume-baseline"
    verify(base,"baseline")
    b=json.loads((base/"baseline.json").read_text())
    need(b["prior_commit"]==PIN["commit"] and b["project_sha256"]==PIN["project_sha256"] and set(b["pending"])==PENDING and b["artifacts"]==19,"baseline mismatch")
    retries={}
    for rva in sorted(PENDING):
        d=folder/("resume-retry-"+rva)
        try: retries[rva]=validate_retry(d,rva)
        except (OSError,ValueError,KeyError) as e: retries[rva]={"status":"HOLD","error":str(e)}
    recovered=sum(r["status"]=="candidate" for r in retries.values())
    analysis={"status":"HOLD"}
    try:
        d=folder/"resume-analysis"
        verify(d,"analysis")
        state=(d/"analysis-status.txt").read_text().strip()
        need(state in {"complete","timeout"},"unknown analysis status")
        new={k:v["name"] for k,v in entries(read_rows((d/"functions.tsv").read_bytes())).items()}
        need(bool(new),"empty new index")
        old=b["index"]
        analysis={"status":state,"functions":len(new),"added":sorted(set(new)-set(old)),"removed":sorted(set(old)-set(new)),"renamed":sorted(k for k in set(new)&set(old) if new[k]!=old[k]),"project_sha256":digest(d/"project.tar.gz")}
    except (OSError,ValueError,KeyError) as e: analysis={"status":"HOLD","error":str(e)}
    out.mkdir(parents=True,exist_ok=True)
    report={"original_project":PIN["project_sha256"],"original_index_functions":b["functions"],"original_candidates":b["statuses"]["candidate"]+recovered,"retries":retries,"reanalyzed_project":analysis,"original_index_coverage":"PASS" if recovered==2 else "HOLD","full_snapshot_gate":"HOLD","equivalence_certified":False,"reason":"reanalysis is a different snapshot; previous pseudocodes not certified against it; requires refreshed comparison/export"}
    dump(out/"report.json",report)
    seal(out,"report")
    need(recovered==2 and analysis["status"]=="complete","targeted recovery incomplete")
def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("baseline","restore","seal","verify","consolidate"))
    p.add_argument("directory",type=pathlib.Path)
    p.add_argument("--kind")
    p.add_argument("--out",type=pathlib.Path)
    a=p.parse_args()
    if a.mode=="baseline": baseline(a.directory)
    elif a.mode=="restore": restore(a.directory)
    elif a.mode=="seal": seal(a.directory,a.kind)
    elif a.mode=="verify": verify(a.directory,a.kind)
    else: consolidate(a.directory,a.out)
if __name__=="__main__": main()
