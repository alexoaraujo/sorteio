#!/usr/bin/env python3
"""AUD-867: bounded ESP/EBP stack-delta analysis over a decoded instruction CFG."""
from __future__ import annotations
import argparse, json, re, sys
from collections import deque
from pathlib import Path

LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([a-zA-Z][\w.]*)\s*(.*?)\s*$")
TARGET = re.compile(r"(?:short\s+)?(?:0x)?([0-9a-fA-F]+)\s*$", re.I)
IMM = re.compile(r"(?:0x([0-9a-f]+)|([0-9]+))$", re.I)
COND = {"ja","jae","jb","jbe","jc","jcxz","jecxz","je","jg","jge","jl","jle","jna","jnae","jnb","jnbe","jnc","jne","jng","jnge","jnl","jnle","jno","jnp","jns","jnz","jo","jp","jpe","jpo","js","jz","loop","loope","loopne"}
def parse(source):
    rows=[]
    for raw in source.splitlines():
        m=LINE.match(raw)
        if m: rows.append({"va":int(m.group(1),16),"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":raw.strip()})
    return sorted(rows,key=lambda x:x["va"])
def immediate(text):
    m=IMM.search(text.strip())
    return int(m.group(1),16) if m and m.group(1) else (int(m.group(2)) if m else None)
def audit(source,start,end):
    rows=[r for r in parse(source) if start<=r["va"]<end]
    by={r["va"]:r for r in rows}; addrs=[r["va"] for r in rows]
    nxt={v:addrs[i+1] for i,v in enumerate(addrs[:-1])}
    q=deque([(start,0,None)] if start in by else [])
    seen=set(); returns=[]; unresolved=[]; peak_states=0
    if start not in by: unresolved.append({"source":hex(start),"reason":"entry_not_decoded"})
    while q:
        va,esp,ebp=q.popleft(); state=(va,esp,ebp)
        if state in seen: continue
        seen.add(state); r=by[va]; m=r["mnemonic"]; op=r["operands"]; newesp=esp; newebp=ebp
        if m.startswith("ret"):
            imm=immediate(op); returns.append({"va":f"0x{va:08X}","esp_delta_before_ret":esp,"cleanup_immediate":imm,"cleanup_known":imm is not None or not op,"net_caller_stack_delta_after_ret":None if imm is None else esp+4+imm})
            if op and imm is None: unresolved.append({"source":f"0x{va:08X}","reason":"ret_cleanup_unparsed","instruction":r["raw"]})
            continue
        if m.startswith("push"):
            newesp-=4
        elif m.startswith("pop"):
            newesp+=4
            if op=="ebp": newebp=None
        elif m in {"add","sub"} and re.match(r"esp\s*,",op):
            val=immediate(op.split(",",1)[1])
            if val is None: unresolved.append({"source":f"0x{va:08X}","reason":"esp_immediate_unparsed","instruction":r["raw"]})
            else: newesp += val if m=="add" else -val
        elif m=="mov" and re.match(r"ebp\s*,\s*esp$",op):
            newebp=newesp
        elif m=="mov" and re.match(r"esp\s*,\s*ebp$",op):
            if ebp is None: unresolved.append({"source":f"0x{va:08X}","reason":"esp_from_unknown_ebp","instruction":r["raw"]})
            else: newesp=ebp
        elif m=="leave":
            if ebp is None: unresolved.append({"source":f"0x{va:08X}","reason":"leave_with_unknown_ebp","instruction":r["raw"]})
            else: newesp=ebp+4; newebp=None
        elif m=="lea" and re.match(r"esp\s*,\s*\[esp\s*([+-])\s*(0x[0-9a-f]+|[0-9]+)\s*\]$",op):
            mm=re.match(r"esp\s*,\s*\[esp\s*([+-])\s*(0x[0-9a-f]+|[0-9]+)\s*\]$",op)
            val=immediate(mm.group(2)); newesp += val if mm.group(1)=="+" else -val
        elif m in {"call"}:
            pass # Explicit assumption: callee returns with caller-visible ESP balanced.
        elif m in {"and","or","xor","xchg"} and re.search(r"\besp\b",op):
            unresolved.append({"source":f"0x{va:08X}","reason":"unsupported_esp_mutation","instruction":r["raw"]})
        successors=[]
        if m=="jmp" or m in COND:
            mt=TARGET.search(op); target=int(mt.group(1),16) if mt else None
            if target is None or target not in by:
                unresolved.append({"source":f"0x{va:08X}","target":None if target is None else f"0x{target:08X}","reason":"indirect_or_external_branch","instruction":r["raw"]})
            else: successors.append(target)
            if m in COND:
                if va in nxt: successors.append(nxt[va])
                else: unresolved.append({"source":f"0x{va:08X}","reason":"conditional_fallthrough_outside_range"})
        elif m.startswith("jmp"):
            unresolved.append({"source":f"0x{va:08X}","reason":"indirect_jump_unresolved","instruction":r["raw"]})
        elif va in nxt: successors.append(nxt[va])
        else: unresolved.append({"source":f"0x{va:08X}","reason":"fallthrough_outside_range","instruction":r["raw"]})
        for dest in successors: q.append((dest,newesp,newebp))
    unique_deltas=sorted({x["esp_delta_before_ret"] for x in returns})
    return {"format":"AUD-867-bounded-esp-ebp-stack-path-audit-v1","status":"BOUNDED_ESP_EBP_STACK_AUDIT_COMPLETED","range":{"start":f"0x{start:X}","end_exclusive":f"0x{end:X}"},"instruction_count":len(rows),"reachable_state_count":len(seen),"reachable_return_count":len(returns),"return_stack_deltas":unique_deltas,"returns":returns,"unresolved_count":len(unresolved),"unresolved":unresolved,"stack_paths_fully_resolved":bool(returns) and not unresolved,"limitations":["ESP deltas are relative to ESP at procedure entry; PUSH/POP are modeled as four bytes for this 32-bit target.","CALL is assumed to return with caller-visible ESP balanced; callee internals and exceptional/non-returning paths are not modeled.","RET cleanup is reported separately as return-address pop plus encoded immediate; no high-level parameter count or calling convention is inferred.","Only decoded direct branches and sequential fallthrough inside the selected range are followed; indirect/external edges remain unresolved.","Memory aliases, SEH runtime, dynamic stack alignment, and unrecognized ESP writes are not proven."]}
def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--start",required=True,type=lambda x:int(x,0));p.add_argument("--end",required=True,type=lambda x:int(x,0));p.add_argument("--out-json",required=True,type=Path);a=p.parse_args()
    if a.end<=a.start: raise SystemExit("end must be greater than start")
    report=audit(sys.stdin.read(),a.start,a.end);a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:report[k] for k in ("status","instruction_count","reachable_return_count","return_stack_deltas","unresolved_count","stack_paths_fully_resolved")},indent=2))
    if not report["instruction_count"]: raise SystemExit("AUD-867 found no instructions")
if __name__=="__main__": main()
