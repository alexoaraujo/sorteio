#!/usr/bin/env python3
"""Read-only Git object inventory, no checkout, no component execution."""
import argparse, hashlib, json, struct, subprocess
from pathlib import Path
NAMES = ["MSDERUN.DLL","MSVBVM60.DLL","MSADO15.DLL","ctrlCartela15.ocx","ctrlPainel.ocx","ssdw3bo.ocx","ssa3d30.ocx","todg6.ocx","tidate6.ocx"]
BASE = "167abba4c0fbed69460d857f6fea4c555a10261f"
def main():
    p=argparse.ArgumentParser()
    p.add_argument("--repo",type=Path,required=True)
    p.add_argument("--ref",default=BASE)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--history",action="store_true")
    p.add_argument("--dry-run",action="store_true")
    a=p.parse_args()
    repo=a.repo.resolve(); output=a.output.resolve()
    if output.is_relative_to(repo) or repo.is_relative_to(output):p.error("output must be outside repository")
    def git(*args):return subprocess.check_output(["git","-C",str(repo),*args],stdin=subprocess.DEVNULL)
    ref=git("rev-parse","--verify",a.ref+"^{commit}").decode().strip()
    refs=git("rev-list",ref).decode().splitlines() if a.history else [ref]
    lookup={n.casefold():n for n in NAMES};seen=set();rows=[]
    for c in refs:
        for line in git("ls-tree","-rz",c).split(b"\0"):
            if not line:continue
            meta,path=line.split(b"\t",1);mode,kind,blob=meta.decode().split()
            path=path.decode("utf-8","replace");name=path.rsplit("/",1)[-1]
            if name.casefold() not in lookup or kind!="blob" or mode not in ("100644","100755"):continue
            if (name.casefold(),blob) in seen:continue
            seen.add((name.casefold(),blob));row={"name":name,"path":path,"commit":c,"git_blob":blob}
            if not a.dry_run:
                b=git("cat-file","blob",blob);row.update(size=len(b),hashes={n:hashlib.new(n,b).hexdigest() for n in ("sha256","sha512","sha1","md5")})
                actual=hashlib.sha1(("blob "+str(len(b))+"\0").encode()+b).hexdigest()
                row["git_blob_match"]=actual==blob
                try:
                    offset=struct.unpack_from("<I",b,60)[0]
                    if b[:2]!=b"MZ" or b[offset:offset+4]!=b"PE\0\0":raise ValueError("not PE")
                    machine,sections=struct.unpack_from("<HH",b,offset+4);o=offset+24;magic=struct.unpack_from("<H",b,o)[0]
                    if magic not in (0x10b,0x20b):raise ValueError("bad optional magic")
                    row.update(machine=hex(machine),sections=sections,format="PE32" if magic==0x10b else "PE32+",entry_rva=struct.unpack_from("<I",b,o+16)[0],image_base=struct.unpack_from("<I" if magic==0x10b else "<Q",b,o+(28 if magic==0x10b else 24))[0],status="CONFIRMED" if row["git_blob_match"] else "FAILED")
                except (ValueError,struct.error) as e:row.update(status="PARTIAL",error=str(e))
            rows.append(row)
    missing=[n for n in NAMES if n.casefold() not in {x["name"].casefold() for x in rows}]
    result={"ref":ref,"history":a.history,"dry_run":a.dry_run,"missing":missing,"executed_binaries":0,"components":rows}
    if a.dry_run:print(json.dumps(result,indent=2));return 0
    output.parent.mkdir(parents=True,exist_ok=True)
    with output.open("x",encoding="utf-8") as f:json.dump(result,f,indent=2);f.write("\n")
    return 2 if missing or any(x["status"]!="CONFIRMED" for x in rows) else 0
if __name__=="__main__":raise SystemExit(main())
