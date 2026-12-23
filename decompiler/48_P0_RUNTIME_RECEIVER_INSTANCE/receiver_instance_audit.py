#!/usr/bin/env python3
"""Static, byte-locked comparison of MSVBVM60 receiver paths; never executes the DLL."""
import argparse
import collections
import hashlib
import json
import pathlib
import struct
import sys

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "decompiler/31_P0_OWNERSHIP"))
import ownership_review as own
from ownership_review import PEImage, require
import capstone as cs
from capstone.x86_const import X86_OP_MEM

SOURCE_BLOB = "794c35890febf980e4d86402a72bb58d83139110"
SOURCE_SIZE = 1_386_496
TARGETS = {
    "receiver_653AB": 0x660653AB,
    "receiver_68595": 0x66068595,
    "dispatch_cell_687A4": 0x660687A4,
}
KNOWN_CALLER = 0x66059C7D
KNOWN_653AB_CALL = 0x6605A047


def blob_sha(data):
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()


def executable_sections(img):
    pe = struct.unpack_from("<I", img.data, 0x3C)[0]
    count = struct.unpack_from("<H", img.data, pe + 6)[0]
    opt_size = struct.unpack_from("<H", img.data, pe + 20)[0]
    start = pe + 24 + opt_size
    for i in range(count):
        off = start + i * 40
        virtual_size, rva, raw_size, raw_off = struct.unpack_from("<IIII", img.data, off + 8)
        flags = struct.unpack_from("<I", img.data, off + 36)[0]
        if flags & 0x20000000 and raw_size:
            size = min(raw_size, virtual_size or raw_size)
            yield img.base + rva, img.data[raw_off:raw_off + size]


def direct_call_sites(img, target):
    sites = []
    for base, raw in executable_sections(img):
        for off in range(max(0, len(raw) - 4)):
            if raw[off] != 0xE8:
                continue
            site = base + off
            dest = (site + 5 + struct.unpack_from("<i", raw, off + 1)[0]) & 0xFFFFFFFF
            if dest == target:
                sites.append(site)
    return sorted(set(sites))


def pointer_refs(img, target):
    needle = struct.pack("<I", target)
    refs = []
    for base, raw in executable_sections(img):
        pos = 0
        while True:
            off = raw.find(needle, pos)
            if off < 0:
                break
            refs.append(base + off)
            pos = off + 1
    return sorted(set(refs))


def operand_candidates(img, displacement):
    """Find possible x86 memory operands; candidates are not instruction-boundary proof."""
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    needle = struct.pack("<I", displacement)
    found = {}
    for base, raw in executable_sections(img):
        pos = 0
        while True:
            off = raw.find(needle, pos)
            if off < 0:
                break
            pos = off + 1
            for begin in range(max(0, off - 11), off):
                ins = next(md.disasm(raw[begin:begin + 15], base + begin, count=1), None)
                if not ins or ins.disp_size != 4 or begin + ins.disp_offset != off:
                    continue
                if not any(op.type == X86_OP_MEM and (op.mem.disp & 0xFFFFFFFF) == displacement for op in ins.operands):
                    continue
                found[ins.address] = {
                    "va": f"{ins.address:08X}",
                    "bytes": bytes(ins.bytes).hex(),
                    "instruction": ins.mnemonic + " " + ins.op_str,
                }
    return [found[x] for x in sorted(found)]


def linear_window(img, start, end):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    raw = img.read_raw(start, end - start)
    require(raw is not None, f"unmapped window {start:08X}-{end:08X}")
    rows = []
    for ins in md.disasm(raw, start):
        rows.append({
            "va": f"{ins.address:08X}",
            "bytes": bytes(ins.bytes).hex(),
            "instruction": ins.mnemonic + (" " + ins.op_str if ins.op_str else ""),
        })
    return rows


def cfg_report(img, entry, span=0x180):
    result = own.structural_cfg(img, entry, [(entry, entry + span)], budget=4096)
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    accesses = []
    listing = []
    for address, raw_hex in sorted(result["instructions"].items()):
        ins = next(md.disasm(bytes.fromhex(raw_hex), address), None)
        if not ins:
            continue
        listing.append({
            "va": f"{address:08X}",
            "bytes": raw_hex,
            "instruction": ins.mnemonic + (" " + ins.op_str if ins.op_str else ""),
        })
        for op in ins.operands:
            if op.type == X86_OP_MEM and op.mem.disp == 0x30:
                accesses.append({
                    "va": f"{address:08X}",
                    "instruction": ins.mnemonic + " " + ins.op_str,
                    "base_register": ins.reg_name(op.mem.base) if op.mem.base else None,
                    "index_register": ins.reg_name(op.mem.index) if op.mem.index else None,
                    "displacement": op.mem.disp,
                    "access": op.access,
                })
    return {
        "entry": f"{entry:08X}",
        "instructions": len(listing),
        "edges": len(result["edges"]),
        "stops": result["stops"],
        "budget_exhausted": result["budget_exhausted"],
        "calls": result["calls"],
        "listing": listing,
        "field_30_accesses": accesses,
        "scope": "bounded intraprocedural structural CFG; no interprocedural value propagation",
    }


