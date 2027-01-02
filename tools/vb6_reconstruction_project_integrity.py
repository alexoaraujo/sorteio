#!/usr/bin/env python3
"""AUD-948: inventory and validate the partial VB6 reconstruction project files."""
from __future__ import annotations
import argparse,csv,hashlib,json,re
from pathlib import Path

REF_LINE=re.compile(r"^(Form|Class|Module)=\s*(.+?)\s*$",re.I)

def parse_vbp(vbp:Path,root:Path)->dict:
    local=[];external=[];missing=[];objects=[];references=[]
    for line in vbp.read_text(encoding="cp1252",errors="replace").splitlines():
        m=REF_LINE.match(line.strip())
        if m:
            kind,raw=m.group(1),m.group(2).strip().strip('"')
            symbol=None
            if kind.lower() in ("class","module") and ";" in raw:
                symbol,raw=(part.strip() for part in raw.split(";",1))
            rel=raw.replace("\\","/")
            candidate=(root/rel).resolve()
            if rel.startswith("../") or Path(rel).is_absolute():
                external.append({"kind":kind,"reference":raw,"symbol":symbol,"resolved_exists":candidate.exists()})
            elif candidate.exists():
                local.append({"kind":kind,"reference":raw,"symbol":symbol,"exists":True})
            else:
                missing.append({"kind":kind,"reference":raw,"symbol":symbol})
        elif line.strip().lower().startswith("object="):
            objects.append(line.strip().split("=",1)[1])
        elif line.strip().lower().startswith("reference="):
            references.append(line.strip().split("=",1)[1])
    return {"project":vbp.name,"local_references":local,"external_references":external,
            "missing_local_references":missing,"object_dependencies":objects,"typelib_references":references,
            "reference_integrity":"LOCAL_REFERENCES_COMPLETE" if not missing else "MISSING_LOCAL_REFERENCES"}

def inventory(root:Path)->dict:
    root=root.resolve()
    projects=[parse_vbp(p,root) for p in sorted(root.glob("*.vbp"))]
    artifacts=[]
    for p in sorted(root.iterdir()):
        if not p.is_file() or p.suffix.lower()==".vbw":continue
        raw=p.read_bytes()
        item={"path":p.name,"size_bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),"extension":p.suffix.lower()}
        if p.suffix.lower()==".frm":
            text=raw.decode("cp1252",errors="replace")
            item["loc_label_count"]=len(re.findall(r"\bloc_[0-9A-Fa-f]{8}\s*:",text))
            item["unknown_vtable_call_count"]=len(re.findall(r"Unknown_VTable_Call\s*\[",text,re.I))
            item["artifact_class"]="decompiled_listing" if item["loc_label_count"] or item["unknown_vtable_call_count"] else "form_source_or_skeleton_unverified"
        artifacts.append(item)
    minimal=next((p for p in projects if p["project"].lower()=="sorteioreconstrucao.vbp"),None)
    historical=next((p for p in projects if p["project"].lower()=="project1.vbp"),None)
    return {"format":"AUD-948-vb6-reconstruction-project-integrity-v1",
      "status":"PARTIAL_RECONSTRUCTION_PROJECT_INVENTORIED",
      "root":root.as_posix(),"projects":projects,"artifact_count":len(artifacts),"artifacts":artifacts,
      "assessment":{"minimal_project":minimal,"historical_project_snapshot":historical,
        "minimal_project_local_dependencies_complete":bool(minimal and minimal["reference_integrity"]=="LOCAL_REFERENCES_COMPLETE"),
        "historical_project_has_external_forms":bool(historical and historical["external_references"]),
        "vb6_compile_performed":False,
        "interpretation":"The minimal VBP has complete local source references, but this is not a VB6 compile result. Project1.vbp is preserved as a historical project snapshot with external form paths and ActiveX dependencies. Decompiled FRM listings are evidence artifacts, not automatically compile-ready source."}}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--root",type=Path,required=True);ap.add_argument("--out-json",type=Path,required=True);ap.add_argument("--out-csv",type=Path,required=True)
    a=ap.parse_args();r=inventory(a.root)
    a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
    with a.out_csv.open("w",encoding="utf-8",newline="") as f:
        w=csv.writer(f);w.writerow(["path","extension","size_bytes","sha256","artifact_class","loc_label_count","unknown_vtable_call_count"])
        for x in r["artifacts"]:w.writerow([x["path"],x["extension"],x["size_bytes"],x["sha256"],x.get("artifact_class",""),x.get("loc_label_count",""),x.get("unknown_vtable_call_count","")])
    print(json.dumps({"status":r["status"],"artifact_count":r["artifact_count"],"projects":r["projects"],"assessment":r["assessment"]},indent=2))
if __name__=="__main__":main()
