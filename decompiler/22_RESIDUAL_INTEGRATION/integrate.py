"""Integrate verified historical checkpoint metadata and typed graph evidence.
No claim of runtime dispatch or functional equivalence."""
import argparse, collections, hashlib, json, os, pathlib, sqlite3, subprocess, tempfile, zipfile
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
PIN=json.loads((HERE/"integration_pin.json").read_text())
def need(ok,msg):
    if not ok: raise ValueError(msg)
def digest(p):
    with p.open("rb") as f: return hashlib.file_digest(f,"sha256").hexdigest()
def load_archive(rec,tmp, members):
    p=tmp/(str(rec["id"])+".zip")
    with p.open("wb") as f:
        subprocess.run(["gh","api","repos/"+os.environ["GITHUB_REPOSITORY"]+"/actions/artifacts/"+str(rec["id"])+"/zip"],stdout=f,check=True)
    need(p.stat().st_size==rec["size"] and digest(p)==rec["sha256"],"archive identity "+rec["name"])
    with zipfile.ZipFile(p) as z:
        names=[x.filename for x in z.infolist() if not x.is_dir()]
        need(len(names)==len(set(names)) and z.testzip() is None,"archive CRC or duplicate")
        need(set(members)<=set(names),"missing members "+rec["name"])
        return {n:z.read(n) for n in members}
def j(data,name): return json.loads(data[name])
def write(path,data): path.write_text(json.dumps(data,ensure_ascii=False,indent=2,sort_keys=True)+"\n",encoding="utf-8")
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--out",required=True,type=pathlib.Path)
    a=p.parse_args(); out=a.out.resolve()
    need(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output required")
    out.mkdir(parents=True)
    with tempfile.TemporaryDirectory() as d:
        tmp=pathlib.Path(d)
        audit=j(load_archive(PIN["audit"],tmp,["audit.json"]),"audit.json")
        need(audit["historical_commit"]==PIN["historical_commit"] and audit["archive_verified"]==audit["archive_expected"]==49,"audit identity")
        need(audit["phase_checkpoints_verified"]==41 and audit["phase_checkpoints_expected"]==42,"phase custody")
        records={r["id"]:r for r in audit["records"]}
        for key in ("historical","com","dependency","inventory","runtime_report","resume_report","delta_report"):
            r=PIN[key]
            need(records[r["id"]]["status"]=="PASS" and records[r["id"]]["sha256"]==r["sha256"],"not in verified audit "+key)
        inv=load_archive(PIN["inventory"],tmp,["recovery.sqlite","summary.json"])
        history=load_archive(PIN["historical"],tmp,["historical_edges.jsonl","historical_graph_summary.json"])
        com=load_archive(PIN["com"],tmp,["dsx_join.json","methodlinks.json","com_calls.json","de_slot_candidates.json","com_dsx_summary.json"])
        dep=j(load_archive(PIN["dependency"],tmp,["plan.json"]),"plan.json")
        reports={k:j(load_archive(PIN[k],tmp,["report.json"]),"report.json") for k in ("runtime_report","resume_report","delta_report")}
        # Verify every indexed original and every historical evidence file against current checkout.
        dbpath=out/"recovery.sqlite"; dbpath.write_bytes(inv["recovery.sqlite"])
        db=sqlite3.connect(dbpath)
        try:
            known=set()
            for path,sha in db.execute("SELECT path,sha256 FROM binaries"):
                need(digest(ROOT/path)==sha,"binary changed: "+path); known.add(sha)
            for path,sha in db.execute("SELECT path,sha256 FROM evidence_files"):
                if path.endswith("/ULTIMO_PONTO.md"): continue # continuity document evolves
                need(digest(ROOT/path)==sha,"historical evidence changed: "+path)
            for n in dep["nodes"]:
                need(digest(ROOT/n["path"])==n["sha256"],"dependency source changed")
                known.add(n["sha256"])
            db.executescript("""
            CREATE TABLE integrated_evidence(kind TEXT, identity TEXT, binary_sha256 TEXT, rva INTEGER,
               data TEXT NOT NULL, PRIMARY KEY(kind,identity));
            CREATE INDEX integrated_address ON integrated_evidence(binary_sha256,rva);
            CREATE TABLE integrated_artifacts(id INTEGER PRIMARY KEY, data TEXT NOT NULL);
            CREATE TABLE runtime_snapshots(name TEXT PRIMARY KEY, data TEXT NOT NULL);
            """)
            def insert(kind,identity,sha,rva,record):
                need(sha is None or sha in known,"unknown binary identity")
                db.execute("INSERT INTO integrated_evidence VALUES(?,?,?,?,?)",(kind,str(identity),sha,rva,json.dumps(record,ensure_ascii=False,sort_keys=True)))
            edges=[json.loads(x) for x in history["historical_edges.jsonl"].splitlines()]
            for e in edges: insert("historical_edge",e["source_file"]+":"+str(e["csv_line"]),e["binary_sha256"],e["source_rva"],e)
            for key,field in (("dsx_join","embedded_rva"),("methodlinks","thunk_rva"),("com_calls","call_rva"),("de_slot_candidates","call_rva")):
                for i,e in enumerate(j(com,key+".json")): insert(key,i,e["binary_sha256"],e[field],e)
            for i,e in enumerate(dep["edges"]): insert("pe_dependency",i,e["source_sha256"],None,e)
            for r in audit["records"]: db.execute("INSERT INTO integrated_artifacts VALUES(?,?)",(r["id"],json.dumps(r,sort_keys=True)))
            for name,r in reports.items(): db.execute("INSERT INTO runtime_snapshots VALUES(?,?)",(name,json.dumps(r,sort_keys=True)))
            db.commit(); need(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","integrated SQLite integrity")
            counts=dict(db.execute("SELECT kind,count(*) FROM integrated_evidence GROUP BY kind"))
            dsx=j(com,"dsx_join.json"); pending=[r for r in dsx if r["priority"]]
            need(len(dsx)==34 and len(pending)==23,"DSX coverage changed")
            queue=[]
            for r in pending:
                queue.append({"command":r["command"],"dispid":r["command_dispid"],"recordset":r["recordset_dispid"],
                    "priority":r["priority"],"binary_sha256":r["binary_sha256"],"descriptor_rva":r["embedded_rva"],
                    "blocker":r["reader_blocker"],"status":"inconclusive",
                    "runtime_evidence_scope":"runtime snapshots separate; receiver def-use unproven"})
            write(out/"dsx_pending.json",queue)
            write(out/"runtime_snapshots.json",reports)
            summary={"audit_artifact":PIN["audit"]["id"],"source_commit":PIN["historical_commit"],"counts":counts,
                "phase_checkpoints":41,"phase_expected":42,"dsx_pending":len(queue),"new_confirmed_dsx_calls":0,
                "runtime_snapshots_separate":True,"equivalence_certified":False}
            write(out/"summary.json",summary); print(json.dumps(summary,indent=2))
        finally: db.close()
if __name__=="__main__": main()
