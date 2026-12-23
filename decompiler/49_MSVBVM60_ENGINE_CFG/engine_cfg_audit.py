#!/usr/bin/env python3
"""Byte-locked static recovery of MSVBVM60 ProcCallEngine/MethCallEngine dispatch."""
import argparse
import collections
import csv
import hashlib
import json
import pathlib
import struct
import sys

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "decompiler/31_P0_OWNERSHIP"))
from ownership_review import PEImage, require
import capstone as cs

SOURCE_BLOB = "794c35890febf980e4d86402a72bb58d83139110"
SOURCE_SIZE = 1_386_496
SOURCE_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
PROC = 0x660FD05D
METH = 0x66103C99
SHARED = 0x660FD06C
PROC_SIZE = 551
METH_SIZE = 14
TABLE = 0x660FD530
TABLE_ENTRIES = 256


def require_blob(img):
    data = img.data
    git_sha = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    sha256 = hashlib.sha256(data).hexdigest()
    require(len(data) == SOURCE_SIZE, "MSVBVM60 size")
    require(git_sha == SOURCE_BLOB, "MSVBVM60 Git blob")
    require(sha256 == SOURCE_SHA256, "MSVBVM60 SHA-256")
    require(img.base == 0x66000000, "MSVBVM60 image base")
    return {"size": len(data), "git_blob_sha1": git_sha, "sha256": sha256, "image_base": f"{img.base:08X}"}


def pe_sections(img):
    pe = struct.unpack_from("<I", img.data, 0x3C)[0]
    count = struct.unpack_from("<H", img.data, pe + 6)[0]
    opt_size = struct.unpack_from("<H", img.data, pe + 20)[0]
    start = pe + 24 + opt_size
    sections = []
    for i in range(count):
        off = start + i * 40
        name = img.data[off:off + 8].split(bytes(1), 1)[0].decode("ascii", "replace")
        virtual_size, rva, raw_size, raw_off = struct.unpack_from("<IIII", img.data, off + 8)
        flags = struct.unpack_from("<I", img.data, off + 36)[0]
        size = min(raw_size, virtual_size or raw_size)
        sections.append({
            "name": name,
            "base": img.base + rva,
            "rva": rva,
            "size": size,
            "raw_offset": raw_off,
            "flags": flags,
            "executable": bool(flags & 0x20000000),
            "raw": img.data[raw_off:raw_off + size],
        })
    return sections


def linear_listing(img, start, size):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    raw = img.read_raw(start, size)
    require(raw is not None and len(raw) == size, f"mapped bytes at {start:08X}")
    rows = []
    for ins in md.disasm(raw, start):
        rows.append({
            "va": f"{ins.address:08X}",
            "bytes": bytes(ins.bytes).hex(),
            "mnemonic": ins.mnemonic,
            "op_str": ins.op_str,
        })
    return rows


def bounded_cfg(img, start, end, budget=12000):
    """Recover direct intra-range control flow; indirect jump-table edges stay explicit."""
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    pending = [start]
    seen = set()
    rows = []
    edges = []
    stops = []
    indirect_dispatches = []
    while pending and len(seen) < budget:
        address = pending.pop()
        while start <= address < end and address not in seen and len(seen) < budget:
            raw = img.read_raw(address, min(15, end - address))
            decoded = list(md.disasm(raw, address, count=1)) if raw else []
            if not decoded:
                stops.append({"va": f"{address:08X}", "reason": "undecodable"})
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
            if ins.group(cs.CS_GRP_RET) or ins.mnemonic.startswith("ret"):
                stops.append({"va": f"{ins.address:08X}", "reason": "return"})
                break
            if ins.group(cs.CS_GRP_JUMP):
                target = next((op.imm for op in ins.operands if op.type == cs.x86.X86_OP_IMM), None)
                if target is None:
                    indirect_dispatches.append({
                        "va": f"{ins.address:08X}",
                        "instruction": ins.mnemonic + " " + ins.op_str,
                    })
                    stops.append({"va": f"{ins.address:08X}", "reason": "indirect_jump"})
                    break
                successors = []
                if start <= target < end:
                    successors.append(target)
                else:
                    stops.append({"va": f"{ins.address:08X}", "reason": "branch_outside_range", "target": f"{target:08X}"})
                if ins.mnemonic not in ("jmp", "ljmp") and start <= next_address < end:
                    successors.append(next_address)
                for successor in successors:
                    edges.append({"from": f"{ins.address:08X}", "to": f"{successor:08X}"})
                for successor in reversed(successors):
                    if successor not in seen:
                        pending.append(successor)
                break
            if ins.mnemonic.startswith("call"):
                if start <= next_address < end:
                    edges.append({"from": f"{ins.address:08X}", "to": f"{next_address:08X}"})
                    address = next_address
                    continue
                stops.append({"va": f"{ins.address:08X}", "reason": "call_fallthrough_outside_range"})
                break
            if start <= next_address < end:
                edges.append({"from": f"{ins.address:08X}", "to": f"{next_address:08X}"})
                address = next_address
            else:
                stops.append({"va": f"{ins.address:08X}", "reason": "fallthrough_outside_range"})
                break
    rows.sort(key=lambda row: int(row["va"], 16))
    edges = sorted({(e["from"], e["to"]) for e in edges})
    return {
        "entry": f"{start:08X}",
        "range": [f"{start:08X}", f"{end:08X}"],
        "instruction_count": len(rows),
        "edges": [{"from": a, "to": b} for a, b in edges],
        "instructions": rows,
        "stops": stops,
        "indirect_dispatches": indirect_dispatches,
        "budget_exhausted": len(seen) >= budget and bool(pending),
    }


