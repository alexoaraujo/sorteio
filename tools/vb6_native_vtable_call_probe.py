#!/usr/bin/env python3
"""Extract a conservative native indirect-vtable callsite probe from GNU objdump text."""
from __future__ import annotations
import argparse, json, re
from pathlib import Path

LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s*((?:[0-9a-fA-F]{2}\s+)+)([A-Za-z][\w.]*)\s*(.*)$")

def parse_instructions(text):
    rows=[]
    for raw in text.splitlines():
        m=LINE.match(raw)
        if not m:
            continue
        rows.append({"address":int(m.group(1),16),"bytes":m.group(2).strip().split(),
            "mnemonic":m.group(3).lower(),"operands":m.group(4).strip(),"raw":raw.strip()})
    return rows

def build(text,target_va):
    instructions=parse_instructions(text)
    matches=[i for i,x in enumerate(instructions) if x["address"]==int(str(target_va).lower().replace("0x",""),16)]
    if len(matches)!=1:
        raise ValueError(f"expected one decoded instruction at {target_va}, got {len(matches)}")
    idx=matches[0]; call=instructions[idx]
    if call["mnemonic"]!="call":
        raise ValueError(f"target VA is not a call instruction: {call['raw']}")
    m=re.search(r"\[\s*(e(?:ax|bx|cx|dx|si|di|bp|sp))\s*\+\s*0x([0-9a-f]+)\s*\]",call["operands"],re.I)
    if not m:
        raise ValueError(f"call is not a recognized register-relative vtable call: {call['raw']}")
    receiver=m.group(1).lower(); offset=int(m.group(2),16)
    following=instructions[idx+1:idx+8]
    test=next((x for x in following if x["mnemonic"]=="test" and x["operands"].replace(" ","").lower()=="eax,eax"),None)
    hresult_branch=next((x for x in following if x["mnemonic"] in {"jge","jns"}),None)
    ret=next((x for x in instructions[idx+1:] if x["mnemonic"]=="ret"),None)
    return {"format":"vb6-aud-848-native-vtable-call-probe-v1","target_va":f"{call['address']:08X}",
        "instruction":call["raw"],"receiver_register":receiver,"vtable_byte_offset":f"0x{offset:X}",
        "vtable_slot_index_if_4byte_entries":offset//4 if offset%4==0 else None,
        "offset_divisible_by_pointer_size":offset%4==0,
        "hresult_shape":{"test_eax_eax_observed":test is not None,
            "nonnegative_branch_observed":hresult_branch is not None,
            "branch_instruction":hresult_branch["raw"] if hresult_branch else None},
        "procedure_return_instruction":ret["raw"] if ret else None,
        "neighboring_instructions":[x["raw"] for x in following],
        "resolution_status":"NATIVE_INDIRECT_VTABLE_SLOT_CONFIRMED_MEMBER_NAME_AND_INTERFACE_UNRESOLVED",
        "claims_not_made":["The vtable slot does not identify a method name without receiver-interface/type evidence.",
            "The decompiler label PrintForm is not independently proven by this probe.",
            "No parameter signature, HRESULT contract, or COM interface identity is inferred."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__); ap.add_argument("--disassembly",required=True,type=Path)
    ap.add_argument("--target-va",required=True); ap.add_argument("--out-dir",required=True,type=Path); a=ap.parse_args()
    report=build(a.disassembly.read_text(encoding="utf-8",errors="replace"),a.target_va)
    a.out_dir.mkdir(parents=True,exist_ok=True)
    (a.out_dir/"AUD-848-NATIVE-VTABLE-CALL-PROBE.json").write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:report[k] for k in ("target_va","instruction","receiver_register","vtable_byte_offset",
        "vtable_slot_index_if_4byte_entries","hresult_shape","procedure_return_instruction","resolution_status")},indent=2))
if __name__=="__main__": main()
