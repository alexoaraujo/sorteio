#!/usr/bin/env python3
"""AUD-862: bounded EBP frame and procedure epilogue inventory."""
from __future__ import annotations
import argparse,json,re,sys
from pathlib import Path
LINE=re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
FRAME=re.compile(r"\[(?:dword ptr )?\[?ebp\s*([+-])\s*(0x[0-9a-f]+|\d+)\]?\]",re.I)
def parse(src):
 out=[]
 for raw in src.splitlines():
  m=LINE.match(raw)
  if m:out.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
 return out
def audit(src,start,end):
 allrows=parse(src);rows=[x for x in allrows if start<=x["va"]<end]
 frame=[];stack=[]
 for x in rows:
  m=FRAME.search(x["operands"])
  if m:
   off=int(m.group(2),0)*(1 if m.group(1)=="+" else -1)
   frame.append({"va":f"{x['va']:08X}","offset":off,"kind":"argument_or_incoming_slot" if off>0 else "local_or_saved_slot","instruction":x["raw"]})
  if x["mnemonic"] in {"push","pop"}:
   stack.append({"va":f"{x['va']:08X}","operation":x["mnemonic"],"operand":x["operands"],"instruction":x["raw"]})
 rets=[{"va":f"{x['va']:08X}","instruction":x["raw"],"cleanup_bytes":int(x["operands"],0) if x["operands"] else 0} for x in rows if x["mnemonic"]=="ret"]
 return {"format":"AUD-862-ebp-frame-epilogue-inventory-v1","status":"EBP_FRAME_EPILOGUE_INVENTORY_COMPLETED","instruction_count":len(rows),"range":{"start":f"0x{start:X}","end_exclusive":f"0x{end:X}"},"frame_pointer_references":frame,"push_pop_sequence":stack,"returns":rets,"limitations":["Address-bounded linear listing; range boundaries must be independently established.","Positive EBP offsets are incoming-frame references, not proof of source-level parameter names or types.","Negative EBP offsets may be locals, saved registers, or compiler temporaries; no lifetime/type inference is performed.","RET immediate is reported as encoded stack-cleanup byte count; no source-level calling convention or parameter signature is inferred."]}
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument("--start",required=True,type=lambda x:int(x,0));p.add_argument("--end",required=True,type=lambda x:int(x,0));p.add_argument("--out-json",required=True,type=Path);a=p.parse_args()
 if a.end<=a.start:raise SystemExit("end must be greater than start")
 r=audit(sys.stdin.read(),a.start,a.end);a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
 print(json.dumps({k:r[k] for k in ("status","instruction_count","range")},indent=2))
 if not r["instruction_count"]:raise SystemExit("AUD-862 found no instructions in requested range")
if __name__=="__main__":main()