def rel32_xrefs(sections, targets):
    hits = {f"{target:08X}": [] for target in targets}
    for section in sections:
        if not section["executable"]:
            continue
        raw = section["raw"]
        for off in range(max(0, len(raw) - 4)):
            opcode = raw[off]
            if opcode not in (0xE8, 0xE9):
                continue
            site = section["base"] + off
            dest = (site + 5 + struct.unpack_from("<i", raw, off + 1)[0]) & 0xFFFFFFFF
            if dest in targets:
                hits[f"{dest:08X}"].append({
                    "site": f"{site:08X}",
                    "opcode": "CALL" if opcode == 0xE8 else "JMP",
                    "bytes": raw[off:off + 5].hex(),
                })
    return hits


def dword_refs(sections, targets):
    hits = {f"{target:08X}": [] for target in targets}
    for section in sections:
        needle_map = {struct.pack("<I", target): f"{target:08X}" for target in targets}
        for needle, label in needle_map.items():
            pos = 0
            while True:
                off = section["raw"].find(needle, pos)
                if off < 0:
                    break
                hits[label].append({
                    "section": section["name"],
                    "va": f"{section['base'] + off:08X}",
                    "executable": section["executable"],
                })
                pos = off + 1
    return hits


def handler_preview(img, target, md):
    raw = img.read_raw(target, 48)
    require(raw is not None, f"handler target mapped: {target:08X}")
    rows = []
    for ins in md.disasm(raw, target):
        rows.append({
            "va": f"{ins.address:08X}",
            "bytes": bytes(ins.bytes).hex(),
            "mnemonic": ins.mnemonic,
            "op_str": ins.op_str,
        })
        if len(rows) >= 4 or ins.group(cs.CS_GRP_RET) or (ins.group(cs.CS_GRP_JUMP) and ins.mnemonic == "jmp"):
            break
    require(rows, f"handler target decodes: {target:08X}")
    return rows



