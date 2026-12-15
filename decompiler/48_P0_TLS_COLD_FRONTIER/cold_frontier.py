#!/usr/bin/env python3
"""Bounded static CFG recovery of the two recorded TLS initializer frontiers."""
import argparse
import json
import pathlib
import struct
import sys

import capstone as cs
from capstone.x86_const import X86_OP_MEM, X86_REG_INVALID

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage, blob, require, own, import_at


def hx(value):
    return f"{value:08X}"


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--out", type=pathlib.Path, required=True)
    args = p.parse_args()
    out = args.out.resolve()
    require(not out.is_relative_to(ROOT) and not out.exists(), "fresh external output")
    out.mkdir(parents=True)
    rt = PEImage(ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    require(blob(rt) == "794c35890febf980e4d86402a72bb58d83139110", "original blob")
    ctor = own.structural_cfg(rt, 0x660036F0, [(0x660036F0, 0x6600377F)], budget=256)
    require(not ctor["stops"] and any(x["target"] == 0x6600377F for x in ctor["calls"]), "constructor edge")
    init_ranges = [(0x660037A6, 0x66003810)]
    prior = own.structural_cfg(rt, 0x660037A6, init_ranges, budget=256)
    require((0x6601E684, "outside_ranges") in prior["stops"], "prior cold frontier")
    require(rt.read_raw(0x660037FA, 3) == bytes.fromhex("89462c"), "prior field write")
    # Start only from known direct-edge destinations. Widen the cold window
    # conservatively; do not equate arbitrary adjacent bytes with a function.
    ranges = init_ranges + [(0x6601E684, 0x6601E704)]
    cold = own.structural_cfg(rt, 0x660037A6, ranges, budget=512)
    callee = own.structural_cfg(rt, 0x6600377F, [(0x6600377F, 0x660037A6)], budget=256)
    require(0x6601E684 in cold["instructions"] and not cold["stops"], "initializer closure")
    require((0x6601B84E, "outside_ranges") in callee["stops"], "callee cold frontier")
    callee_extended = own.structural_cfg(rt, 0x6600377F, [(0x6600377F, 0x660037A6), (0x6601B84E, 0x6601B8CE)], budget=512)
    require(0x6601B84E in callee_extended["instructions"], "callee cold target decoded")
    helper = own.structural_cfg(rt, 0x66002E3D, [(0x66002E3D, 0x66002F3D)], budget=512)
    require(0x66002E3D in helper["instructions"], "helper entry decoded")
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    def serialize(flow):
        instructions = []
        for va, raw in sorted(flow["instructions"].items()):
            i = next(md.disasm(bytes.fromhex(raw), va))
            resolved_import = None
            if i.group(cs.CS_GRP_CALL) and i.operands and i.operands[0].type == X86_OP_MEM:
                m = i.operands[0].mem
                if m.base == X86_REG_INVALID and m.index == X86_REG_INVALID:
                    try:
                        resolved_import = list(import_at(rt, m.disp & 0xffffffff))
                    except (ValueError, struct.error):
                        pass
            instructions.append(dict(va=hx(va), bytes=raw, mnemonic=i.mnemonic,
                                     operands=i.op_str, imported_call=resolved_import))
        return dict(entry=hx(flow["entry"]), instructions=instructions,
                    edges=[[hx(a), hx(b)] for a,b in flow["edges"]],
                    stops=[[hx(a), reason] for a, reason in flow["stops"]],
                    returns=[hx(x) for x in flow["returns"]],
                    calls=flow["calls"], budget_exhausted=flow["budget_exhausted"],
                    structural_closure=not flow["stops"] and not flow["budget_exhausted"])
    results = {"initializer_extended": serialize(cold), "constructor_callee": serialize(callee), "constructor_callee_extended": serialize(callee_extended), "helper_66002E3D": serialize(helper)}
    summary = dict(status="PASS_BOUNDED_STATIC_FRONTIERS", source_blob=blob(rt),
                   prior_cold_stop="6601E684", constructor_callee="6600377F",
                   results={name: dict(instructions=len(x["instructions"]), edges=len(x["edges"]),
                                       stops=x["stops"], returns=x["returns"], calls=x["calls"],
                                       structural_closure=x["structural_closure"])
                            for name,x in results.items()},
                   actual_com_receiver_proven=False, methodlinks_base_proven=False,
                   descriptor_stream_producer_proven=False, dsx_pending=23,
                   semantic_equivalence_certified=False)
    for name, value in (("summary", summary), *results.items()):
        (out / (name+".json")).write_text(json.dumps(value, indent=2)+"\n", encoding="utf-8")
    print(json.dumps(summary, separators=(",", ":")))
    for name,x in results.items():
        for i in x["instructions"]:
            if name != "initializer_extended" or int(i["va"],16) >= 0x6601E684:
                print(name, json.dumps(i, separators=(",", ":")))


if __name__ == "__main__":
    main()
