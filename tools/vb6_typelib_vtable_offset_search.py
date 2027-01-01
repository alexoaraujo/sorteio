#!/usr/bin/env python3
"""Search exported TypeLib member/vtblpos inventories for one native vtable byte offset."""
from __future__ import annotations
import argparse,csv,json
from pathlib import Path

def norm(value):
    s=(value or "").strip().lower()
    if not s:return None
    try:return int(s,0)
    except ValueError:
        try:return int(s,16)
        except ValueError:return None

def build(inputs,target_offset):
    target=int(str(target_offset).lower().replace("0x",""),16)
    sources=[]; total=0; matches=[]
    for path in inputs:
        with Path(path).open(newline="",encoding="utf-8-sig") as f:
            reader=csv.DictReader(f); count=0; source_matches=[]
            for row in reader:
                count+=1
                for field in ("vtable_offset","vtblpos_hex"):
                    if field in row and norm(row.get(field))==target:
                        source_matches.append({"source":str(path),"field":field,
                            "binary_name":row.get("binary_name") or row.get("source",""),
                            "typeinfo":row.get("typeinfo",""),"member":row.get("member",""),
                            "iid":row.get("iid",""),"value":row.get(field)})
            total+=count; matches.extend(source_matches)
            sources.append({"path":str(path),"row_count":count,"matching_rows":len(source_matches)})
    return {"format":"vb6-aud-849-typelib-vtable-offset-search-v1","target_offset":f"0x{target:X}",
        "source_count":len(sources),"total_rows_examined":total,"matching_row_count":len(matches),
        "matches":matches,"sources":sources,
        "conclusion":"NO_MATCH_IN_SCANNED_TYPELIB_CORPUS" if not matches else "OFFSET_PRESENT_IN_SCANNED_TYPELIB_CORPUS",
        "limitations":["A negative corpus search does not prove that the runtime interface or vtable does not exist.",
            "The TypeLib corpus is limited to binaries and resources successfully extracted and parsed by this repository pipeline.",
            "The offset does not independently identify a COM member name or interface IID."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument("--input",action="append",required=True,type=Path)
    ap.add_argument("--target-offset",required=True);ap.add_argument("--out",required=True,type=Path);a=ap.parse_args()
    report=build(a.input,a.target_offset);a.out.parent.mkdir(parents=True,exist_ok=True)
    a.out.write_text(json.dumps(report,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:report[k] for k in ("target_offset","total_rows_examined","matching_row_count","conclusion")},indent=2))
if __name__=="__main__":main()