def global_dispatch_cfg(img, engine_start, engine_end, entry, table_address, table_targets, budget=50000):
    """Follow direct branches and expand the known 256-way opcode dispatch without executing code."""
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    pending = [entry]
    seen = set()
    instructions = {}
    edges = set()
    calls = []
    returns = []
    indirect_exits = []
    dispatch_sites = []
    stops = []
    while pending and len(seen) < budget:
        address = pending.pop()
        while engine_start <= address < engine_end and address not in seen and len(seen) < budget:
            raw = img.read_raw(address, 15)
            decoded = list(md.disasm(raw, address, count=1)) if raw else []
            if not decoded:
                stops.append({"va": f"{address:08X}", "reason": "undecodable"})
                break
            ins = decoded[0]
            seen.add(address)
            instructions[address] = {
                "va": f"{address:08X}",
                "bytes": bytes(ins.bytes).hex(),
                "mnemonic": ins.mnemonic,
                "op_str": ins.op_str,
            }
            next_address = ins.address + ins.size
            if ins.group(cs.CS_GRP_RET) or ins.mnemonic.startswith("ret"):
                returns.append(f"{ins.address:08X}")
                break
            if ins.group(cs.CS_GRP_JUMP):
                target = next((op.imm for op in ins.operands if op.type == cs.x86.X86_OP_IMM), None)
                if target is not None:
                    kind = "unconditional_jump" if ins.mnemonic in ("jmp", "ljmp") else "conditional_branch"
                    edges.add((ins.address, target, kind, None))
                    if engine_start <= target < engine_end:
                        pending.append(target)
                    else:
                        stops.append({"va": f"{ins.address:08X}", "reason": "branch_outside_ENGINE", "target": f"{target:08X}"})
                    if ins.mnemonic not in ("jmp", "ljmp") and engine_start <= next_address < engine_end:
                        edges.add((ins.address, next_address, "fallthrough", None))
                        pending.append(next_address)
                else:
                    table_operand = any(
                        op.type == cs.x86.X86_OP_MEM
                        and (op.mem.disp & 0xFFFFFFFF) == table_address
                        and op.mem.index != 0
                        for op in ins.operands
                    )
                    if table_operand:
                        dispatch_sites.append(f"{ins.address:08X}")
                        for opcode, dest in enumerate(table_targets):
                            edges.add((ins.address, dest, "opcode_dispatch", opcode))
                            pending.append(dest)
                    else:
                        indirect_exits.append({
                            "va": f"{ins.address:08X}",
                            "instruction": ins.mnemonic + " " + ins.op_str,
                        })
                break
            if ins.group(cs.CS_GRP_CALL) or ins.mnemonic.startswith("call"):
                target = next((op.imm for op in ins.operands if op.type == cs.x86.X86_OP_IMM), None)
                calls.append({
                    "site": f"{ins.address:08X}",
                    "target": f"{target:08X}" if target is not None else None,
                    "instruction": ins.mnemonic + " " + ins.op_str,
                })
            if engine_start <= next_address < engine_end:
                edges.add((ins.address, next_address, "fallthrough", None))
                address = next_address
            else:
                stops.append({"va": f"{ins.address:08X}", "reason": "fallthrough_outside_ENGINE"})
                break
    unique_handlers = sorted(set(table_targets))
    decoded_handlers = [target for target in unique_handlers if target in instructions]
    serial_edges = [
        {"from": f"{source:08X}", "to": f"{target:08X}", "kind": kind, "opcode": opcode}
        for source, target, kind, opcode in sorted(edges, key=lambda item: (item[0], item[1], item[2], -1 if item[3] is None else item[3]))
    ]
    return {
        "entry": f"{entry:08X}",
        "engine_range": [f"{engine_start:08X}", f"{engine_end:08X}"],
        "instruction_count": len(instructions),
        "edge_count": len(serial_edges),
        "instructions": [instructions[address] for address in sorted(instructions)],
        "edges": serial_edges,
        "dispatch_sites": sorted(set(dispatch_sites)),
        "dispatch_edge_count": sum(1 for edge in serial_edges if edge["kind"] == "opcode_dispatch"),
        "unique_handler_count": len(unique_handlers),
        "decoded_handler_entry_count": len(decoded_handlers),
        "undecoded_handler_entries": [f"{target:08X}" for target in unique_handlers if target not in instructions],
        "calls": calls,
        "returns": returns,
        "indirect_exits": indirect_exits,
        "stops": stops,
        "budget_exhausted": len(seen) >= budget and bool(pending),
        "scope": "Static intrasection CFG with 256 explicit opcode dispatch edges; calls are recorded but not followed.",
    }



