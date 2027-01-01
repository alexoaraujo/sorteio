#!/usr/bin/env python3
"""AUD-852: conservative register/stack provenance around native vtable call 004DA9A3."""
from __future__ import annotations
import argparse, json, re
from pathlib import Path

LINE = re.compile(r"^\\s*([0-9a-fA-F]+):\\s+(?:(?:[0-9a-fA-F]{2}\\s+)+)([a-zA-Z][\\w.]*)\\s*(.*?)\\s*$")

def parse_disassembly(text: str):
    rows=[]
    for raw in text.splitlines():
        m=LINE.match(raw)
        if m:
            rows.append({"va":int(m.group(1),16),"va_hex":m.group(1).upper().zfill(8),
                         "mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),
                         "raw":raw.strip()})
    return rows

def trace(text: str, target_va: str = "004DA9A3"):
    target=int(target_va,16); rows=parse_disassembly(text)
    by_va={r["va"]:r for r in rows}
    def expect(address, mnemonic, operands):
        row=by_va.get(address)
        return bool(row and row["mnemonic"]==mnemonic and row["operands"]==operands)
    checks={
      "esi_from_first_stack_argument":expect(0x004DA989,"mov","esi,dword ptr [ebp+0x8]"),
      "edx_from_pointer_at_esi":expect(0x004DA9A0,"mov","edx,dword ptr [esi]"),
      "receiver_call":expect(target,"call","dword ptr [edx+0x2b8]"),
      "esi_pushed_before_call":expect(0x004DA9A2,"push","esi"),
      "eax_test_after_call":expect(0x004DA9A9,"test","eax,eax"),
      "fnclex_after_call":expect(0x004DA9AB,"fnclex",""),
      "conditional_branch_after_call":expect(0x004DA9AD,"jge","0x4da9c1"),
      "procedure_ret_4":expect(0x004DA9E4,"ret","0x4"),
    }
    order_ok=all(a in by_va for a in (0x004DA989,0x004DA9A0,0x004DA9A2,target,0x004DA9A9,0x004DA9AB,0x004DA9AD,0x004DA9E4))
    complete=all(checks.values()) and order_ok
    return {
      "format":"AUD-852-vtable-receiver-provenance-v1","target_va":f"{target:08X}",
      "status":"PROVEN_INSTRUCTION_CHAIN" if complete else "INCOMPLETE_OR_MISMATCHED_EVIDENCE",
      "checks":checks,"instruction_order_valid":order_ok,
      "register_chain":["[EBP+0x8] -> ESI","[ESI] -> EDX","[EDX+0x2B8] -> indirect call"],
      "stack_argument":{"instruction_va":"004DA9A2","instruction":"push esi","value_origin":"[EBP+0x8]"},
      "post_call_observations":["test eax,eax","fnclex","jge 0x4da9c1"],
      "procedure_return":"ret 0x4",
      "interpretation":"The first stack argument is loaded into ESI; a pointer-sized value at [ESI] is loaded into EDX; EDX is used as the base for the indirect call at offset 0x2B8. ESI is pushed immediately before the call.",
      "limitations":["This instruction chain does not establish COM/interface identity, member name, signature, parameter types, or semantic meaning.",
        "The value at [EBP+8] is described only by its observed dataflow; object/interface semantics are not independently proven.",
        "The EAX test and conditional branch are observations, not proof of a particular HRESULT contract.",
        "ret 0x4 records the observed procedure epilogue and does not by itself establish the called member's ABI."]
    }

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--disassembly",required=True,type=Path)
    ap.add_argument("--target-va",default="004DA9A3")
    ap.add_argument("--out-json",required=True,type=Path)
    a=ap.parse_args()
    report=trace(a.disassembly.read_text(encoding="utf-8",errors="replace"),a.target_va)
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\\n",encoding="utf-8")
    print(json.dumps({"target_va":report["target_va"],"status":report["status"],"checks":report["checks"]},indent=2))
    if report["status"]!="PROVEN_INSTRUCTION_CHAIN": raise SystemExit("AUD-852 evidence chain incomplete")
if __name__=="__main__": main()
