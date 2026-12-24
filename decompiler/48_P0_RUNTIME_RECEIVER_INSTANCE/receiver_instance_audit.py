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
    "function_entry_687A4": 0x660687A4,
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


def all_section_pointer_refs(img, target):
    """Find exact DWORD references in every PE section, preserving section classification."""
    pe = struct.unpack_from("<I", img.data, 0x3C)[0]
    count = struct.unpack_from("<H", img.data, pe + 6)[0]
    opt_size = struct.unpack_from("<H", img.data, pe + 20)[0]
    start = pe + 24 + opt_size
    needle = struct.pack("<I", target)
    refs = []
    for i in range(count):
        off = start + i * 40
        name = img.data[off:off + 8].split(bytes(1), 1)[0].decode("ascii", "replace")
        virtual_size, rva, raw_size, raw_off = struct.unpack_from("<IIII", img.data, off + 8)
        flags = struct.unpack_from("<I", img.data, off + 36)[0]
        size = min(raw_size, virtual_size or raw_size)
        raw = img.data[raw_off:raw_off + size]
        pos = 0
        while True:
            hit = raw.find(needle, pos)
            if hit < 0:
                break
            va = img.base + rva + hit
            neighbors = []
            for delta in range(-4, 5):
                cell = img.read_raw(va + delta * 4, 4)
                neighbors.append(f"{struct.unpack('<I', cell)[0]:08X}" if cell else None)
            refs.append({
                "section": name,
                "va": f"{va:08X}",
                "executable": bool(flags & 0x20000000),
                "neighbor_dwords": neighbors,
            })
            pos = hit + 1
    return refs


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



def bounded_cfg_listing(img, start, end, stop_at=None, instruction_budget=12000):
    """Reproduce the path-sensitive R98 intraprocedural CFG without following calls."""
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    pending = [start]
    seen = set()
    rows = []
    edges = []
    while pending and len(seen) < instruction_budget:
        address = pending.pop()
        while start <= address < end and address not in seen and len(seen) < instruction_budget:
            decoded = list(md.disasm(img.read_raw(address, min(15, end - address)), address, count=1))
            if not decoded:
                break
            ins = decoded[0]
            seen.add(address)
            rows.append({
                "va": f"{ins.address:08X}",
                "bytes": bytes(ins.bytes).hex(),
                "mnemonic": ins.mnemonic,
                "op_str": ins.op_str,
            })
            next_address = ins.address + ins.size
            successors = []
            if ins.group(cs.CS_GRP_RET):
                successors = []
            elif ins.group(cs.CS_GRP_JUMP):
                target = next((op.imm for op in ins.operands if op.type == cs.x86.X86_OP_IMM), None)
                if target is not None and start <= target < end:
                    successors.append(target)
                if ins.mnemonic not in ("jmp", "ljmp") and start <= next_address < end:
                    successors.append(next_address)
            elif ins.mnemonic.startswith("call"):
                if start <= next_address < end:
                    successors.append(next_address)
            elif start <= next_address < end:
                successors.append(next_address)
            for successor in successors:
                edges.append({"from": f"{ins.address:08X}", "to": f"{successor:08X}"})
            if stop_at is not None and ins.address == stop_at:
                break
            if ins.group(cs.CS_GRP_RET) or ins.mnemonic.startswith("ret") or ins.mnemonic in ("int3", "ud2"):
                break
            if ins.group(cs.CS_GRP_JUMP):
                for successor in reversed(successors):
                    if successor not in seen:
                        pending.append(successor)
                break
            address = next_address
    rows.sort(key=lambda item: int(item["va"], 16))
    unique_edges = {(e["from"], e["to"]) for e in edges}
    return {
        "instructions": rows,
        "edges": [{"from": a, "to": b} for a, b in sorted(unique_edges)],
        "reached_stop": stop_at is not None and stop_at in seen,
        "instruction_count": len(rows),
        "budget_exhausted": len(seen) >= instruction_budget and bool(pending),
    }


def find_path(edges, start, goal):
    adjacency = {}
    for edge in edges:
        adjacency.setdefault(edge["from"], []).append(edge["to"])
    queue = [start]
    previous = {start: None}
    for node in queue:
        if node == goal:
            break
        for successor in adjacency.get(node, []):
            if successor not in previous:
                previous[successor] = node
                queue.append(successor)
    if goal not in previous:
        return []
    path = []
    node = goal
    while node is not None:
        path.append(node)
        node = previous[node]
    return list(reversed(path))


