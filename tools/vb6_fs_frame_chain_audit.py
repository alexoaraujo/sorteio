#!/usr/bin/env python3
"""AUD-863: inventory FS-segment and EBP exception-frame slot references."""
from __future__ import annotations
import argparse,json,re,sys
from pathlib import Path
LINE=re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
FS=re.compile(r"\bfs\s*:\s*(0x[0-9a-f]+|\d+)",re.I)
EBP_SLOT=re.compile(r"(?:dword ptr )?\[ebp\s*([+-])\s*(0x[0-9a-f]+|\d+)\]",re.I)
def parse(src):
 out=[]
 for raw in src.splitlines():
  m=LINE.match(raw)
  if m:out.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
 return out
def audit(src,start,end,slot=-0x14):
 rows=[x for x in parse(src) if start<=x["va"]<end];events=[]
 for x in rows:
  fm=FS.search(x["operands"]);em=EBP_SLOT.search(x["operands"])
  if fm or (em and int(em.group(2),0)*(1 if em.group(1)=="+" else -1)==slot):
   events.append({"va":f"{x['va']:08X}","instruction":x["raw"],"fs_offset":None if not fm else f"0x{int(fm.group(1),0):X}","ebp_slot":None if not em else (int(em.group(2),0)*(1 if em.group(1)=="+" else -1))})
 return {"format":"AUD-863-fs-segment-frame-chain-reference-inventory-v1","status":"FS_FRAME_CHAIN_REFERENCE_INVENTORY_COMPLETED","instruction_count":len(rows),"range":{"start":f"0x{start:X}","end_exclusive":f"0x{end:X}"},"tracked_ebp_slot":slot,"event_count":len(events),"events":events,"limitations":["This is a syntactic inventory of FS-segment and selected EBP-slot references, not a full SEH-chain reconstruction.","No Windows runtime semantics, exception registration lifetime, handler identity, or reachability are inferred.","The tracked EBP slot is a candidate saved-frame slot from the prior frame audit; its meaning requires independent confirmation."]}
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument("--start",required=True,type=lambda x:int(x,0));p.add_argument("--end",required=True,type=lambda x:int(x,0));p.add_argument("--slot",type=lambda x:int(x,0),default=-0x14);p.add_argument("--out-json",required=True,type=Path);a=p.parse_args()
 if a.end<=a.start:raise SystemExit("end must be greater than start")
 r=audit(sys.stdin.read(),a.start,a.end,a.slot);a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
 print(json.dumps({k:r[k] for k in ("status","instruction_count","event_count","range")},indent=2))
 if not r["instruction_count"]:raise SystemExit("AUD-863 found no instructions in requested range")
if __name__=="__main__":main()
