"""Phase custody: identity, not semantic equivalence."""
import argparse
import hashlib
import json
import pathlib
import subprocess

ROOT = pathlib.Path(__file__).resolve().parents[2]
LOCK = json.loads((pathlib.Path(__file__).parent/"toolchain.lock.json").read_text())
PHASES = ("contracts","disassembly","decompilation")
MANIFEST = "checkpoint.json"

def require(ok,message):
    if not ok:
        raise ValueError(message)

def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f,"sha256").hexdigest()

def checkout(root):
    return subprocess.check_output(["git","-C",str(root),"rev-parse","HEAD"],text=True).strip()

def dump_json(path,data):
    tmp = path.with_name(path.name+".tmp")
    tmp.write_text(json.dumps(data,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    tmp.replace(path)

def file_manifest(directory):
    result = {}
    for p in sorted(directory.rglob("*")):
        require(not p.is_symlink(),"symlink in checkpoint")
        if p.is_file() and p!=directory/MANIFEST:
            result[p.relative_to(directory).as_posix()] = {"sha256":digest(p),"size":p.stat().st_size}
    require(bool(result),"empty checkpoint")
    return result

def seal(directory,root,target,phase,before,commit):
    require(phase in PHASES,"invalid phase")
    require(not directory.is_relative_to(root),"checkpoint inside repository")
    require(digest(root/target)==before and checkout(root)==commit,"source changed")
    require((directory/"summary.json").is_file(),"missing summary")
    dump_json(directory/MANIFEST,{"schema":1,"status":"complete","commit":commit,"target":target,
             "phase":phase,"source_sha256":before,"files":file_manifest(directory)})

def verify(directory,root,target,phase):
    require(not directory.is_symlink(),"symlink checkpoint")
    m = json.loads((directory/MANIFEST).read_text(encoding="utf-8"))
    require(m["schema"]==1 and m["status"]=="complete" and m["commit"]==checkout(root),"stale/incomplete checkpoint")
    require(m["target"]==target and m["phase"]==phase,"wrong checkpoint identity")
    require(m["source_sha256"]==digest(root/target),"source digest mismatch")
    require(m["files"]==file_manifest(directory),"checkpoint digest or file set mismatch")
    return m

def main():
    p = argparse.ArgumentParser()
    p.add_argument("mode",choices=("matrix","verify-all"))
    p.add_argument("--directory",type=pathlib.Path)
    p.add_argument("--report",type=pathlib.Path)
    a = p.parse_args()
    targets = LOCK["targets"]
    names = [pathlib.Path(t).name for t in targets]
    require(len(set(names))==len(names),"duplicate artifact basename")
    require({x.name for x in (ROOT/"decompiler/sorteio_original").glob("*") if x.suffix.lower()==".ocx"}
            =={pathlib.Path(t).name for t in targets if t.lower().endswith(".ocx")},"OCX inventory mismatch")
    if a.mode=="matrix":
        for t in targets:
            require((ROOT/t).is_file(),"missing target "+t)
        print(json.dumps({"include":[{"target":t,"name":n} for t,n in zip(targets,names)]}))
        return
    require(a.directory and a.report,"missing output arguments")
    records = []
    for target,name in zip(targets,names):
        for phase in PHASES:
            folder = a.directory/("recovery-"+name+"-"+phase)
            try:
                m = verify(folder,ROOT,target,phase)
                records.append({"target":target,"phase":phase,"status":"PASS","source_sha256":m["source_sha256"],
                                "checkpoint_sha256":digest(folder/MANIFEST)})
            except (OSError,ValueError,KeyError,TypeError) as exc:
                records.append({"target":target,"phase":phase,"status":"HOLD","reason":str(exc)})
    report = {"commit":checkout(ROOT),"records":records,"expected":len(records),
              "verified":sum(r["status"]=="PASS" for r in records),"equivalence_certified":False}
    a.report.parent.mkdir(parents=True,exist_ok=True)
    dump_json(a.report,report)
    require(report["verified"]==report["expected"],"missing/invalid checkpoints")

if __name__=="__main__":
    main()
