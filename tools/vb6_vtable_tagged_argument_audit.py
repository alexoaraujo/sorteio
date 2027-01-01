#!/usr/bin/env python3
"""AUD-853: trace tagged first-argument normalization and adjacent indirect calls."""
from __future__ import annotations
import argparse, json, re
from pathlib import Path

LINE=re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")

def parse(text):
    out=[]
    for raw in text.splitlines():
        m=LINE.match(raw)
        if m: out.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
    return out

def audit(text):
    rows=parse(text); by={x["va"]:x for x in rows}
    specs={
      "load_original_argument":(0x4da989,"mov","esi,dword ptr [ebp+0x8]"),
      "copy_argument_to_eax":(0x4da98c,"mov","eax,esi"),
      "extract_low_bit":(0x4da98e,"and","eax,0x1"),
      "save_low_bit":(0x4da991,"mov","dword ptr [ebp-0x4],eax"),
      "clear_low_bit_from_esi":(0x4da994,"and","esi,0xfffffffe"),
      "push_normalized_pointer":(0x4da997,"push","esi"),
      "replace_stack_argument":(0x4da998,"mov","dword ptr [ebp+0x8],esi"),
      "pre_call_vtable_load":(0x4da99b,"mov","ecx,dword ptr [esi]"),
      "pre_call_slot_0x4":(0x4da99d,"call","dword ptr [ecx+0x4]"),
      "target_receiver_load":(0x4da9a0,"mov","edx,dword ptr [esi]"),
      "target_call":(0x4da9a3,"call","dword ptr [edx+0x2b8]"),
      "post_call_status_test":(0x4da9a9,"test","eax,eax"),
      "error_branch":(0x4da9ad,"jge","0x4da9c1"),
      "error_push_offset":(0x4da9af,"push","0x2b8"),
      "error_push_descriptor":(0x4da9b4,"push","0x422b7c"),
      "error_push_receiver":(0x4da9b9,"push","esi"),
      "error_push_result":(0x4da9ba,"push","eax"),
      "error_helper_call":(0x4da9bb,"call","dword ptr ds:0x4010a8"),
      "clear_saved_flag":(0x4da9c1,"mov","dword ptr [ebp-0x4],0x0"),
      "reload_normalized_argument":(0x4da9c8,"mov","eax,dword ptr [ebp+0x8]"),
      "push_for_trailing_call":(0x4da9cb,"push","eax"),
      "trailing_vtable_load":(0x4da9cc,"mov","ecx,dword ptr [eax]"),
      "trailing_slot_0x8":(0x4da9ce,"call","dword ptr [ecx+0x8]"),
    }
    checks={name:bool((row:=by.get(addr)) and row["mnemonic"]==mn and row["operands"]==op) for name,(addr,mn,op) in specs.items()}
    order=all(addr in by for addr,_,_ in specs.values())
    return {
      "format":"AUD-853-tagged-argument-and-adjacent-vtable-calls-v1",
      "status":"INSTRUCTION_SEQUENCE_CONFIRMED" if all(checks.values()) and order else "INCOMPLETE_OR_MISMATCHED_EVIDENCE",
      "checks":checks,"instruction_addresses_present":order,
      "argument_transform":{
        "incoming":"[EBP+0x8] -> ESI",
        "low_bit_capture":"EAX = ESI & 1; saved at [EBP-0x4]",
        "normalization":"ESI = ESI & 0xFFFFFFFE",
        "stack_slot_update":"[EBP+0x8] = normalized ESI",
        "meaning":"A low-bit tag is extracted and cleared from the argument value; the exact semantic meaning of that bit is unresolved."
      },
      "adjacent_indirect_calls":[
        {"va":"004DA99D","vtable_offset":"0x4","base_register":"ECX","base_origin":"[ESI]","position":"before target call"},
        {"va":"004DA9A3","vtable_offset":"0x2B8","base_register":"EDX","base_origin":"[ESI]","position":"target call"},
        {"va":"004DA9CE","vtable_offset":"0x8","base_register":"ECX","base_origin":"[EAX] where EAX was reloaded from [EBP+0x8]","position":"after target call"}
      ],
      "error_path":{
        "branch":"jge 0x4da9c1",
        "observed_pushes":["0x2B8","0x422B7C","ESI","EAX"],
        "helper_call":"call DWORD PTR ds:0x4010a8"
      },
      "limitations":[
        "The low-bit tag's semantic meaning is not inferred.",
        "The vtable offsets 0x4 and 0x8 are recorded structurally; no AddRef, Release, QueryInterface, or other member names are assigned.",
        "The indirect call at 0x2B8 remains unresolved as to interface, member name, signature, and ABI.",
        "The error helper and descriptor address are observed operands only; no helper semantics are inferred."
      ]
    }

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--disassembly",required=True,type=Path)
    ap.add_argument("--out-json",required=True,type=Path)
    a=ap.parse_args(); report=audit(a.disassembly.read_text(encoding="utf-8",errors="replace"))
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({"status":report["status"],"checks_passed":sum(report["checks"].values()),"checks_total":len(report["checks"])},indent=2))
    if report["status"]!="INSTRUCTION_SEQUENCE_CONFIRMED": raise SystemExit("AUD-853 instruction sequence incomplete")
if __name__=="__main__": main()
