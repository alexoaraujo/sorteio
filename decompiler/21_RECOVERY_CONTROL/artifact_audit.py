"""Verify pinned historical artifacts, preserving their original commit and status."""
import argparse, hashlib, json, os, pathlib, subprocess, tempfile, zipfile
HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PIN = json.loads((HERE/"artifact_catalog.json").read_text())
def need(ok, reason):
    if not ok:
        raise ValueError(reason)
def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f,"sha256").hexdigest()
def verify_archive(path, record):
    need(path.stat().st_size == record["size"] and digest(path) == record["sha256"], "archive identity")
    with zipfile.ZipFile(path) as z:
        names = [i.filename for i in z.infolist() if not i.is_dir()]
        need(len(names)==len(set(names)), "duplicate archive member")
        need(all(not n.startswith("/") and "\\" not in n and ".." not in pathlib.PurePosixPath(n).parts for n in names), "unsafe archive path")
        need(z.testzip() is None,"archive CRC")
        if "checkpoint.json" in names:
            m=json.loads(z.read("checkpoint.json"))
            need(m["commit"]==PIN["commit"] and m["schema"]==1 and m["status"]=="complete", "checkpoint identity")
            need(record["name"]=="recovery-"+pathlib.PurePosixPath(m["target"]).name+"-"+m["phase"],"checkpoint target")
            source=(ROOT/m["target"]).resolve()
            need(source.is_relative_to((ROOT/"decompiler").resolve()) and source.is_file(),"missing source")
            need(digest(source)==m["source_sha256"],"source digest")
            need(set(names)==set(m["files"])|{"checkpoint.json"},"checkpoint members")
            for name, meta in m["files"].items():
                need(z.getinfo(name).file_size==meta["size"],"member size")
                with z.open(name) as f:
                    need(hashlib.file_digest(f,"sha256").hexdigest()==meta["sha256"],"member digest")
            return {"kind":"checkpoint","target":m["target"],"phase":m["phase"],"source_sha256":m["source_sha256"]}
        summary_names={"dependency-plan":"plan.json","recovery-inventory":"summary.json",
                       "recovery-historical-graph":"historical_graph_summary.json",
                       "recovery-com-dsx":"com_dsx_summary.json","custody-report-1":"report.json",
                       "msvbvm60-final-report-1":"report.json","resume-report-1":"report.json","delta-report-1":"report.json"}
        name=summary_names[record["name"]]
        need(name in names,"missing summary")
        return {"kind":"historical_report","summary":json.loads(z.read(name))}
def main():
    p=argparse.ArgumentParser()
    p.add_argument("--out",required=True,type=pathlib.Path)
    a=p.parse_args()
    need(not a.out.resolve().is_relative_to(ROOT),"use external output")
    a.out.mkdir(parents=True,exist_ok=True)
    records=[]
    with tempfile.TemporaryDirectory() as tmp:
        for r in PIN["artifacts"]:
            path=pathlib.Path(tmp)/"artifact.zip"
            try:
                with path.open("wb") as f:
                    subprocess.run(["gh","api","repos/"+os.environ["GITHUB_REPOSITORY"]+"/actions/artifacts/"+str(r["id"])+"/zip"],stdout=f,check=True)
                records.append({**r,"status":"PASS",**verify_archive(path,r)})
            except (OSError, ValueError, KeyError, TypeError, zipfile.BadZipFile, subprocess.CalledProcessError) as e:
                records.append({**r,"status":"HOLD","reason":str(e)})
            finally:
                path.unlink(missing_ok=True)
    expected={(t,p) for t in json.loads((ROOT/"decompiler/16_AUTOMACAO/toolchain.lock.json").read_text())["targets"] for p in ("contracts","disassembly","decompilation")}
    observed={(r["target"],r["phase"]) for r in records if r.get("kind")=="checkpoint" and r["status"]=="PASS"}
    result={"historical_commit":PIN["commit"],"archive_verified":sum(r["status"]=="PASS" for r in records),
            "archive_expected":len(records),"phase_checkpoints_verified":len(observed & expected),
            "phase_checkpoints_expected":len(expected),"missing_phases":[list(x) for x in sorted(expected-observed)],
            "equivalence_certified":False,"records":records}
    (a.out/"audit.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print(json.dumps({k:v for k,v in result.items() if k!="records"},indent=2))
    need(all(r["status"]=="PASS" for r in records),"historical archive custody HOLD")
if __name__=="__main__":
    main()
