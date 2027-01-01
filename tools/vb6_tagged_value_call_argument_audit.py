#!/usr/bin/env python3
"""AUD-858: correlate normalized tagged values with explicit register pushes before calls."""
from __future__ import annotations
import argparse,json,re,sys
from pathlib import Path
LINE=re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
REG=r"(?:eax|ebx|ecx|edx|esi|edi|ebp|esp)"
NO_DEST={"cmp","test","push","call","jmp","je","jne","jz","jnz","ja","jae","jb","jbe","jg","jge","jl","jle","jo","jno","js","jns","jp","jnp","nop","ret","retn","leave","cld","std","clc","stc","cmc","fnclex"}
def parse(s):
 out=[]
 for raw in s.splitlines():
  m=LINE.match(raw)
  if m: out.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
 return out
def dest(x):
 if x["mnemonic"] in NO_DEST:return None
 m=re.fullmatch(REG,x["operands"].split(",",1)[0].strip())
 return m.group(0) if m else None
def audit(s,window=16):
 rows=parse(s); out=[]
 for i,x in enumerate(rows):
  m=re.fullmatch(rf"({REG}),\s*0x1",x["operands"]) if x["mnemonic"]=="and" else None
  if not m: continue
  cap=m.group(1); source=None; copy=None
  for j in range(i-1,max(-1,i-9),-1):
   mv=re.fullmatch(rf"({REG}),\s*({REG})",rows[j]["operands"]) if rows[j]["mnemonic"]=="mov" else None
   if mv and mv.group(1)==cap and not any(dest(rows[k]) in {cap,mv.group(2)} for k in range(j+1,i)):
    source=mv.group(2);copy=j;break
  if source is None: continue
  norm=next((k for k in range(i+1,min(len(rows),i+9)) if rows[k]["mnemonic"]=="and" and re.fullmatch(rf"{source},\s*0x(?:fffffffe|fe)",rows[k]["operands"]) and not any(dest(rows[q])==source for q in range(i+1,k))),None)
  if norm is None: continue
  pushes=[]
  for k in range(norm+1,min(len(rows),norm+window+1)):
   if rows[k]["mnemonic"]=="push" and rows[k]["operands"]==source:
    call=next((q for q in range(k+1,min(len(rows),k+5)) if rows[q]["mnemonic"]=="call"),None)
    if call is not None:
     pushes.append({"push_va":f"{rows[k]['va']:08X}","push_instruction":rows[k]["raw"],"call_va":f"{rows[call]['va']:08X}","call_instruction":rows[call]["raw"],"instructions_push_to_call":call-k-1})
   if dest(rows[k])==source: break
  out.append({"copy_va":f"{rows[copy]['va']:08X}","capture_va":f"{x['va']:08X}","normalization_va":f"{rows[norm]['va']:08X}","source_register":source.upper(),"explicit_push_call_pairs":pushes,"classification":"NORMALIZED_VALUE_EXPLICITLY_PUSHED_BEFORE_CALL" if pushes else "NO_EXPLICIT_PUSH_CALL_PAIR_FOUND"})
 return {"format":"AUD-858-normalized-value-call-argument-correlation-v1","status":"NORMALIZED_VALUE_CALL_ARGUMENT_INVENTORY_COMPLETED","instruction_count":len(rows),"candidate_count":len(out),"explicit_push_call_pair_count":sum(len(x["explicit_push_call_pairs"]) for x in out),"candidates":out,"limitations":["A PUSH of the tracked register is direct evidence of a stack argument value at that instruction, not proof of callee signature or semantic parameter meaning.","The subsequent CALL may be indirect; receiver/interface identity and member semantics remain unresolved.","Linear bounded windows only; no full CFG, stack-frame reconstruction, or path-sensitive analysis.","Implicit register writes and partial-register aliases are not completely modeled."]}
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument("--disassembly",type=Path);p.add_argument("--out-json",required=True,type=Path);a=p.parse_args()
 s=a.disassembly.read_text(encoding="utf-8",errors="replace") if a.disassembly else sys.stdin.read()
 r=audit(s);a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
 print(json.dumps({k:r[k] for k in ("status","instruction_count","candidate_count","explicit_push_call_pair_count")},indent=2))
 if not r["instruction_count"]:raise SystemExit("AUD-858 received no decoded instructions")
if __name__=="__main__":main()
