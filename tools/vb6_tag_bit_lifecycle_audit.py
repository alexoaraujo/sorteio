#!/usr/bin/env python3
"""AUD-854: statically verify low-bit flag lifetime and post-call control-flow convergence."""
from __future__ import annotations
import argparse, json, re
from pathlib import Path

LINE=re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")

def parse(text):
    rows=[]
    for raw in text.splitlines():
        m=LINE.match(raw)
        if m: rows.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
    return rows

def audit(text):
    rows=parse(text); by={r["va"]:r for r in rows}
    specs={
      "capture_tag_bit":(0x4da98e,"and","eax,0x1"),
      "store_tag_bit":(0x4da991,"mov","dword ptr [ebp-0x4],eax"),
      "normalize_argument":(0x4da994,"and","esi,0xfffffffe"),
      "replace_argument_slot":(0x4da998,"mov","dword ptr [ebp+0x8],esi"),
      "call_target":(0x4da9a3,"call","dword ptr [edx+0x2b8]"),
      "test_call_result":(0x4da9a9,"test","eax,eax"),
      "conditional_branch":(0x4da9ad,"jge","0x4da9c1"),
      "error_helper":(0x4da9bb,"call","dword ptr ds:0x4010a8"),
      "join_clears_local":(0x4da9c1,"mov","dword ptr [ebp-0x4],0x0"),
      "reload_argument":(0x4da9c8,"mov","eax,dword ptr [ebp+0x8]"),
      "trailing_call":(0x4da9ce,"call","dword ptr [ecx+0x8]"),
    }
    checks={k:bool((r:=by.get(a)) and r["mnemonic"]==m and r["operands"]==o) for k,(a,m,o) in specs.items()}
    addresses=[a for a,_,_ in specs.values()]
    ordered=all(a in by for a in addresses) and addresses==sorted(addresses)
    # The conditional target is the local-clear instruction. The fall-through path
    # enters the recorded error reporting sequence and reaches the same address.
    branch_target=0x4da9c1
    error_path=[0x4da9af,0x4da9b4,0x4da9b9,0x4da9ba,0x4da9bb]
    error_path_present=all(a in by for a in error_path)
    result={
      "format":"AUD-854-tag-bit-lifecycle-control-flow-v1",
      "status":"CONTROL_FLOW_AND_FLAG_LIFECYCLE_CONFIRMED" if all(checks.values()) and ordered and error_path_present else "INCOMPLETE_OR_MISMATCHED_EVIDENCE",
      "checks":checks,"instruction_order_valid":ordered,"error_path_sequence_present":error_path_present,
      "flag_lifecycle":{
        "storage":"[EBP-0x4]",
        "initial_value":"low bit of incoming argument, captured as EAX = ESI & 1",
        "clear_instruction":"004DA9C1: mov DWORD PTR [EBP-0x4],0",
        "observed_lifecycle":"captured before argument normalization; explicitly zeroed at the conditional branch target shared by the nonnegative-result path and the fall-through error-reporting path",
        "semantic_interpretation":"unknown"
      },
      "control_flow":{
        "post_call_test":"004DA9A9: test EAX,EAX",
        "conditional_branch":"004DA9AD: jge 004DA9C1",
        "branch_target":"004DA9C1",
        "fallthrough_error_sequence":["004DA9AF push 0x2B8","004DA9B4 push 0x422B7C","004DA9B9 push ESI","004DA9BA push EAX","004DA9BB call DWORD PTR ds:0x4010A8"],
        "convergence":"both observed paths reach 004DA9C1 before reloading the normalized argument and making the trailing indirect call"
      },
      "limitations":[
        "This is a local instruction-window control-flow reconstruction, not a whole-program dataflow proof.",
        "The low-bit flag's semantic meaning and ownership protocol remain unresolved.",
        "The error helper at 0x4010A8 and descriptor at 0x422B7C are not semantically identified.",
        "No COM interface, vtable member name, signature, or ABI is inferred."
      ]
    }
    return result

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--disassembly",required=True,type=Path)
    ap.add_argument("--out-json",required=True,type=Path)
    a=ap.parse_args()
    report=audit(a.disassembly.read_text(encoding="utf-8",errors="replace"))
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({"status":report["status"],"checks_passed":sum(report["checks"].values()),"checks_total":len(report["checks"])},indent=2))
    if report["status"]!="CONTROL_FLOW_AND_FLAG_LIFECYCLE_CONFIRMED": raise SystemExit("AUD-854 evidence incomplete")
if __name__=="__main__": main()
