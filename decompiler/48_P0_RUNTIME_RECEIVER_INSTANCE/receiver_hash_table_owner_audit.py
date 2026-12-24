#!/usr/bin/env python3
"""Static owner/array provenance for the MSVBVM60 three-field metadata hash table."""
from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import struct
import sys

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "_deps"))
sys.path.insert(0, str(ROOT / "decompiler/31_P0_OWNERSHIP"))
import capstone
from ownership_review import PEImage, require, structural_cfg

SOURCE_SIZE = 1_386_496
SOURCE_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
SOURCE_BLOB = "794c35890febf980e4d86402a72bb58d83139110"
FIELD_OFFSETS_TO_SCAN = {0x0E, 0x12, 0x21, 0x25}


def git_blob_sha(data: bytes) -> str:
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()


def pe_sections(img: PEImage):
    data = img.data
    peoff = struct.unpack_from("<I", data, 0x3C)[0]
    count = struct.unpack_from("<H", data, peoff + 6)[0]
    optional_size = struct.unpack_from("<H", data, peoff + 20)[0]
    first = peoff + 24 + optional_size
    result = []
    for i in range(count):
        off = first + i * 40
        name = data[off:off + 8].split(b"\0", 1)[0].decode("ascii", "replace")
        virtual_size, rva, raw_size, raw_off = struct.unpack_from("<IIII", data, off + 8)
        flags = struct.unpack_from("<I", data, off + 36)[0]
        if raw_off + raw_size <= len(data):
            result.append({
                "name": name, "rva": rva, "raw_size": raw_size,
                "raw_offset": raw_off, "executable": bool(flags & 0x20000000),
                "data": data[raw_off:raw_off + min(raw_size, virtual_size or raw_size)],
            })
    return result


def direct_call_xrefs(img: PEImage, target: int):
    hits = []
    for section in pe_sections(img):
        if not section["executable"]:
            continue
        raw = section["data"]
        base = img.base + section["rva"]
        for pos in range(max(0, len(raw) - 4)):
            if raw[pos] != 0xE8:
                continue
            dest = (base + pos + 5 + struct.unpack_from("<i", raw, pos + 1)[0]) & 0xFFFFFFFF
            if dest == target:
                hits.append(f"{base + pos:08X}")
    return sorted(hits)


def absolute_refs(img: PEImage, targets: list[int]):
    result = {}
    for target in targets:
        needle = struct.pack("<I", target)
        refs = []
        for section in pe_sections(img):
            raw = section["data"]
            pos = 0
            while True:
                hit = raw.find(needle, pos)
                if hit < 0:
                    break
                refs.append(f"{img.base + section['rva'] + hit:08X}")
                pos = hit + 1
        result[f"{target:08X}"] = sorted(refs)
    return result


def scan_member_operands(img: PEImage):
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    counts = {f"0x{x:02X}": 0 for x in sorted(FIELD_OFFSETS_TO_SCAN)}
    examples = {k: [] for k in counts}
    indirect_calls = []
    for section in pe_sections(img):
        if not section["executable"]:
            continue
        base = img.base + section["rva"]
        for ins in md.disasm(section["data"], base):
            for op_index, op in enumerate(ins.operands):
                if op.type != capstone.x86.X86_OP_MEM or op.mem.disp not in FIELD_OFFSETS_TO_SCAN:
                    continue
                key = f"0x{op.mem.disp:02X}"
                counts[key] += 1
                record = {
                    "va": f"{ins.address:08X}", "bytes": bytes(ins.bytes).hex(),
                    "mnemonic": ins.mnemonic, "op_str": ins.op_str,
                    "operand_index": op_index, "base": ins.reg_name(op.mem.base),
                    "index": ins.reg_name(op.mem.index), "disp": op.mem.disp,
                }
                if len(examples[key]) < 100:
                    examples[key].append(record)
                if ins.mnemonic in ("call", "jmp"):
                    indirect_calls.append(record)
    return {
        "candidate_displacements": [f"0x{x:02X}" for x in sorted(FIELD_OFFSETS_TO_SCAN)],
        "memory_operand_counts": counts,
        "memory_operand_examples_capped_at_100_per_disp": examples,
        "indirect_call_jmp_candidates": indirect_calls,
        "scope": "linear Capstone decode of executable sections; not a full path-sensitive dataflow proof",
    }


