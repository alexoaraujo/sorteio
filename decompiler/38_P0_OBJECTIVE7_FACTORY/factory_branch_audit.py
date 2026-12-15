#!/usr/bin/env python3
"""Bounded original-byte caller/factory branch audit. No execution or COM activation."""
import argparse, collections, json, pathlib, sys
from objective7_factory import ROOT, PEImage, blob, require, exact, edge, own
import capstone as cs
from capstone.x86_const import X86_OP_IMM

def hx(x): return f"{x:08X}"

def disassemble(img, start, end):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    return {i.address: i for i in md.disasm(img.read_raw(start, end-start), start)}

def direct(i):
    if i.operands and i.operands[0].type == X86_OP_IMM:
        return i.operands[0].imm & 0xffffffff
    return None

def walk(ins, start, stop, budget=512):
    """No guessed indirect targets or callee execution. Calls fall through structurally."""
    q=collections.deque([start]); seen=set(); edges=set(); exits=set()
    while q and len(seen)<budget:
        a=q.popleft()
        if a in seen: continue
        seen.add(a)
        if a==stop: continue
        if a not in ins:
            exits.add((a,"outside_window")); continue
        i=ins[a]; nxt=a+i.size
        if i.group(cs.CS_GRP_RET):
            exits.add((a,"return")); continue
        if i.group(cs.CS_GRP_JUMP):
            dest=direct(i)
            if dest is None:
                exits.add((a,"indirect_jump")); continue
            successors=[dest] if i.mnemonic=="jmp" else [dest,nxt]
        else:
            successors=[nxt]
        for dst in successors:
            edges.add((a,dst)); q.append(dst)
    require(not q,"walk budget")
    return seen,edges,exits

def branch(img, start,end, site, target, call_target):
    ins=disassemble(img,start,end)
    i=ins[site]
    require(i.mnemonic in ("je","jz","jne","jnz"),"conditional branch")
    require(direct(i)==target,"branch destination")
    rows=[]
    for label,entry in (("taken",target),("fallthrough",site+i.size)):
        visited,edges,exits=walk(ins,entry,end)
        calls=[{"site":hx(a),"target":hx(direct(ins[a]))} for a in sorted(visited)
               if a in ins and ins[a].group(cs.CS_GRP_CALL) and direct(ins[a])==call_target]
        rows.append({"branch":label,"entry":hx(entry),"structural_factory_calls":calls,
                     "visited":len(visited),"edges":len(edges),"exits":[[hx(a),r] for a,r in sorted(exits)]})
    return rows

def main():
    p=argparse.ArgumentParser(); p.add_argument("--out",type=pathlib.Path,required=True); a=p.parse_args()
    out=a.out.resolve(); require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output")
    out.mkdir(parents=True)
    img=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    require(blob(img)=="794c35890febf980e4d86402a72bb58d83139110","original runtime")
    exact(img,0x66068F4D,"8b4328c1e01ec1f81f84c07422","request bit selector")
    edge(img,0x66068F65,0x6606E3BC)
    # Both branch entry windows are decoded; report observed structural paths, not value feasibility.
    arms=branch(img,0x66068F4D,0x66068FB0,0x66068F58,0x66068F7C,0x6606E3BC)
    require(all(any(c["site"]=="66068F65" for c in arm["structural_factory_calls"]) for arm in arms),
            "both bit-1 branches must reach the same factory call structurally")
    exact(img,0x66068F5A,"8b430c8d4dfc518b4e7c50","bit-set argument")
    exact(img,0x66068F7C,"33c0ebdd","bit-clear zero and join")
    exact(img,0x6606E3F7,"85c00f859a000000","cache-hit bypass")
    factory=own.structural_cfg(img,0x6606E3BC,[(0x6606E3BC,0x6606E544)],budget=16000)
    require(not factory["stops"] and not factory["budget_exhausted"],"factory CFG closure")
    md=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32);md.detail=True
    def rows(cfg):
        return [{"va":hx(va),"bytes":raw,"instruction":i.mnemonic+" "+i.op_str}
                for va,raw in sorted(cfg["instructions"].items())
                for i in md.disasm(bytes.fromhex(raw),va)]
    selected=[r for r in rows(factory) if 0x6606E3D1<=int(r["va"],16)<=0x6606E499]
    caller=disassemble(img,0x66068F4D,0x66068FB0)
    report={"status":"PASS_BOUNDED_BRANCH_AUDIT","source_blob":blob(img),
            "scope":"original bytes; bounded structural walks only, no actual call/receptor proof",
            "caller_branch":"66068F58","arms":arms,
            "caller_listing":[{"va":hx(i.address),"bytes":bytes(i.bytes).hex(),"instruction":i.mnemonic+" "+i.op_str} for i in caller.values()],
            "factory_cfg":{"instructions":len(factory["instructions"]),"edges":len(factory["edges"]),"stops":factory["stops"]},
            "factory_alias_cache_listing":selected,"actual_sorteio_instance_confirmed":False,
            "first_unclosed":6,"new_confirmed_dsx_calls":0,"dsx_pending":23}
    (out/"factory_branch_audit.json").write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(report,indent=2))
if __name__=="__main__": main()