def caller_window(img, site, width=0x30):
    start = site - width
    end = site + 5
    return {
        "callsite": f"{site:08X}",
        "raw_start": f"{start:08X}",
        "raw_bytes": img.read_raw(start, end - start).hex(),
        "linear_decode_boundary_verified": False,
        "linear_decode": linear_window(img, start, end),
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()
    out = args.out.resolve()
    require(not out.is_relative_to(ROOT) and not out.exists(), "fresh output outside repository")
    out.mkdir(parents=True)

    img = PEImage(ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    digest = blob_sha(img.data)
    require(digest == SOURCE_BLOB, "MSVBVM60 Git blob identity")
    require(len(img.data) == SOURCE_SIZE and img.base == 0x66000000, "MSVBVM60 PE identity")

    direct = {name: direct_call_sites(img, TARGETS[name]) for name in ("receiver_653AB", "receiver_68595")}
    require(KNOWN_653AB_CALL in direct["receiver_653AB"], "known direct call to 660653AB")
    require(len(direct["receiver_68595"]) == 4, "four previously inventoried direct calls to 66068595")

    pointer_sites = pointer_refs(img, TARGETS["dispatch_cell_687A4"])
    operand_sites = operand_candidates(img, TARGETS["dispatch_cell_687A4"])

    target_cfgs = {
        "660653AB": cfg_report(img, TARGETS["receiver_653AB"], 0x180),
        "66068595": cfg_report(img, TARGETS["receiver_68595"], 0x180),
    }
    owner_cfg = own.structural_cfg(
        img, KNOWN_CALLER, [(KNOWN_CALLER, 0x6605A100)], budget=4096
    )
    owner_calls = [
        {**call, "va": f"{call['va']:08X}", "target": f"{call['target']:08X}" if call["target"] else None}
        for call in owner_cfg["calls"]
    ]
    require(any(call["va"] == KNOWN_653AB_CALL and call["target"] == TARGETS["receiver_653AB"] for call in owner_calls),
            "known receiver-653AB call reachable from owner CFG")

    callsite_windows = {
        "660653AB": [caller_window(img, site) for site in direct["receiver_653AB"]],
        "66068595": [caller_window(img, site) for site in direct["receiver_68595"]],
    }
    report = {
        "status": "PASS_STATIC_RECEIVER_COMPARISON",
        "semantic_status": "PARTIAL",
        "source": {
            "file": "decompiler/sorteio_original/MSVBVM60.DLL",
            "size": len(img.data),
            "git_blob_sha1": digest,
            "sha256": hashlib.sha256(img.data).hexdigest(),
            "image_base": f"{img.base:08X}",
        },
        "direct_call_sites": {
            name: [f"{site:08X}" for site in sites] for name, sites in direct.items()
        },
        "dispatch_cell_687A4": {
            "raw_pointer_reference_count": len(pointer_sites),
            "raw_pointer_reference_sites": [f"{site:08X}" for site in pointer_sites],
            "possible_memory_operand_count": len(operand_sites),
            "possible_memory_operands": operand_sites,
            "instruction_boundary_and_reachability_proven": False,
        },
        "target_cfgs": target_cfgs,
        "known_owner_66059C7D": {
            "cfg_instructions": len(owner_cfg["instructions"]),
            "cfg_edges": len(owner_cfg["edges"]),
            "stops": owner_cfg["stops"],
            "budget_exhausted": owner_cfg["budget_exhausted"],
            "calls": owner_calls,
            "esi_source_instruction": f"{0x66059C80:08X}",
            "same_esi_as_660653AB_this": True,
            "basis": "R98 path-sensitive proof; same owner CFG revalidated from original DLL bytes",
        },
        "direct_callsite_windows": callsite_windows,
        "receiver_identity": {
            "same_instance_660653AB_vs_66068595": False,
            "reason": "The 660653AB path has a proven ESI source for ECX=this; the four 66068595 callsites still require per-caller reaching-definition and ownership analysis. Matching +30h layout is not instance identity.",
        },
        "safety": "Static PE bytes only. No EXE/DLL/COM execution and no memory dump.",
    }
    (out / "receiver-instance.json").write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    (out / "summary.json").write_text(json.dumps({
        "status": report["status"],
        "semantic_status": report["semantic_status"],
        "direct_call_sites": report["direct_call_sites"],
        "dispatch_cell_687A4": {
            "raw_pointer_reference_count": len(pointer_sites),
            "possible_memory_operand_count": len(operand_sites),
        },
        "field_30_accesses": {
            name: item["field_30_accesses"] for name, item in target_cfgs.items()
        },
        "receiver_identity_confirmed": False,
    }, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(json.dumps(report["receiver_identity"], indent=2))


if __name__ == "__main__":
    main()
