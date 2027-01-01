#!/usr/bin/env python3
"""AUD-857: bounded register def-use validation for tagged low-bit patterns."""
from __future__ import annotations
import argparse, json, re, sys
from pathlib import Path

LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
REG = r"(?:eax|ebx|ecx|edx|esi|edi|ebp|esp)"
NO_DEST_WRITE = {"cmp","test","push","call","jmp","je","jne","jz","jnz","ja","jae","jb","jbe","jg","jge","jl","jle","jo","jno","js","jns","jp","jnp","nop","ret","retn","leave","cld","std","clc","stc","cmc","fnclex"}
def parse(text):
    out=[]
    for raw in text.splitlines():
        m=LINE.match(raw)
        if m: out.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
    return out
def destination_register(row):
    if row["mnemonic"] in NO_DEST_WRITE: return None
    first=row["operands"].split(",",1)[0].strip()
    m=re.fullmatch(REG,first)
    return m.group(0) if m else None
def audit(text, lookback=8, forward=8, call_window=8):
    rows=parse(text); candidates=[]; rejected=[]
    for i,caprow in enumerate(rows):
        cap=re.fullmatch(rf"({REG}),\s*0x1",caprow["operands"])
        if caprow["mnemonic"]!="and" or not cap: continue
        capreg=cap.group(1)
        copies=[]
        for j in range(max(0,i-lookback),i):
            m=re.fullmatch(rf"({REG}),\s*({REG})",rows[j]["operands"]) if rows[j]["mnemonic"]=="mov" else None
            if m and m.group(1)==capreg: copies.append((j,m.group(2)))
        if not copies: continue
        matched=None
        for j,source in reversed(copies):
            # Any intervening destination write invalidates the copy or the source value.
            clobber=next((k for k in range(j+1,i) if destination_register(rows[k]) in {capreg,source}),None)
            if clobber is None:
                matched=(j,source); break
        if matched is None:
            rejected.append({"capture_va":f"{caprow['va']:08X}","reason":"source_or_capture_register_clobbered_before_capture"})
            continue
        copy_i,source=matched
        norm_i=None
        for k in range(i+1,min(len(rows),i+forward+1)):
            m=re.fullmatch(rf"({REG}),\s*0x(?:fffffffe|fe)",rows[k]["operands"]) if rows[k]["mnemonic"]=="and" else None
            if m and m.group(1)==source:
                # A write to the source between extraction and normalization breaks provenance.
                if any(destination_register(rows[q])==source for q in range(i+1,k)):
                    break
                norm_i=k; break
            if destination_register(rows[k])==source: break
        if norm_i is None:
            rejected.append({"capture_va":f"{caprow['va']:08X}","reason":"no_unclobbered_source_normalization"})
            continue
        calls=[{"va":f"{rows[q]['va']:08X}","instruction":rows[q]["raw"]} for q in range(norm_i+1,min(len(rows),norm_i+call_window+1)) if rows[q]["mnemonic"]=="call"]
        candidates.append({"copy_va":f"{rows[copy_i]['va']:08X}","copy_instruction":rows[copy_i]["raw"],"capture_va":f"{caprow['va']:08X}","capture_instruction":caprow["raw"],"capture_register":capreg.upper(),"source_register":source.upper(),"normalization_va":f"{rows[norm_i]['va']:08X}","normalization_instruction":rows[norm_i]["raw"],"instructions_copy_to_capture":i-copy_i-1,"instructions_capture_to_normalization":norm_i-i-1,"nearby_calls":calls,"classification":"BOUNDED_DEF_USE_WITH_NEARBY_CALL" if calls else "BOUNDED_DEF_USE_NO_NEARBY_CALL"})
    return {"format":"AUD-857-bounded-register-def-use-v1","status":"BOUNDED_REGISTER_DEF_USE_INVENTORY_COMPLETED","instruction_count":len(rows),"candidate_count":len(candidates),"candidate_with_nearby_call_count":sum(bool(x["nearby_calls"]) for x in candidates),"rejected_count":len(rejected),"candidates":candidates,"rejected":rejected,"method":"Tracks explicit MOV capture,source; AND capture,1; and AND source,0xfffffffe in a bounded linear window, rejecting intervening destination-register writes to either tracked register.","limitations":["Linear instruction order only; no CFG, branch feasibility, stack or memory alias analysis.","Destination-write recognition is conservative but incomplete for implicit writes, partial registers, string instructions and unusual opcodes.","Nearby CALL does not prove argument consumption or semantic meaning.","Does not identify COM interface, member, signature, ownership or ABI."]}
def main():
    ap=argparse.ArgumentParser(description=__doc__); ap.add_argument("--disassembly",type=Path); ap.add_argument("--out-json",required=True,type=Path); ap.add_argument("--lookback",type=int,default=8); ap.add_argument("--forward",type=int,default=8); ap.add_argument("--call-window",type=int,default=8); a=ap.parse_args()
    src=a.disassembly.read_text(encoding="utf-8",errors="replace") if a.disassembly else sys.stdin.read()
    r=audit(src,a.lookback,a.forward,a.call_window); a.out_json.parent.mkdir(parents=True,exist_ok=True); a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:r[k] for k in ("status","instruction_count","candidate_count","candidate_with_nearby_call_count","rejected_count")},indent=2))
    if not r["instruction_count"]: raise SystemExit("AUD-857 received no decoded instructions")
if __name__=="__main__": main()
