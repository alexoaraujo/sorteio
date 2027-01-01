#!/usr/bin/env python3
"""AUD-856: conservative cross-register low-bit provenance correlation."""
from __future__ import annotations
import argparse, json, re
from pathlib import Path

LINE = re.compile(r"^\\s*([0-9a-fA-F]+):\\s+(?:(?:[0-9a-fA-F]{2}\\s+)+)([a-zA-Z][\\w.]*)\\s*(.*?)\\s*$")
REG = r"(?:eax|ebx|ecx|edx|esi|edi|ebp|esp)"

def parse(text):
    rows=[]
    for raw in text.splitlines():
        m=LINE.match(raw)
        if m:
            rows.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
    return rows

def audit(text, provenance_window=8, normalize_window=8, call_window=8):
    rows=parse(text); found=[]
    for i,row in enumerate(rows):
        cap=re.fullmatch(rf"({REG}),\\s*0x1",row["operands"])
        if row["mnemonic"]!="and" or not cap: continue
        capture_reg=cap.group(1)
        sources=[]
        # Accept only explicit register-to-register copies immediately preceding
        # capture. This is a local provenance hint, not whole-function data-flow.
        for j in range(max(0,i-provenance_window),i):
            x=rows[j]
            mv=re.fullmatch(rf"({REG}),\\s*({REG})",x["operands"]) if x["mnemonic"]=="mov" else None
            if mv and mv.group(1)==capture_reg:
                sources.append({"register":mv.group(2),"copy_va":f"{x['va']:08X}","copy_instruction":x["raw"]})
        targets=[{"register":capture_reg,"kind":"same_register"}]+[
            {"register":s["register"],"kind":"copied_source","copy_va":s["copy_va"],"copy_instruction":s["copy_instruction"]} for s in sources
        ]
        norm=None; norm_i=None; matched=None
        for j in range(i+1,min(len(rows),i+normalize_window+1)):
            x=rows[j]
            nm=re.fullmatch(rf"({REG}),\\s*0x(?:fffffffe|fe)",x["operands"]) if x["mnemonic"]=="and" else None
            if nm:
                for target in targets:
                    if nm.group(1)==target["register"]:
                        norm=x; norm_i=j; matched=target; break
            if norm is not None: break
        if norm is None: continue
        calls=[]
        for x in rows[norm_i+1:min(len(rows),norm_i+call_window+1)]:
            if x["mnemonic"]=="call": calls.append({"va":f"{x['va']:08X}","instruction":x["raw"]})
        found.append({"capture_va":f"{row['va']:08X}","capture_instruction":row["raw"],
          "capture_register":capture_reg.upper(),"normalization_va":f"{norm['va']:08X}",
          "normalization_instruction":norm["raw"],"normalization_register":matched["register"].upper(),
          "provenance":matched,"instructions_between":norm_i-i-1,"nearby_calls":calls,
          "classification":"CROSS_REGISTER_COPY_PROVENANCE_WITH_NEARBY_CALL" if calls else "CROSS_REGISTER_COPY_PROVENANCE_NO_NEARBY_CALL"})
    return {"format":"AUD-856-cross-register-low-bit-provenance-v1","status":"LOCAL_COPY_PROVENANCE_INVENTORY_COMPLETED",
      "instruction_count":len(rows),"candidate_count":len(found),
      "candidate_with_nearby_call_count":sum(bool(x["nearby_calls"]) for x in found),"candidates":found,
      "method":"Matches AND capture-register,1; an explicit MOV capture-register,source-register within the preceding provenance window; AND source-register,0xFFFFFFFE within the following normalization window; and optionally a nearby CALL.",
      "limitations":["Only direct register-to-register MOV copies are tracked; memory, stack, arithmetic, aliases through multiple copies, and SSA/CFG data-flow are not modeled.",
      "The MOV must occur in the bounded linear lookback window; intervening writes and control-flow reachability are not fully modeled.",
      "A nearby CALL does not prove that the normalized value is consumed by that call.",
      "This syntactic relation does not establish bit semantics, ownership, COM identity, member, signature, or ABI."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--disassembly",type=Path); ap.add_argument("--out-json",required=True,type=Path)
    ap.add_argument("--provenance-window",type=int,default=8); ap.add_argument("--normalize-window",type=int,default=8); ap.add_argument("--call-window",type=int,default=8)
    a=ap.parse_args(); import sys
    source=a.disassembly.read_text(encoding="utf-8",errors="replace") if a.disassembly else sys.stdin.read()
    report=audit(source,a.provenance_window,a.normalize_window,a.call_window)
    a.out_json.parent.mkdir(parents=True,exist_ok=True); a.out_json.write_text(json.dumps(report,indent=2)+"\\n",encoding="utf-8")
    print(json.dumps({k:report[k] for k in ("status","instruction_count","candidate_count","candidate_with_nearby_call_count")},indent=2))
    if not report["instruction_count"]: raise SystemExit("AUD-856 received no decoded instructions")
if __name__=="__main__": main()
