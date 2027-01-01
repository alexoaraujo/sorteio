#!/usr/bin/env python3
"""Inventory native x86 indirect calls through a selected vtable byte offset.

Consumes GNU objdump Intel-syntax disassembly on stdin. It identifies instruction
forms only; it does not infer COM identity, method names, signatures, or semantics.
"""
from __future__ import annotations
import argparse
import csv
import json
import re
import sys
from pathlib import Path

LINE = re.compile(r"^\\s*([0-9a-fA-F]+):\\s+((?:[0-9a-fA-F]{2}\\s+)+)([A-Za-z][\\w.]*)\\s*(.*?)\\s*$")
CALL = re.compile(r"^\\s*(?:DWORD PTR )?\\[\\s*(e(?:ax|bx|cx|dx|si|di|bp|sp))\\s*\\+\\s*(0x[0-9a-f]+|[0-9]+)\\s*\\]\\s*$", re.I)

def parse(text: str):
    rows=[]
    for raw in text.splitlines():
        m=LINE.match(raw)
        if m:
            rows.append({"va":m.group(1).upper().zfill(8),"mnemonic":m.group(3).lower(),
                         "operands":m.group(4).strip(),"raw":raw.strip()})
    return rows

def inventory(text: str, target: int):
    rows=parse(text); hits=[]
    for i,row in enumerate(rows):
        if row["mnemonic"] != "call":
            continue
        m=CALL.match(row["operands"])
        if not m or int(m.group(2),0) != target:
            continue
        hits.append({"call_va":row["va"],"receiver_register":m.group(1).lower(),
                     "vtable_byte_offset":f"0x{target:X}",
                     "slot_index_if_four_byte_entries":target//4 if target%4==0 else None,
                     "instruction":row["raw"],
                     "context_before":" | ".join(x["raw"] for x in rows[max(0,i-6):i]),
                     "context_after":" | ".join(x["raw"] for x in rows[i+1:i+7]),
                     "classification":"native indirect vtable-slot call candidate; member identity unresolved"})
    return {"format":"AUD-850-vtable-offset-callsite-inventory-v1",
            "target_offset":f"0x{target:X}","decoded_instruction_count":len(rows),
            "candidate_call_count":len(hits),"candidate_calls":hits,
            "limitations":["Linear objdump decoding may include embedded data or misaligned code.",
             "A matching displacement does not establish receiver interface or member name.",
             "No method signature, ABI, return contract, or source-level semantics are inferred."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--offset",default="0x2b8")
    ap.add_argument("--out-csv",required=True,type=Path)
    ap.add_argument("--out-json",required=True,type=Path)
    a=ap.parse_args(); target=int(a.offset,0)
    if target < 0: ap.error("--offset must be non-negative")
    report=inventory(sys.stdin.read(),target); a.out_csv.parent.mkdir(parents=True,exist_ok=True)
    fields=["call_va","receiver_register","vtable_byte_offset","slot_index_if_four_byte_entries","instruction","context_before","context_after","classification"]
    with a.out_csv.open("w",newline="",encoding="utf-8") as f:
        w=csv.DictWriter(f,fieldnames=fields); w.writeheader(); w.writerows(report["candidate_calls"])
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\\n",encoding="utf-8")
    print(json.dumps({k:report[k] for k in ("target_offset","decoded_instruction_count","candidate_call_count","candidate_calls")},indent=2))
if __name__=="__main__": main()