def writes_reg(row, reg):
    mnemonic = row["mnemonic"].lower()
    operands = row["op_str"].strip().lower()
    dst = operands.split(",", 1)[0].strip() if "," in operands else operands
    return dst == reg and mnemonic not in ("cmp", "test", "push")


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

    pointer_sites = all_section_pointer_refs(img, TARGETS["function_entry_687A4"])
    release_pointer_sites = all_section_pointer_refs(img, TARGETS["receiver_653AB"])
    receiver_pointer_sites = all_section_pointer_refs(img, TARGETS["receiver_68595"])
    require(img.read_raw(0x660687A4, 3) == bytes.fromhex("558BEC"), "660687A4 function prologue")
    require(not release_pointer_sites and not receiver_pointer_sites,
            "660653AB/66068595 have no exact DWORD pointer references in PE sections")
    require(all(
        ref["neighbor_dwords"][2:5] == ["6606873C", "66068770", "660687A4"]
        and ref["neighbor_dwords"][8] == "66068854"
        for ref in pointer_sites
    ), "660687A4 repeated nine-DWORD table context")
    operand_sites = operand_candidates(img, TARGETS["function_entry_687A4"])

    target_cfgs = {
        "660653AB": cfg_report(img, TARGETS["receiver_653AB"], 0x180),
        "66068595": cfg_report(img, TARGETS["receiver_68595"], 0x180),
    }
    cfg_continuation = bounded_cfg_listing(
        img, KNOWN_CALLER, KNOWN_653AB_CALL + 5, stop_at=0x6605A045
    )
    cfg_first_callee = bounded_cfg_listing(
        img, KNOWN_CALLER, 0x66059D15, stop_at=0x66059D10
    )
    path_continuation = find_path(cfg_continuation["edges"], f"{KNOWN_CALLER:08X}", "6605A045")
    path_first_callee = find_path(cfg_first_callee["edges"], f"{KNOWN_CALLER:08X}", "66059D10")
    by_va = {row["va"]: row for row in cfg_continuation["instructions"]}
    continuation_rows = [by_va[va] for va in path_continuation if va in by_va]
    first_by_va = {row["va"]: row for row in cfg_first_callee["instructions"]}
    first_rows = [first_by_va[va] for va in path_first_callee if va in first_by_va]
    esi_defs_continuation = [row for row in continuation_rows if writes_reg(row, "esi")]
    esi_defs_first = [row for row in first_rows if writes_reg(row, "esi")]
    require(cfg_continuation["reached_stop"] and cfg_first_callee["reached_stop"],
            "R98 path-sensitive owner CFG reaches both call paths")
    require(path_continuation and path_first_callee, "R98 owner CFG paths")
    require([row["va"] for row in esi_defs_continuation] == ["66059C80"],
            "ESI redefinition on path to 660653AB")
    require([row["va"] for row in esi_defs_first] == ["66059C80"],
            "ESI redefinition on path to 6605B67C")
    require("66059F01" in path_continuation and "66059D0F" in path_first_callee,
            "R98 path anchors")
    r98 = {
        "cfg_reaches_6605A045": cfg_continuation["reached_stop"],
        "cfg_reaches_66059D10": cfg_first_callee["reached_stop"],
        "path_to_6605A045": path_continuation,
        "path_to_66059D10": path_first_callee,
        "esi_definitions_on_path_to_6605A045": esi_defs_continuation,
        "esi_definitions_on_path_to_66059D10": esi_defs_first,
    }

    owner_68653 = bounded_cfg_listing(img, 0x66068653, 0x66068660, stop_at=0x6606865B)
    owner_6873C = bounded_cfg_listing(img, 0x6606873C, 0x6606874B, stop_at=0x66068746)
    owner_68770 = bounded_cfg_listing(img, 0x66068770, 0x6606877F, stop_at=0x6606877A)
    owner_687A4 = bounded_cfg_listing(img, 0x660687A4, 0x660687B5, stop_at=0x660687B0)
    require(all(cfg["reached_stop"] for cfg in (owner_68653, owner_6873C, owner_68770, owner_687A4)),
            "all four direct 66068595 caller owner CFGs")
    for address, raw in (
        (0x66068655, "8b7c240c"), (0x66068659, "8b0f"), (0x6606865B, "e835ffffff"),
        (0x6606873C, "8b442404"), (0x66068740, "56"), (0x66068741, "8d70ec"),
        (0x66068744, "8bce"), (0x66068746, "e84afeffff"),
        (0x66068770, "8b442404"), (0x66068774, "56"), (0x66068775, "8d70ec"),
        (0x66068778, "8bce"), (0x6606877A, "e816feffff"),
        (0x660687A7, "8b4508"), (0x660687AB, "8d70ec"), (0x660687AE, "8bce"),
        (0x660687B0, "e8e0fdffff"),
    ):
        require(img.read_raw(address, len(bytes.fromhex(raw))) == bytes.fromhex(raw),
                f"66068595 caller anchor {address:08X}")
    callsite_owner_proofs = {
        "6606865B": {
            "owner_entry": "66068653",
            "cfg_reaches_call": owner_68653["reached_stop"],
            "receiver_expression": "ECX = DWORD PTR [DWORD PTR [ESP+0Ch]]",
            "instruction_chain": ["66068655 mov EDI,[ESP+0Ch]", "66068659 mov ECX,[EDI]"],
            "cfg_instructions": owner_68653["instructions"],
        },
        "660687B0": {
            "owner_entry": "660687A4",
            "cfg_reaches_call": owner_687A4["reached_stop"],
            "receiver_expression": "ECX = ([EBP+8] - 14h)",
            "instruction_chain": ["660687A7 mov EAX,[EBP+8]", "660687AB lea ESI,[EAX-14h]", "660687AE mov ECX,ESI"],
            "cfg_instructions": owner_687A4["instructions"],
        },
        "66068746": {
            "owner_entry": "6606873C",
            "cfg_reaches_call": owner_6873C["reached_stop"],
            "receiver_expression": "ECX = ([ESP+4] - 14h)",
            "instruction_chain": ["6606873C mov EAX,[ESP+4]", "66068740 push ESI", "66068741 lea ESI,[EAX-14h]", "66068744 mov ECX,ESI"],
            "cfg_instructions": owner_6873C["instructions"],
        },
        "6606877A": {
            "owner_entry": "66068770",
            "cfg_reaches_call": owner_68770["reached_stop"],
            "receiver_expression": "ECX = ([ESP+4] - 14h)",
            "instruction_chain": ["66068770 mov EAX,[ESP+4]", "66068774 push ESI", "66068775 lea ESI,[EAX-14h]", "66068778 mov ECX,ESI"],
            "cfg_instructions": owner_68770["instructions"],
        },
    }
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
        "function_entry_687A4": {
            "entry_bytes": img.read_raw(0x660687A4, 3).hex(),
            "raw_pointer_reference_count": len(pointer_sites),
            "raw_pointer_references": pointer_sites,
            "possible_memory_operand_count": len(operand_sites),
            "possible_memory_operands": operand_sites,
            "release_653AB_raw_pointer_reference_count": len(release_pointer_sites),
            "receiver_68595_raw_pointer_reference_count": len(receiver_pointer_sites),
            "table_context": "Every exact reference is the fifth DWORD in a repeated nine-DWORD sequence; neighbors at slots 2, 3 and 8 are 6606873C, 66068770 and 66068854.",
            "instruction_boundary_and_reachability_proven": False,
            "classification": "function entry referenced in repeated nine-DWORD pointer-table candidates; table semantics and owner classes remain unresolved",
        },
        "target_cfgs": target_cfgs,
        "known_owner_66059C7D": {
            "cfg_reaches_6605A045": r98["cfg_reaches_6605A045"],
            "cfg_reaches_66059D10": r98["cfg_reaches_66059D10"],
            "path_to_6605A045": r98["path_to_6605A045"],
            "path_to_66059D10": r98["path_to_66059D10"],
            "esi_definitions_on_path_to_6605A045": r98["esi_definitions_on_path_to_6605A045"],
            "esi_definitions_on_path_to_66059D10": r98["esi_definitions_on_path_to_66059D10"],
            "same_esi_as_660653AB_this": True,
            "basis": "validate_v97.py rerun against original DLL bytes in this audit",
        },
        "direct_callsite_windows": callsite_windows,
        "66068595_caller_owner_proofs": callsite_owner_proofs,
        "receiver_identity": {
            "same_instance_660653AB_vs_66068595": "UNRESOLVED",
            "reason": "All four 66068595 caller entries and receiver expressions are now CFG-confirmed, but their incoming argument values have not been linked to the ESI source in the 66059C7D path. Matching +30h layout and shared pointer-table membership are not instance identity.",
        },
        "safety": "Static PE bytes only. No EXE/DLL/COM execution and no memory dump.",
    }
    (out / "receiver-instance.json").write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    (out / "summary.json").write_text(json.dumps({
        "status": report["status"],
        "semantic_status": report["semantic_status"],
        "direct_call_sites": report["direct_call_sites"],
        "function_entry_687A4": {
            "entry_bytes": img.read_raw(0x660687A4, 3).hex(),
            "raw_pointer_reference_count": len(pointer_sites),
            "release_653AB_raw_pointer_reference_count": len(release_pointer_sites),
            "receiver_68595_raw_pointer_reference_count": len(receiver_pointer_sites),
            "possible_memory_operand_count": len(operand_sites),
        },
        "field_30_accesses": {
            name: item["field_30_accesses"] for name, item in target_cfgs.items()
        },
        "receiver_identity_confirmed": False,
        "same_instance_status": "UNRESOLVED",
    }, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(json.dumps(report["receiver_identity"], indent=2))


if __name__ == "__main__":
    main()
