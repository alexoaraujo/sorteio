#!/usr/bin/env python3
"""AUD-855: inventory native low-bit extraction/clearing patterns near calls."""
from __future__ import annotations
import argparse, csv, json, re
from pathlib import Path

LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
REG = r"(?:eax|ebx|ecx|edx|esi|edi|ebp|esp)"

def parse(text):
    rows=[]
    for raw in text.splitlines():
        m=LINE.match(raw)
        if m:
            rows.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),
                         "operands":m.group(3).strip().lower(),"raw":raw.strip()})
    return rows

def audit(text, normalize_window=8, call_window=8):
    rows=parse(text); found=[]
    for i,row in enumerate(rows):
        m=re.fullmatch(rf"({REG}),\s*0x1",row["operands"])
        if row["mnemonic"]!="and" or not m: continue
        reg=m.group(1)
        norm=None
        for j in range(i+1,min(len(rows),i+normalize_window+1)):
            x=rows[j]
            if x["mnemonic"]=="and" and x["operands"] in (f"{reg},0xfffffffe",f"{reg},0xfffffffe".replace("0xfffffffe","0xfffffffe")):
                norm=x; norm_i=j; break
            if x["mnemonic"]=="and" and re.fullmatch(rf"{REG},\s*0x(?:fffffffe|fe)",x["operands"]) and x["operands"].split(",")[0].strip()!=reg:
                continue
        if norm is None: continue
        calls=[]
        for x in rows[norm_i+1:min(len(rows),norm_i+call_window+1)]:
            if x["mnemonic"]=="call": calls.append({"va":f"{x['va']:08X}","instruction":x["raw"]})
        found.append({
            "capture_va":f"{row['va']:08X}","capture_instruction":row["raw"],
            "register":reg.upper(),"normalization_va":f"{norm['va']:08X}",
            "normalization_instruction":norm["raw"],
            "instructions_between":norm_i-i-1,"nearby_calls":calls,
            "classification":"LOW_BIT_EXTRACT_CLEAR_WITH_NEARBY_CALL" if calls else "LOW_BIT_EXTRACT_CLEAR_NO_NEARBY_CALL"
        })
    return {
      "format":"AUD-855-low-bit-pattern-correlation-v1",
      "status":"PATTERN_INVENTORY_COMPLETED",
      "instruction_count":len(rows),
      "candidate_count":len(found),
      "candidate_with_nearby_call_count":sum(bool(x["nearby_calls"]) for x in found),
      "target_procedure_reference":{"procedure":"cmdImprimir_Click","capture_va":"004DA98E","normalization_va":"004DA994","call_va":"004DA9A3"},
      "candidates":found,
      "interpretation":"The inventory correlates syntactic low-bit extraction and clearing in the same register with nearby call instructions. Similarity is structural only; it does not establish common semantics, object ownership, or a shared runtime protocol.",
      "limitations":[
        "The scan is over objdump's linear disassembly of the PE .text section; embedded data or unreachable bytes may decode as instructions.",
        "Register equality and instruction proximity are heuristic correlation, not data-flow or control-flow proof.",
        "Only AND reg,1 followed by AND same-reg,0xFFFFFFFE is inventoried; other encodings and compiler idioms may be missed.",
        "A nearby call does not prove that the call consumes the normalized value.",
        "The bit's semantic meaning, COM identity, member name, signature, and ABI remain unresolved."
      ]
    }

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--disassembly",type=Path,help="Full .text disassembly; defaults to stdin.")
    ap.add_argument("--out-json",required=True,type=Path)
    ap.add_argument("--normalize-window",type=int,default=8)
    ap.add_argument("--call-window",type=int,default=8)
    a=ap.parse_args()
    text=a.disassembly.read_text(encoding="utf-8",errors="replace") if a.disassembly else __import__("sys").stdin.read()
    report=audit(text,a.normalize_window,a.call_window)
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:report[k] for k in ("status","instruction_count","candidate_count","candidate_with_nearby_call_count")},indent=2))
    if report["instruction_count"]==0: raise SystemExit("AUD-855 received no decoded instructions")
if __name__=="__main__": main()
