#!/usr/bin/env python3
"""Static TLS allocation, local field provenance and wrapper CFG audit."""
import argparse
import json
import pathlib
import struct
import sys

import capstone as cs
from capstone.x86_const import X86_OP_MEM, X86_OP_IMM, X86_REG_INVALID

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage, blob, require, own, import_at
from review import raw_rel32, rd32

def hx(v):
    return f"{v:08X}"

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--out", required=True, type=pathlib.Path)
    a = p.parse_args()
    out = a.out.resolve()
    require(not out.is_relative_to(ROOT) and not out.exists(), "fresh external output")
    out.mkdir(parents=True)
    rt = PEImage(ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    require(blob(rt) == "794c35890febf980e4d86402a72bb58d83139110", "original blob")
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    def direct(site, target):
        b = rt.read_raw(site, 5)
        require(b[0] == 0xe8 and (site+5+struct.unpack_from("<i", b, 1)[0]) & 0xffffffff == target, "edge "+hx(site))
    for site, target in [(0x66093AB4,0x660729C0),(0x66072E1C,0x66072CD6),
                         (0x660036AB,0x660037A6),(0x66072A01,0x660036F0),
                         (0x66072D0A,0x660036F0),(0x66072A50,0x66003810),
                         (0x66072D5D,0x66003810)]:
        direct(site,target)
    require(import_at(rt,0x660010D0) == ("kernel32.dll","HeapAlloc"), "HeapAlloc IAT")
    require(rt.read_raw(0x660037FA,3) == bytes.fromhex("89462c"), "field write")
    require(rt.read_raw(0x6600589E,3) == bytes.fromhex("8b402c"), "field read")
    specs = {
        "initializer": (0x660037A6, [(0x660037A6,0x66003810),(0x6601E684,0x6601E704)]),
        "startup": (0x66003634, [(0x66003634,0x660036F0),(0x6601E9DB,0x6601EA80)]),
        "wrapper_a": (0x660729C0, [(0x660729C0,0x66072A6D)]),
        "wrapper_b": (0x66072CD6, [(0x66072CD6,0x66072DC0)]),
        "helper_a": (0x660724AD, [(0x660724AD,0x66072513)]),
        "helper_b": (0x660723CA, [(0x660723CA,0x660724AD)]),
        "getter_existing": (0x660034EB, [(0x660034EB,0x6600352C),(0x6601EB7A,0x6601EBB0)]),
        "cleanup_a": (0x6600EDD0, [(0x6600EDD0,0x6600EE63)]),
        "cleanup_b": (0x6600EE63, [(0x6600EE63,0x6600EF63)]),
        "reader": (0x66005887, [(0x66005887,0x660058C0)]),
        "setter": (0x66003810, [(0x66003810,0x6600384E)]),
    }
    def fmt(va, raw):
        i = next(md.disasm(bytes.fromhex(raw), va))
        imp = None
        if i.group(cs.CS_GRP_CALL) and i.operands and i.operands[0].type == X86_OP_MEM:
            m = i.operands[0].mem
            if m.base == X86_REG_INVALID and m.index == X86_REG_INVALID:
                try:
                    imp = list(import_at(rt,m.disp & 0xffffffff))
                except (ValueError,struct.error):
                    pass
        fields = [{"operand":j,"base":i.reg_name(o.mem.base),"index":i.reg_name(o.mem.index),
                   "displacement":o.mem.disp,"access":o.access}
                  for j,o in enumerate(i.operands) if o.type == X86_OP_MEM and o.mem.disp in (0x2c,0x30)]
        return dict(va=hx(va),bytes=raw,instruction=i.mnemonic+" "+i.op_str,imported_call=imp,fields=fields)
    flows = {}
    for name,(entry,ranges) in specs.items():
        f = own.structural_cfg(rt,entry,ranges,budget=1024)
        flows[name] = dict(instructions=[fmt(va,b) for va,b in sorted(f["instructions"].items())],
                           edges=[[hx(x),hx(y)] for x,y in f["edges"]],
                           stops=[[hx(x),y] for x,y in f["stops"]],
                           returns=[hx(x) for x in f["returns"]],calls=f["calls"],
                           budget_exhausted=f["budget_exhausted"])
    require(not flows["initializer"]["stops"], "initializer regression")
    require(any(x["va"]=="660037CF" and x["imported_call"]==["kernel32.dll","HeapAlloc"] for x in flows["initializer"]["instructions"]), "allocation")
    # Reader and incoming caller sites are known instruction boundaries, not presumed function entries.
    windows = {}
    for name,start,end in [("reader_suffix",0x66005887,0x660058B0),
                           ("incoming_a",0x66093AB4,0x66093AE4),
                           ("incoming_b",0x66072E1C,0x66072E4C)]:
        windows[name] = [fmt(i.address,bytes(i.bytes).hex()) for i in md.disasm(rt.read_raw(start,end-start),start)]
    targets = ["660037A6","66003810","660729C0","66072CD6","66005887","660724AD","660723CA","660034EB"]
    refs = raw_rel32(rt,targets)
    summary = dict(status="PASS_BOUNDED_TLS_ALLOCATION_AUDIT",source_blob=blob(rt),
                   flows={n:dict(instructions=len(f["instructions"]),edges=len(f["edges"]),stops=f["stops"],returns=f["returns"],budget_exhausted=f["budget_exhausted"]) for n,f in flows.items()},
                   raw_rel32_candidates=refs,local_field_accesses={n:[x for x in f["instructions"] if x["fields"]] for n,f in flows.items()},
                   actual_com_receiver_proven=False,actual_context_alias_proven=False,
                   methodlinks_base_proven=False,descriptor_stream_producer_proven=False,dsx_pending=23)
    # Classify raw rel32 opcodes and immediate successor instructions. No caller
    # boundary / alias proof is inferred from a candidate or a suffix decode.
    reader_candidates = []
    for site_hex in refs["66005887"]:
        site = int(site_hex,16)
        raw = rt.read_raw(site,5)
        require(raw[0] in (0xe8,0xe9), "raw candidate opcode")
        tail = [fmt(i.address,bytes(i.bytes).hex()) for i in md.disasm(rt.read_raw(site+5,20),site+5)]
        reader_candidates.append(dict(site=site_hex,opcode="CALL" if raw[0]==0xe8 else "JMP",
                                      suffix=tail[:4],boundary_proven=False))
    summary["reader_candidate_opcodes"] = {op:sum(x["opcode"]==op for x in reader_candidates) for op in ("CALL","JMP")}
    (out/"reader_candidates.json").write_text(json.dumps(reader_candidates,indent=2)+"\n")
    for n,v in (("summary",summary),("flows",flows),("windows",windows)):
        (out/(n+".json")).write_text(json.dumps(v,indent=2)+"\n")
    print(json.dumps(summary,separators=(",",":")))
    for name,f in flows.items():
        for i in f["instructions"]:
            print(name,json.dumps(i,separators=(",",":")))
    for name,ins in windows.items():
        for i in ins:
            print(name,json.dumps(i,separators=(",",":")))

if __name__ == "__main__":
    main()