def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()
    out = args.out.resolve()
    require(not out.exists() and not out.is_relative_to(ROOT), "fresh output outside repository")
    out.mkdir(parents=True)

    img = PEImage(ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    source = require_blob(img)
    sections = pe_sections(img)
    engine = next(section for section in sections if section["name"] == "ENGINE")
    engine_start = engine["base"]
    engine_end = engine_start + engine["size"]
    require(engine_start == 0x660FD000, "ENGINE section base")

    proc_raw = img.read_raw(PROC, PROC_SIZE)
    meth_raw = img.read_raw(METH, METH_SIZE)
    require(proc_raw is not None and len(proc_raw) == PROC_SIZE, "ProcCallEngine raw range")
    require(meth_raw is not None and len(meth_raw) == METH_SIZE, "MethCallEngine raw range")
    proc_linear = linear_listing(img, PROC, PROC_SIZE)
    meth_linear = linear_listing(img, METH, METH_SIZE)
    require(len(meth_linear) == 3, "MethCallEngine is three instructions")
    require(meth_linear[-1]["va"] == "66103CA2" and meth_linear[-1]["mnemonic"] == "jmp",
            "MethCallEngine tail jump")
    require(img.read_raw(0x66103CA2, 5) == bytes.fromhex("e9c593ffff"), "MethCallEngine jump bytes")
    require(0x660FD06C == PROC + 0x0F, "shared entry offset")

    proc_cfg = bounded_cfg(img, PROC, PROC + PROC_SIZE)
    require(proc_cfg["indirect_dispatches"], "ProcCallEngine indirect dispatch")
    require(any(item["va"] == "660FD156" and "660fd530" in item["instruction"].lower()
                for item in proc_cfg["indirect_dispatches"]), "dispatch through table 660FD530")

    table_raw = img.read_raw(TABLE, TABLE_ENTRIES * 4)
    require(table_raw is not None and len(table_raw) == 1024, "256-entry opcode table")
    opcodes = []
    groups = collections.defaultdict(list)
    for opcode in range(TABLE_ENTRIES):
        target = struct.unpack_from("<I", table_raw, opcode * 4)[0]
        require(engine_start <= target < engine_end, f"opcode {opcode:02X} target in ENGINE")
        groups[target].append(opcode)
        opcodes.append({"opcode": opcode, "opcode_hex": f"{opcode:02X}", "target": f"{target:08X}"})
    require(len(groups) == 252, "252 unique opcode handlers")
    duplicates = {
        f"{target:08X}": opcodes_for_target
        for target, opcodes_for_target in groups.items()
        if len(opcodes_for_target) > 1
    }
    require(duplicates == {
        "660FEBA7": [0, 2],
        "6610393B": [1, 3],
        "660FD38F": [11, 94],
        "6610005E": [62, 81],
    }, "four duplicate opcode handler pairs")

    engine_cfg = global_dispatch_cfg(
        img, engine_start, engine_end, PROC, TABLE,
        [struct.unpack_from("<I", table_raw, opcode * 4)[0] for opcode in range(TABLE_ENTRIES)],
    )
    require(engine_cfg["dispatch_sites"], "global CFG reaches opcode dispatch")
    require(engine_cfg["decoded_handler_entry_count"] == 252,
            "all 252 unique opcode handler entries decoded from dispatch graph")
    require(not engine_cfg["budget_exhausted"], "global ENGINE CFG instruction budget")

    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    handler_rows = []
    for target in sorted(groups):
        handler_rows.append({
            "target": f"{target:08X}",
            "opcodes": groups[target],
            "opcode_count": len(groups[target]),
            "preview": handler_preview(img, target, md),
        })

    xref_targets = [PROC, METH, SHARED, TABLE]
    xrefs = {
        "relative_call_jump_xrefs": rel32_xrefs(sections, xref_targets),
        "exact_dword_refs": dword_refs(sections, xref_targets),
    }
    report = {
        "status": "PASS_STATIC_ENGINE_ENTRY_AND_DISPATCH_RECOVERY",
        "semantic_status": "STRUCTURE_RECOVERED_SEMANTICS_PARTIAL",
        "source": source,
        "entries": {
            "ProcCallEngine": {
                "entry": f"{PROC:08X}",
                "raw_size": PROC_SIZE,
                "linear_instruction_count": len(proc_linear),
                "raw_bytes": proc_raw.hex(),
                "linear_listing": proc_linear,
                "bounded_cfg_before_indirect_dispatch": proc_cfg,
            },
            "MethCallEngine": {
                "entry": f"{METH:08X}",
                "raw_size": METH_SIZE,
                "instruction_count": len(meth_linear),
                "raw_bytes": meth_raw.hex(),
                "listing": meth_linear,
                "tail_jump_target": f"{SHARED:08X}",
            },
            "shared_body_entry": {
                "address": f"{SHARED:08X}",
                "offset_from_ProcCallEngine": SHARED - PROC,
                "first_instruction": linear_listing(img, SHARED, 7)[0],
            },
        },
        "engine_dispatch_cfg_summary": {
            "instruction_count": engine_cfg["instruction_count"],
            "edge_count": engine_cfg["edge_count"],
            "dispatch_sites": engine_cfg["dispatch_sites"],
            "dispatch_edge_count": engine_cfg["dispatch_edge_count"],
            "unique_handler_count": engine_cfg["unique_handler_count"],
            "decoded_handler_entry_count": engine_cfg["decoded_handler_entry_count"],
            "call_count": len(engine_cfg["calls"]),
            "return_count": len(engine_cfg["returns"]),
            "budget_exhausted": engine_cfg["budget_exhausted"],
        },
        "dispatch": {
            "table_address": f"{TABLE:08X}",
            "table_bytes": len(table_raw),
            "opcode_count": TABLE_ENTRIES,
            "unique_handler_count": len(groups),
            "duplicate_groups": duplicates,
            "all_targets_within_ENGINE": True,
        "engine_cfg_instruction_count": engine_cfg["instruction_count"],
        "engine_cfg_edge_count": engine_cfg["edge_count"],
        "engine_cfg_dispatch_sites": engine_cfg["dispatch_sites"],
        "engine_cfg_dispatch_edge_count": engine_cfg["dispatch_edge_count"],
        "decoded_handler_entry_count": engine_cfg["decoded_handler_entry_count"],
        "engine_cfg_call_count": len(engine_cfg["calls"]),
        "engine_cfg_return_count": len(engine_cfg["returns"]),
            "opcode_to_handler": opcodes,
            "handler_previews": handler_rows,
        },
        "xrefs": xrefs,
        "conclusion": (
            "MethCallEngine is a 14-byte adapter entry: it adjusts [ESP+4], sets ECX to "
            "66101E20, and tail-jumps to 660FD06C, the +0Fh shared-body entry inside "
            "ProcCallEngine. ProcCallEngine's bytecode dispatch table at 660FD530 has "
            "256 entries and 252 unique handler targets in ENGINE."
        ),
        "limits": [
            "Opcode semantics are not assigned; the table is an address map only.",
            "Indirect dispatch edges are enumerated from the 256-entry table, not executed.",
            "This is a fresh static recovery from the verified DLL, not recovery of the missing historical Ghidra checkpoint.",
            "No DLL/EXE/COM execution or process-memory dump.",
        ],
    }
    (out / "engine-dispatch-cfg.json").write_text(json.dumps(engine_cfg, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    (out / "engine-entry-readback.json").write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    (out / "opcode-handlers.json").write_text(json.dumps(handler_rows, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    with (out / "opcode-dispatch.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=["opcode", "opcode_hex", "target", "opcode_count"])
        writer.writeheader()
        for row in opcodes:
            row["opcode_count"] = len(groups[int(row["target"], 16)])
            writer.writerow(row)
    (out / "summary.json").write_text(json.dumps({
        "status": report["status"],
        "semantic_status": report["semantic_status"],
        "source": source,
        "proc_linear_instruction_count": len(proc_linear),
        "proc_cfg_instruction_count": proc_cfg["instruction_count"],
        "meth_instruction_count": len(meth_linear),
        "shared_entry": f"{SHARED:08X}",
        "dispatch_table": f"{TABLE:08X}",
        "opcode_count": TABLE_ENTRIES,
        "unique_handler_count": len(groups),
        "duplicate_groups": duplicates,
        "all_targets_within_ENGINE": True,
        "engine_cfg_instruction_count": engine_cfg["instruction_count"],
        "engine_cfg_edge_count": engine_cfg["edge_count"],
        "engine_cfg_dispatch_sites": engine_cfg["dispatch_sites"],
        "engine_cfg_dispatch_site_count": len(engine_cfg["dispatch_sites"]),
        "engine_cfg_dispatch_edge_count": engine_cfg["dispatch_edge_count"],
        "decoded_handler_entry_count": engine_cfg["decoded_handler_entry_count"],
        "engine_cfg_call_count": len(engine_cfg["calls"]),
        "engine_cfg_return_count": len(engine_cfg["returns"]),
        "engine_cfg_indirect_exit_count": len(engine_cfg["indirect_exits"]),
        "engine_cfg_stop_count": len(engine_cfg["stops"]),
        "engine_cfg_budget_exhausted": engine_cfg["budget_exhausted"],
        "relative_xrefs": xrefs["relative_call_jump_xrefs"],
    }, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(json.dumps({
        "status": report["status"],
        "proc_linear_instruction_count": len(proc_linear),
        "proc_cfg_instruction_count": proc_cfg["instruction_count"],
        "meth_instruction_count": len(meth_linear),
        "shared_entry": f"{SHARED:08X}",
        "opcode_count": TABLE_ENTRIES,
        "unique_handler_count": len(groups),
        "duplicate_groups": duplicates,
        "engine_cfg_instruction_count": engine_cfg["instruction_count"],
        "engine_cfg_edge_count": engine_cfg["edge_count"],
        "engine_cfg_dispatch_site_count": len(engine_cfg["dispatch_sites"]),
        "engine_cfg_dispatch_edge_count": engine_cfg["dispatch_edge_count"],
        "decoded_handler_entry_count": engine_cfg["decoded_handler_entry_count"],
        "engine_cfg_call_count": len(engine_cfg["calls"]),
        "engine_cfg_return_count": len(engine_cfg["returns"]),
        "engine_cfg_indirect_exit_count": len(engine_cfg["indirect_exits"]),
        "engine_cfg_stop_count": len(engine_cfg["stops"]),
        "engine_cfg_budget_exhausted": engine_cfg["budget_exhausted"],
    }, indent=2))


if __name__ == "__main__":
    main()
