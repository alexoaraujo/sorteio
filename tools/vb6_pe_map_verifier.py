#!/usr/bin/env python3
"""Verify DE_CALL_GRAPH callsite bytes and encoded targets against PE_MAP files."""
from __future__ import annotations
import argparse,csv,json,re
from collections import Counter
from pathlib import Path

LINE=re.compile(r"^([0-9A-Fa-f]{8})\s+([0-9A-Fa-f]+)\s+(\d+)\s+(.+?)(?:\s+\?)?$")

def load_maps(directory:Path):
    index={}
    for path in sorted(directory.glob("PE_MAP_*.txt")):
        for line_no,line in enumerate(path.read_text(encoding="utf-8-sig",errors="replace").splitlines(),1):
            m=LINE.match(line.strip())
            if m:
                va=m.group(1).upper()
                index[va]={"bytes":m.group(2).upper(),"line":line_no,"map":path.name,"mnemonic":m.group(4).strip()}
    return index

def verify(edges,index):
    rows=[]
    for e in edges:
        va=(e.get("call_va") or "").strip().upper()
        actual=index.get(va)
        expected=(e.get("instruction_hex") or "").strip().upper()
        kind=(e.get("kind") or "").strip()
        checks={"map_entry":bool(actual),"bytes_match":False,"rel32_target_match":None,
                "me_slot_call_group_match":None,"slot_match":None}
        if actual:
            checks["bytes_match"]=actual["bytes"]==expected
        if actual and kind=="rel32":
            b=actual["bytes"]
            if len(b)>=10 and b[:2] in ("E8","E9"):
                disp=int.from_bytes(bytes.fromhex(b[2:10]),"little",signed=True)
                computed=(int(va,16)+5+disp)&0xffffffff
                checks["rel32_target_match"]=computed==int(e["target_va"],16)
            else: checks["rel32_target_match"]=False
        if actual and kind=="me_slot":
            b=actual["bytes"]
            if len(b)>=12 and b[:2]=="FF":
                modrm=int(b[2:4],16)
                checks["me_slot_call_group_match"]=((modrm>>3)&7)==2
                encoded_slot=int.from_bytes(bytes.fromhex(b[4:12]),"little")
                checks["slot_match"]=encoded_slot==int(e["slot"],16)
            else:
                checks["me_slot_call_group_match"]=False; checks["slot_match"]=False
        passed=checks["map_entry"] and checks["bytes_match"]
        if kind=="rel32": passed=passed and checks["rel32_target_match"] is True
        if kind=="me_slot": passed=passed and checks["me_slot_call_group_match"] is True and checks["slot_match"] is True
        rows.append({"kind":kind,"procedure_va":e.get("procedure_va",""),"call_va":va,
            "target_va":e.get("target_va",""),"slot":e.get("slot",""),
            "instruction_hex_expected":expected,"instruction_hex_map":actual["bytes"] if actual else "",
            "map_file":actual["map"] if actual else e.get("map",""),
            "map_line":actual["line"] if actual else None,"checks":checks,
            "status":"PASS" if passed else "PENDING"})
    counts=Counter((r["kind"],r["status"]) for r in rows)
    return {"format":"de-callgraph-pe-map-verification","statistics":{
        "edges":len(rows),"by_kind_status":{"|".join(k):v for k,v in counts.items()},
        "passed":sum(r["status"]=="PASS" for r in rows),
        "pending":sum(r["status"]!="PASS" for r in rows)},
        "rows":rows,"limitations":[
            "Map entries are static disassembly evidence, not runtime execution.",
            "A passing rel32 verifies bytes and encoded relative destination only.",
            "A passing me_slot verifies FF /2 encoding and slot displacement, not receiver identity or COM dispatch.",
            "Map text is accepted as evidence as supplied; it is not independently re-disassembled here."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("callgraph_csv",type=Path);ap.add_argument("map_directory",type=Path)
    ap.add_argument("--out",type=Path,default=Path("pe-map-verification"));a=ap.parse_args()
    with a.callgraph_csv.open(encoding="utf-8-sig",newline="") as f: edges=list(csv.DictReader(f))
    result=verify(edges,load_maps(a.map_directory));a.out.mkdir(parents=True,exist_ok=True)
    (a.out/"verification.json").write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(result["statistics"],ensure_ascii=False))

if __name__=="__main__":main()
