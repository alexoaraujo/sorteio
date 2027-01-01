#!/usr/bin/env python3
"""AUD-859: bounded stack/frame context around indirect vtable calls."""
from __future__ import annotations
import argparse, json, re, sys
from pathlib import Path
LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
CALL_SLOT = re.compile(r"\[([a-z]{2,3})\+0x([0-9a-f]+)\]", re.I)
FRAME_STORE = re.compile(r"\[(?:e|r)bp(?:\s*[+-]\s*0x[0-9a-f]+)?\]", re.I)
def parse(source):
    rows=[]
    for raw in source.splitlines():
        m=LINE.match(raw)
        if m: rows.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
    return rows
def audit(source, slot=0x2b8, before=12, after=8):
    rows=parse(source); contexts=[]
    for i,row in enumerate(rows):
        if row["mnemonic"]!="call": continue
        slot_match=CALL_SLOT.search(row["operands"])
        if not slot_match or int(slot_match.group(2),16)!=slot: continue
        lo=max(0,i-before); hi=min(len(rows),i+after+1)
        prior=rows[lo:i]
        pushes=[{"va":f"{x['va']:08X}","instruction":x["raw"],"operand":x["operands"]} for x in prior if x["mnemonic"]=="push"]
        frame_stores=[{"va":f"{x['va']:08X}","instruction":x["raw"]} for x in prior if x["mnemonic"]=="mov" and FRAME_STORE.search(x["operands"].split(",",1)[0])]
        receiver=slot_match.group(1).upper()
        receiver_loads=[{"va":f"{x['va']:08X}","instruction":x["raw"]} for x in prior if x["mnemonic"]=="mov" and re.search(rf"\b{receiver.lower()}\s*,\s*\[",x["operands"])]
        following=rows[i+1:hi]
        return_tests=[{"va":f"{x['va']:08X}","instruction":x["raw"]} for x in following if x["mnemonic"] in {"test","cmp","or","and"} and re.match(r"eax\b",x["operands"])]
        contexts.append({"call_va":f"{row['va']:08X}","call_instruction":row["raw"],"slot_offset":f"0x{slot:X}","receiver_register":receiver,"window_start_va":f"{rows[lo]['va']:08X}","window_end_va":f"{rows[hi-1]['va']:08X}","preceding_pushes":pushes,"frame_pointer_stores":frame_stores,"receiver_dereferences":receiver_loads,"post_call_eax_tests":return_tests,"context_instructions":[x["raw"] for x in rows[lo:hi]]})
    return {"format":"AUD-859-bounded-vtable-call-stack-frame-context-v1","status":"BOUNDED_CALL_STACK_FRAME_CONTEXT_COMPLETED","instruction_count":len(rows),"target_slot":f"0x{slot:X}","callsite_count":len(contexts),"callsites":contexts,"limitations":["Linear instruction window only; it is not a complete stack-frame or control-flow reconstruction.","PUSH identifies a stack value at that point, not the callee signature, parameter index, or semantic meaning.","Frame-pointer stores are reported syntactically; aliasing, ESP-relative layout, calling convention, and path-sensitive stack depth are not resolved.","The vtable slot and receiver register do not identify a COM interface or method without independent type-library or runtime evidence."]}
def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--disassembly",type=Path);p.add_argument("--out-json",required=True,type=Path);p.add_argument("--slot",type=lambda x:int(x,0),default=0x2b8);a=p.parse_args()
    source=a.disassembly.read_text(encoding="utf-8",errors="replace") if a.disassembly else sys.stdin.read()
    result=audit(source,a.slot);a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:result[k] for k in ("status","instruction_count","target_slot","callsite_count")},indent=2))
    if not result["instruction_count"]: raise SystemExit("AUD-859 received no decoded instructions")
if __name__=="__main__": main()