def cfg_slice(img: PEImage, entry: int, end: int):
    cfg = structural_cfg(img, entry, [(entry, end)], budget=10000)
    return {
        "entry": f"{entry:08X}", "range_end_exclusive": f"{end:08X}",
        "instruction_count": len(cfg["instructions"]), "edge_count": len(cfg["edges"]),
        "instructions": {f"{int(k):08X}": v for k, v in cfg["instructions"].items()},
        "edges": [[f"{a:08X}", f"{b:08X}"] for a, b in cfg["edges"]],
        "stops": [[f"{a:08X}", reason] for a, reason in cfg["stops"]],
        "budget_exhausted": cfg["budget_exhausted"],
    }


def run_audit(source: pathlib.Path | None = None):
    source = source or ROOT / "decompiler/sorteio_original/MSVBVM60.DLL"
    img = PEImage(source)
    digest = hashlib.sha256(img.data).hexdigest()
    require(len(img.data) == SOURCE_SIZE, "MSVBVM60.DLL size mismatch")
    require(digest == SOURCE_SHA256, "MSVBVM60.DLL SHA-256 mismatch")
    require(git_blob_sha(img.data) == SOURCE_BLOB, "MSVBVM60.DLL Git blob mismatch")

    owner_cfg = cfg_slice(img, 0x66004933, 0x66004A52)
    secondary_cfg = cfg_slice(img, 0x66009AF7, 0x66009BD2)
    owner_sites = {int(x, 16) for x in owner_cfg["instructions"]}
    secondary_sites = {int(x, 16) for x in secondary_cfg["instructions"]}
    require({0x660049C5, 0x660049D8}.issubset(owner_sites), "primary registration callsites not reachable from 66004933")
    require({0x66009B67, 0x66009B95}.issubset(secondary_sites), "secondary registration callsites not reachable from 66009AF7")

    xrefs = {
        "owner_66004933": direct_call_xrefs(img, 0x66004933),
        "secondary_initializer_66009AF7": direct_call_xrefs(img, 0x66009AF7),
        "copy_helper_66009BD3": direct_call_xrefs(img, 0x66009BD3),
        "receiver_method_66068595": direct_call_xrefs(img, 0x66068595),
        "refcount_path_660653AB": direct_call_xrefs(img, 0x660653AB),
        "generic_hash_helper_66004AC5": direct_call_xrefs(img, 0x66004AC5),
    }
    require("66003D53" in xrefs["owner_66004933"], "primary owner caller 66003D53 missing")
    require("66009A1D" in xrefs["secondary_initializer_66009AF7"], "secondary owner caller 66009A1D missing")
    require({"6605A060", "6605A34C", "66009D59"}.issubset(set(xrefs["copy_helper_66009BD3"])),
            "expected shared-array copy helper callers missing")

    descriptor = img.read_raw(0x6610EC40, 12)
    require(descriptor is not None and descriptor[:6] == bytes.fromhex("210e01040404"),
            "hash-table descriptor header mismatch")
    member_scan = scan_member_operands(img)
    globals_refs = absolute_refs(img, [0x6610EC40, 0x6610EC50, 0x6610EC54, 0x6610EC58, 0x6610F160])

    report = {
        "status": "PASS_STATIC_HASH_TABLE_OWNER_AND_ARRAY_PROVENANCE",
        "source": {
            "file": source.name, "size": len(img.data), "sha256": digest,
            "git_blob_sha1": git_blob_sha(img.data),
        },
        "primary_initializer_66004933": {
            "direct_caller": "66003D53",
            "count_source": "WORD PTR [[6610E76C] + 0x48], loaded at 66003D49-66003D52",
            "allocation": "two count*4 byte arrays allocated through IAT slot 660010D0",
            "loop": {"first_index": 16, "index_step": 1, "tuple_offset_first": "0x40", "tuple_offset_step": "0x04"},
            "tuple_for_first_array": ["tuple_offset", "66068653", "index"],
            "tuple_for_second_array": ["tuple_offset", "66068685", "index"],
            "returned_node_pointer_arrays": {
                "6610EC50": "first allocation; returned hash-entry payload pointers for 66068653",
                "6610EC58": "second allocation; returned hash-entry payload pointers for 66068685",
                "6610EC54": "count",
            },
            "owner_cfg": owner_cfg,
        },
        "secondary_initializer_66009AF7": {
            "direct_caller": "66009A1D",
            "count_source": "return value from helper 66008CE1",
            "first_table": "6610EC40",
            "first_tuple": ["tuple_offset starting 0x40, increment 0x04", "66067109", "index starting 16, increment 1"],
            "second_table": "6610F160",
            "second_tuple": ["0xE8", "0x20", "0x00"],
            "result_array": "allocated array stored at [argument_1 + 0x108]",
            "owner_cfg": secondary_cfg,
        },
        "hash_table": {
            "descriptor_va": "6610EC40",
            "descriptor_header_hex": descriptor.hex(),
            "key_field_offsets": [descriptor[0], descriptor[1], descriptor[2]],
            "key_field_widths": [descriptor[3], descriptor[4], descriptor[5]],
            "helper_va": "66004AC5",
            "hash_va": "66004B13",
            "lookup_va": "66004B30",
            "insert_or_expand_va": "66004BA4",
            "hash": "sum of the three DWORD key fields modulo 0x35 (53)",
            "return_pointer": "node payload pointer at node_base + 4",
            "interpretation": "generic three-field hash/interner table; callback invocation is not established",
        },
        "array_copy_and_cleanup": {
            "copy_helper_va": "66009BD3",
            "copy_semantics": "if *arg1 differs from shared target, REP MOVSD copies arg3 DWORDs; then *arg1 is set to arg2; RET 0x0C",
            "copy_helper_callers": xrefs["copy_helper_66009BD3"],
            "shared_array_660EC50_consumers": ["6605A060", "6605A34C"],
            "shared_array_660EC58_consumers": ["66009D59"],
            "cleanup_va": "6600EA20",
            "cleanup_semantics": "frees and clears the two global array pointers",
        },
        "global_absolute_references": globals_refs,
        "member_offset_scan": member_scan,
        "related_receivers": {
            "660653AB": "decrements [ECX+8]; when the count reaches zero and flag conditions permit, calls 66059C7D",
            "66068595": "method receiving ECX; reads receiver+0x30 and fields of the pointed object",
            "66068653": "loads [arg1] into ECX and calls 66068595; HRESULT failure path writes through argument 2",
            "66068685": "companion wrapper; tests object flags and calls 66064762/66063F3B; DISP_E_EXCEPTION path uses error-info helpers",
            "shared_layout_evidence": "both 660653AB and 66068595 access receiver+0x30; this is layout similarity, not object identity",
        },
        "direct_call_xrefs": xrefs,
        "callback_invocation_confirmed": False,
        "same_instance_identity_confirmed": False,
        "semantic_equivalence": False,
        "limits": [
            "The three key fields are descriptor/hash-table keys; no COM interface or event-sink identity is assigned.",
            "The returned per-index node pointers are copied into object fields, but their final invocation/dispatch consumer is not identified.",
            "Linear member-offset scanning is not path-sensitive and cannot prove absence of computed or register-indirect dispatch.",
            "No original PE, DLL, OCX, or TLB was executed or modified.",
        ],
    }
    return report


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--source", type=pathlib.Path, default=ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()
    if args.out.exists():
        raise SystemExit(f"output already exists: {args.out}")
    report = run_audit(args.source)
    args.out.mkdir(parents=True)
    (args.out / "hash-table-owner-array-audit.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print(json.dumps({
        "status": report["status"],
        "primary_owner": report["primary_initializer_66004933"]["direct_caller"],
        "secondary_owner": report["secondary_initializer_66009AF7"]["direct_caller"],
        "arrays": report["primary_initializer_66004933"]["returned_node_pointer_arrays"],
        "member_operand_counts": report["member_offset_scan"]["memory_operand_counts"],
        "indirect_call_jmp_candidates": len(report["member_offset_scan"]["indirect_call_jmp_candidates"]),
        "callback_invocation_confirmed": report["callback_invocation_confirmed"],
        "same_instance_identity_confirmed": report["same_instance_identity_confirmed"],
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
