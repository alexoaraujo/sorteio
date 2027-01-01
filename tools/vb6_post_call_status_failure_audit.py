#!/usr/bin/env python3
"""AUD-860: bounded post-vtable-call status and failure-path argument audit."""
from __future__ import annotations
import argparse, json, re, sys
from pathlib import Path
LINE=re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
SLOT=re.compile(r"\[([a-z]{2,3})\+0x([0-9a-f]+)\]",re.I)
BRANCH=re.compile(r"(?:0x)?([0-9a-f]+)",re.I)
SAFE_FLAGS={"fnclex","mov","movzx","movsx","push","pop","nop","lea"}
CONDITIONAL={"jge","jle","jg","jl","jns","js","je","jne","ja","jb","jae","jbe"}
def parse(src):
 out=[]
 for raw in src.splitlines():
  m=LINE.match(raw)
  if m: out.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
 return out
def audit(src,slot=0x2b8,lookahead=24):
 rows=parse(src); found=[]
 for i,row in enumerate(rows):
  sm=SLOT.search(row["operands"]) if row["mnemonic"]=="call" else None
  if not sm or int(sm.group(2),16)!=slot: continue
  tail=rows[i+1:min(len(rows),i+1+lookahead)]
  test_index=next((k for k,x in enumerate(tail) if x["mnemonic"]=="test" and re.match(r"eax\s*,\s*eax",x["operands"])),None)
  branch=None; branch_index=None
  if test_index is not None:
   for k in range(test_index+1,min(len(tail),test_index+5)):
    x=tail[k]
    if x["mnemonic"] in CONDITIONAL:
     branch=x;branch_index=k;break
    if x["mnemonic"] not in SAFE_FLAGS: break
  error_ops=[]
  if branch_index is not None:
   for x in tail[branch_index+1:]:
    if x["mnemonic"]=="call":
     error_ops.append({"kind":"call","va":f"{x['va']:08X}","instruction":x["raw"]})
     break
    if x["mnemonic"] in {"push","pushw","pushd"}:
     error_ops.append({"kind":"push","va":f"{x['va']:08X}","operand":x["operands"],"instruction":x["raw"]})
  interpretation="No supported EAX sign-test/conditional-branch pair found."
  if branch and branch["mnemonic"]=="jge":
   interpretation="TEST EAX,EAX followed by JGE branches when EAX is nonnegative; fall-through is the negative-result path, assuming intervening instructions preserve EFLAGS."
  elif branch:
   interpretation=f"Observed {branch['mnemonic'].upper()} after TEST EAX,EAX; inspect the exact condition before assigning success/failure semantics."
  found.append({"call_va":f"{row['va']:08X}","call_instruction":row["raw"],"status_test":None if test_index is None else {"va":f"{tail[test_index]['va']:08X}","instruction":tail[test_index]["raw"]},"conditional_branch":None if branch is None else {"va":f"{branch['va']:08X}","instruction":branch["raw"],"target":branch["operands"]},"branch_interpretation":interpretation,"fallthrough_operations_after_branch":error_ops,"post_call_window":[x["raw"] for x in tail]})
 return {"format":"AUD-860-post-vtable-call-status-failure-path-v1","status":"POST_CALL_STATUS_FAILURE_PATH_AUDIT_COMPLETED","instruction_count":len(rows),"target_slot":f"0x{slot:X}","callsite_count":len(found),"callsites":found,"limitations":["Linear bounded disassembly only; branch reachability and control-flow joins are not proven.","EAX is treated as a signed status only when the observed TEST/Jcc sequence supports that reading; no API or HRESULT identity is inferred.","PUSH operands are raw stack-passed values; formal parameter order, callee signature, and helper identity remain unknown.","Flag-preservation is recognized only for the explicit instruction allowlist."]}
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument("--out-json",required=True,type=Path);p.add_argument("--slot",type=lambda x:int(x,0),default=0x2b8);a=p.parse_args()
 r=audit(sys.stdin.read(),a.slot);a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
 print(json.dumps({k:r[k] for k in ("status","instruction_count","target_slot","callsite_count")},indent=2))
 if not r["instruction_count"]: raise SystemExit("AUD-860 received no decoded instructions")
if __name__=="__main__":main()
