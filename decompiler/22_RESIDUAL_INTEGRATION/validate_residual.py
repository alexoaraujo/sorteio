"""Validate original bytes of residual instruction evidence; preserve candidate status."""
import argparse,csv,json,pathlib,sys
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/17_BASE_CONHECIMENTO"))
from historical_graph import Image
sys.path.insert(0,str(ROOT/"decompiler/16_AUTOMACAO"))
from evidence_checkpoint import digest
PIN=json.loads((ROOT/"decompiler/19_MSVBVM60_RESUME/prior-artifacts.json").read_text())
def need(ok,msg):
    if not ok: raise ValueError(msg)
def rows(p):
    with p.open(encoding="utf-8",newline="") as f: return list(csv.DictReader(f,delimiter="\t"))
def main():
    p=argparse.ArgumentParser()
    p.add_argument("folder",type=pathlib.Path); p.add_argument("rva"); p.add_argument("style")
    a=p.parse_args(); folder=a.folder
    source=ROOT/"decompiler/sorteio_original/MSVBVM60.DLL"
    need(digest(source)==PIN["source_sha256"],"source SHA")
    image=Image(source); r=rows(folder/"result.tsv")
    need(len(r)==1 and r[0]["rva"]==a.rva and r[0]["style"]==a.style,"result identity")
    r=r[0]; ins=rows(folder/"instructions.tsv")
    need(len(ins)==int(r["instructions"]) and bool(ins),"instruction count")
    seen=set()
    for x in ins:
        rva=int(x["rva"],16); raw=bytes.fromhex(x["bytes"])
        need(rva not in seen and bool(raw),"duplicate or empty instruction")
        need(image.read(image.base+rva,len(raw))==raw,"original bytes mismatch")
        seen.add(rva)
    need(int(a.rva,16) in seen,"entry not covered")
    expected="candidate" if a.style=="decompile" else "normalized_candidate"
    need(r["status"] in {expected,"unavailable"},"unexpected status")
    c=folder/(a.rva+".c")
    need((c.is_file() and c.stat().st_size>0)==(r["status"]==expected),"candidate mismatch")
    report={**r,"instruction_bytes_verified":len(ins),"source_sha256":PIN["source_sha256"],
        "project_sha256":PIN["project_sha256"],"historical_project_commit":PIN["commit"],
        "equivalence_certified":False,"full_snapshot_gate":"HOLD"}
    (folder/"validation.json").write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(report))
if __name__=="__main__": main()
