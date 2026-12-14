#!/usr/bin/env python3
"""Revalidate pinned Marco 02 archives and integrate candidate evidence into Marco 03."""
import argparse, collections, csv, hashlib, io, json, os, pathlib, sqlite3, subprocess, tempfile, zipfile
from historical_graph import Image, ROOT, require
HERE = pathlib.Path(__file__).resolve().parent
PIN = json.loads((HERE / "batch_pin.json").read_text())
PHASES = ("contracts", "disassembly", "decompilation")

def sha(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()

def read_json(z, name):
    return json.loads(z.read(name))

def download(record, tmp):
    p = tmp / (str(record["id"]) + ".zip")
    with p.open("wb") as f:
        subprocess.run(["gh", "api", "repos/" + os.environ["GITHUB_REPOSITORY"] +
                        "/actions/artifacts/" + str(record["id"]) + "/zip"], stdout=f, check=True)
    require(p.stat().st_size == record["size"] and sha(p) == record["sha256"],
            "archive identity: " + record["name"])
    return p

def members(z):
    names = [i.filename for i in z.infolist() if not i.is_dir()]
    require(len(names) == len(set(names)), "duplicate members")
    require(all(not n.startswith("/") and chr(92) not in n and
                ".." not in pathlib.PurePosixPath(n).parts for n in names), "unsafe archive path")
    return set(names)

def verify_checkpoint(z, record, target, phase, source_hash, custody):
    names = members(z)
    raw = z.read("checkpoint.json")
    m = json.loads(raw)
    require(m["schema"] == 1 and m["status"] == "complete" and m["commit"] == PIN["commit"],
            "checkpoint identity")
    require(m["target"] == target and m["phase"] == phase and m["source_sha256"] == source_hash,
            "checkpoint source/phase mismatch")
    require(record["name"] == "recovery-" + pathlib.Path(target).name + "-" + phase, "artifact name")
    require(custody["status"] == "PASS" and custody["source_sha256"] == source_hash and
            custody["checkpoint_sha256"] == hashlib.sha256(raw).hexdigest(), "custody mismatch")
    require(names == set(m["files"]) | {"checkpoint.json"}, "checkpoint members mismatch")
    for name, meta in m["files"].items():
        require(z.getinfo(name).file_size == meta["size"], "member size")
        with z.open(name) as f:
            require(hashlib.file_digest(f, "sha256").hexdigest() == meta["sha256"], "member hash: " + name)
    return m

def records(z, name, sep=","):
    with z.open(name) as f, io.TextIOWrapper(f, encoding="utf-8", newline="") as t:
        yield from csv.DictReader(t, delimiter=sep)

def rva(value, base=10):
    return int(value, base) if value not in ("", None) else None

def image_rva(value, image):
    return value if value is not None and 0 <= value < image.size else None

def ingest(db, z, record, image, phase, target):
    summary = read_json(z, "summary.json")
    counts = collections.Counter()
    def put(kind, member, i, address, data, status):
        counts[kind] += 1
        db.execute("INSERT INTO batch_evidence VALUES(?,?,?,?,?,?,?,?,?)",
                   (record["id"], member, i, image.sha, image_rva(address,image), kind, status,
                    target, json.dumps(data, ensure_ascii=False, sort_keys=True)))
    if phase == "contracts":
        data = read_json(z, "contracts.json")
        for kind, key in (("pe_import","imports"),("pe_export","exports"),("pe_resource","resources")):
            for i, item in enumerate(data[key], 1):
                address = item["iat_va"] - image.base if key == "imports" else item["rva"]
                put(kind, "contracts.json:"+key, i, address, item, "pe_declared")
            require(counts[kind] == summary[key], "contract count")
    elif phase == "disassembly":
        require(summary["binary_sha256"] == image.sha and summary["image_base"] == image.base and
                summary["image_size"] == image.size, "disassembly summary identity")
        for i, row in enumerate(records(z, "edges.csv"), 2):
            address = rva(row["source_rva"])
            raw = bytes.fromhex(row["bytes"])
            require(row["binary_sha256"] == image.sha and raw and
                    image.read(image.base + address, len(raw)) == raw, "linear edge source bytes mismatch")
            require(row["objdump_same_boundary"] in ("0","1"), "boundary flag")
            put("linear_edge","edges.csv",i,address,row,
                "boundary_agreement_candidate" if row["objdump_same_boundary"] == "1" else "boundary_review_candidate")
        for i, row in enumerate(records(z,"imports.csv"),2):
            require(row["binary_sha256"] == image.sha,"import identity")
            put("iat_candidate","imports.csv",i,rva(row["iat_rva"]),row,"pe_declared")
        for i, row in enumerate(read_json(z,"seeds.json"),1):
            raw = bytes.fromhex(row["first_bytes"])
            require(raw and image.read(image.base+row["rva"],len(raw)) == raw,"seed bytes mismatch")
            put("inventory_seed","seeds.json",i,row["rva"],row,"entry_bytes_verified")
        require(counts["linear_edge"] == summary["linear_edges"] and counts["iat_candidate"] == summary["imports"]
                and counts["inventory_seed"] == summary["inventoried_entries"], "disassembly count")
    else:
        status = z.read("analysis-status.txt").decode().strip()
        require(status in ("complete","timeout") and status == summary["ghidra_analysis_status"],"analysis status")
        for name, kind, key in (("ghidra_functions.tsv","ghidra_function","entry_rva"),
                                ("ghidra_flows.tsv","ghidra_flow","source_rva"),
                                ("ghidra_decompilation.tsv","ghidra_decompilation","entry_rva")):
            for i, row in enumerate(records(z,name,"\t"),2):
                put(kind,name,i,rva(row[key],16),row,"candidate_"+status)
        require(counts["ghidra_function"] == summary["ghidra_functions"],"Ghidra function count")
        for i, name in enumerate(sorted(n for n in members(z) if n.startswith("pseudocode/") and n.endswith(".c")),1):
            put("pseudocode",name,i,int(pathlib.Path(name).stem,16),
                {"sha256":hashlib.sha256(z.read(name)).hexdigest(),"artifact_member":name},"candidate_"+status)
    return {"counts":dict(counts),"summary":summary}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--out",required=True,type=pathlib.Path)
    a=p.parse_args(); out=a.out.resolve()
    require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output")
    out.mkdir(parents=True)
    targets=json.loads((ROOT/"decompiler/16_AUTOMACAO/toolchain.lock.json").read_text())["targets"]
    expected={(t,p) for t in targets for p in PHASES}
    by_name={r["name"]:r for r in PIN["artifacts"]}
    require(len(by_name)==len(PIN["artifacts"])==44 and len(expected)==42,"pin inventory")
    require(len({r["id"] for r in PIN["artifacts"]})==44,"duplicate artifact IDs")
    required={"recovery-"+pathlib.Path(t).name+"-"+p for t,p in expected}|{"custody-report-1","dependency-plan"}
    require(set(by_name)==required,"artifact names")
    images={t:Image(ROOT/t) for t in targets}
    with tempfile.TemporaryDirectory() as temp:
        tmp=pathlib.Path(temp)
        with zipfile.ZipFile(download(by_name["custody-report-1"],tmp)) as z:
            report=read_json(z,"report.json")
        require(report["commit"]==PIN["commit"] and report["verified"]==report["expected"]==42,"custody totals")
        custody={(r["target"],r["phase"]):r for r in report["records"]}
        require(len(report["records"])==42 and set(custody)==expected,"custody records")
        with zipfile.ZipFile(download(by_name["dependency-plan"],tmp)) as z:
            dep=read_json(z,"plan.json")
        for node in dep["nodes"]:
            require(sha(ROOT/node["path"])==node["sha256"],"dependency source changed")
        with zipfile.ZipFile(download(PIN["base"],tmp)) as z:
            base_summary=read_json(z,"summary.json")
            require(base_summary["dsx_pending"]==23 and base_summary["new_confirmed_dsx_calls"]==0,"base DSX scope")
            (out/"recovery.sqlite").write_bytes(z.read("recovery.sqlite"))
        db=sqlite3.connect(out/"recovery.sqlite")
        try:
            require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","base integrity")
            for path,h in db.execute("SELECT path,sha256 FROM binaries"):
                require(sha(ROOT/path)==h,"base binary changed: "+path)
            for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
                if not path.endswith("/ULTIMO_PONTO.md"):
                    require(sha(ROOT/path)==h,"base evidence changed: "+path)
            db.executescript("""
            CREATE TABLE batch_artifacts(id INTEGER PRIMARY KEY, name TEXT UNIQUE, data TEXT NOT NULL);
            CREATE TABLE batch_evidence(artifact_id INTEGER NOT NULL REFERENCES batch_artifacts(id),
                member TEXT NOT NULL, row_number INTEGER NOT NULL, binary_sha256 TEXT NOT NULL,
                rva INTEGER, kind TEXT NOT NULL, status TEXT NOT NULL, target TEXT NOT NULL,
                data TEXT NOT NULL, PRIMARY KEY(artifact_id,member,row_number));
            CREATE TABLE batch_checkpoints(target TEXT, phase TEXT, artifact_id INTEGER,
                data TEXT NOT NULL, PRIMARY KEY(target,phase));
            """)
            db.executemany("INSERT INTO batch_artifacts VALUES(?,?,?)",
                           ((r["id"],r["name"],json.dumps(r,sort_keys=True)) for r in PIN["artifacts"]))
            summaries=[]
            for target,phase in sorted(expected):
                rec=by_name["recovery-"+pathlib.Path(target).name+"-"+phase]
                archive=download(rec,tmp)
                with zipfile.ZipFile(archive) as z:
                    m=verify_checkpoint(z,rec,target,phase,images[target].sha,custody[target,phase])
                    result=ingest(db,z,rec,images[target],phase,target)
                    db.execute("INSERT INTO batch_checkpoints VALUES(?,?,?,?)",
                               (target,phase,rec["id"],json.dumps(m,sort_keys=True)))
                archive.unlink()
                summaries.append({"target":target,"phase":phase,"artifact_id":rec["id"],**result})
            db.executescript("""
            CREATE INDEX batch_address ON batch_evidence(binary_sha256,rva);
            CREATE INDEX batch_kind ON batch_evidence(kind,status);
            CREATE VIEW batch_historical_candidates AS
                SELECT b.artifact_id,b.member,b.row_number,b.binary_sha256,b.rva,b.kind,b.status,
                       h.kind AS historical_kind,h.identity AS historical_identity
                FROM batch_evidence b JOIN integrated_evidence h
                ON b.binary_sha256=h.binary_sha256 AND b.rva=h.rva;
            """)
            require(db.execute("SELECT count(*) FROM batch_checkpoints").fetchone()[0]==42,"checkpoint count")
            require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","integrated integrity")
            counts=dict(db.execute("SELECT kind,count(*) FROM batch_evidence GROUP BY kind"))
            statuses=dict(db.execute("SELECT status,count(*) FROM batch_evidence GROUP BY status"))
            historical=db.execute("SELECT count(*) FROM integrated_evidence").fetchone()[0]
            db.commit()
        finally:
            db.close()
        result={"source_run":PIN["run_id"],"source_commit":PIN["commit"],"base_artifact":PIN["base"]["id"],
                "archives_verified":44,"phase_checkpoints":42,"phase_expected":42,"historical_records":historical,
                "batch_records":sum(counts.values()),"counts":counts,"statuses":statuses,
                "checkpoints":summaries,"dsx_pending":23,"new_confirmed_dsx_calls":0,
                "equivalence_certified":False,"scope":"Candidate graph; no runtime receiver or semantic promotion"}
        (out/"summary.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n")
        print(json.dumps({k:v for k,v in result.items() if k!="checkpoints"},indent=2))
if __name__=="__main__":
    main()
