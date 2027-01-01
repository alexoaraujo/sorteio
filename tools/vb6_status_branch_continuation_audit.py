#!/usr/bin/env python3
"""AUD-861: correlate the status-branch target with its continuation calls."""
from __future__ import annotations
import argparse,json,re,sys
from pathlib import Path
LINE=re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
SLOT=re.compile(r"\[([a-z]{2,3})\+0x([0-9a-f]+)\]",re.I)
TARGET=re.compile(r"0x([0-9a-f]+)",re.I)
def parse(src):
 out=[]
 for raw in src.splitlines():
  m=LINE.match(raw)
  if m:out.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
 return out
def audit(src,source_slot=0x2b8,window=16):
 rows=parse(src); by_va={x["va"]:i for i,x in enumerate(rows)}; found=[]
 for i,row in enumerate(rows):
  sm=SLOT.search(row["operands"]) if row["mnemonic"]=="call" else None
  if not sm or int(sm.group(2),16)!=source_slot:continue
  tail=rows[i+1:i+25]; test_i=next((k for k,x in enumerate(tail) if x["mnemonic"]=="test" and re.match(r"eax\s*,\s*eax",x["operands"])),None)
  branch=None; target=None
  if test_i is not None:
   for x in tail[test_i+1:test_i+5]:
    if x["mnemonic"] in {"jge","jle","jg","jl","jns","js","je","jne","ja","jb","jae","jbe"}:
     branch=x;tm=TARGET.search(x["operands"]);target=int(tm.group(1),16) if tm else None;break
    if x["mnemonic"] not in {"fnclex","mov","movzx","movsx","push","pop","nop","lea"}:break
  continuation=[]
  if target in by_va:
   start=by_va[target];win=rows[start:start+window]
   for k,x in enumerate(win):
    cm=SLOT.search(x["operands"]) if x["mnemonic"]=="call" else None
    if cm:
     pushes=[{"va":f"{p['va']:08X}","operand":p["operands"],"instruction":p["raw"]} for p in win[:k] if p["mnemonic"]=="push"]
     continuation.append({"call_va":f"{x['va']:08X}","call_instruction":x["raw"],"vtable_register":cm.group(1).upper(),"slot_offset":f"0x{int(cm.group(2),16):X}","preceding_pushes_in_window":pushes})
  found.append({"source_call_va":f"{row['va']:08X}","source_slot":f"0x{source_slot:X}","status_branch":None if branch is None else {"va":f"{branch['va']:08X}","instruction":branch["raw"],"target":None if target is None else f"0x{target:X}"},"branch_target_instruction":None if target not in by_va else rows[by_va[target]]["raw"],"continuation_indirect_calls":continuation,"continuation_window":[] if target not in by_va else [x["raw"] for x in rows[by_va[target]:by_va[target]+window]]})
 return {"format":"AUD-861-status-branch-continuation-call-correlation-v1","status":"STATUS_BRANCH_CONTINUATION_CORRELATION_COMPLETED","instruction_count":len(rows),"source_slot":f"0x{source_slot:X}","source_callsite_count":len(found),"correlations":found,"limitations":["Linear address-based correlation only; branch reachability, exception edges, and control-flow joins are not proven.","A later indirect vtable call and its preceding PUSH values do not establish destructor, release, cleanup, or any other method semantics.","The slot offset is reported literally; interface identity, vtable width assumptions, signature, and parameter meaning are unresolved."]}
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument("--out-json",required=True,type=Path);p.add_argument("--slot",type=lambda x:int(x,0),default=0x2b8);a=p.parse_args()
 r=audit(sys.stdin.read(),a.slot);a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
 print(json.dumps({k:r[k] for k in ("status","instruction_count","source_slot","source_callsite_count")},indent=2))
 if not r["instruction_count"]:raise SystemExit("AUD-861 received no decoded instructions")
if __name__=="__main__":main()
