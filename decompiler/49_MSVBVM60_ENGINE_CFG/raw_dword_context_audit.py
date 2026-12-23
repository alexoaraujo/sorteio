#!/usr/bin/env python3
"""Conservative byte-context triage for raw DWORD matches of 660687A4.

The audit reports bounded bytes and possible Capstone operand matches. It does
not infer instruction alignment, pointers, xrefs, function boundaries or reachability.
"""
import argparse
import hashlib
import json
import pathlib
import struct

import capstone
import pefile

SOURCE_SIZE = 1_386_496
SOURCE_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
SOURCE_BLOB = "794c35890febf980e4d86402a72bb58d83139110"
IMAGE_BASE = 0x66000000
TARGET = 0x660687A4
CONTEXT = 24


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dll", required=True, type=pathlib.Path)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()

    data = args.dll.read_bytes()
    sha = hashlib.sha256(data).hexdigest()
    blob = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    assert len(data) == SOURCE_SIZE and sha == SOURCE_SHA256 and blob == SOURCE_BLOB

    pe = pefile.PE(data=data, fast_load=False)
    assert pe.OPTIONAL_HEADER.ImageBase == IMAGE_BASE
    sections = []
    for sec in pe.sections:
        sections.append({
            "name": sec.Name.rstrip(b"\0").decode("ascii", "replace"),
            "va": IMAGE_BASE + sec.VirtualAddress,
            "raw_offset": sec.PointerToRawData,
            "raw_size": sec.SizeOfRawData,
            "executable": bool(sec.Characteristics & 0x20000000),
        })

    needle = struct.pack("<I", TARGET)
    hits = []
    for sec in sections:
        raw = data[sec["raw_offset"]:sec["raw_offset"] + sec["raw_size"]]
        start = 0
        while True:
            pos = raw.find(needle, start)
            if pos < 0:
                break
            start = pos + 1
            va = sec["va"] + pos
            lo, hi = max(0, pos - CONTEXT), min(len(raw), pos + 4 + CONTEXT)
            window = raw[lo:hi]
            record = {
                "site": f"{va:08X}",
                "section": sec["name"],
                "executable_section": sec["executable"],
                "offset_in_section": pos,
                "context_start": f"{sec['va'] + lo:08X}",
                "context_hex": window.hex(),
                "target_byte_offset_in_context": pos - lo,
                "candidate_operand_decodes": [],
                "neighboring_executable_address_candidates": [],
            }
            # Treat neighboring aligned DWORDs only as address-shaped candidates.
            # Executable-section membership and a decodable first instruction do
            # not prove that the field is a pointer or a valid function entry.
            for field_pos in range(lo, hi - 3, 4):
                if field_pos == pos:
                    continue
                value = struct.unpack_from("<I", raw, field_pos)[0]
                dest_sec = next((candidate for candidate in sections
                    if candidate["executable"]
                    and candidate["va"] <= value < candidate["va"] + candidate["raw_size"]), None)
                if dest_sec:
                    dest_off = dest_sec["raw_offset"] + value - dest_sec["va"]
                    md_probe = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
                    first = next(md_probe.disasm(data[dest_off:dest_off + 15], value, count=1), None)
                    record["neighboring_executable_address_candidates"].append({
                        "field_va": f"{sec['va'] + field_pos:08X}",
                        "value": f"{value:08X}",
                        "candidate_section": dest_sec["name"],
                        "first_instruction": None if first is None else {
                            "va": f"{first.address:08X}",
                            "bytes": bytes(first.bytes).hex(),
                            "mnemonic": first.mnemonic,
                            "op_str": first.op_str,
                        },
                        "pointer_or_entry_proven": False,
                    })
            if sec["executable"]:
                md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
                md.detail = True
                # Probe each possible start up to 15 bytes before the match.
                # These are candidates only; no instruction alignment is assumed.
                for back in range(16):
                    p = pos - back
                    if p < 0:
                        continue
                    insns = list(md.disasm(raw[p:min(len(raw), p + 15)], sec["va"] + p, count=1))
                    if not insns:
                        continue
                    ins = insns[0]
                    if not (ins.address <= va and va + 4 <= ins.address + ins.size):
                        continue
                    operands = []
                    for operand in ins.operands:
                        if operand.type == capstone.x86.X86_OP_IMM:
                            operands.append({"kind": "immediate", "value": f"{operand.imm & 0xffffffff:08X}"})
                        elif operand.type == capstone.x86.X86_OP_MEM:
                            operands.append({
                                "kind": "memory",
                                "base": ins.reg_name(operand.mem.base) if operand.mem.base else None,
                                "index": ins.reg_name(operand.mem.index) if operand.mem.index else None,
                                "displacement": f"{operand.mem.disp & 0xffffffff:08X}",
                            })
                    if any(
                        (op.get("kind") == "immediate" and op.get("value") == f"{TARGET:08X}")
                        or (op.get("kind") == "memory" and op.get("displacement") == f"{TARGET:08X}")
                        for op in operands
                    ):
                        candidate = {
                            "candidate_start": f"{ins.address:08X}",
                            "bytes": bytes(ins.bytes).hex(),
                            "mnemonic": ins.mnemonic,
                            "op_str": ins.op_str,
                            "operands": operands,
                            "alignment_proven": False,
                        }
                        if candidate not in record["candidate_operand_decodes"]:
                            record["candidate_operand_decodes"].append(candidate)
            hits.append(record)

    assert len(hits) == 33, f"expected 33 raw DWORD matches, found {len(hits)}"
    args.out.mkdir(parents=True, exist_ok=False)
    report = {
        "status": "PASS_RAW_DWORD_CONTEXT_EXTRACTION",
        "semantic_status": "CANDIDATE_DECODES_AND_EXECUTABLE_ADDRESS_SHAPES_ONLY_NOT_POINTER_OR_ENTRY_PROOF",
        "source": {"size": len(data), "sha256": sha, "git_blob_sha1": blob},
        "target": f"{TARGET:08X}",
        "raw_dword_occurrence_count": len(hits),
        "context_bytes_before_and_after": CONTEXT,
        "occurrences": hits,
    }
    (args.out / "raw-dword-context-audit.json").write_text(
        json.dumps(report, indent=2) + "\n", encoding="utf-8"
    )
    print(json.dumps({
        "status": report["status"],
        "semantic_status": report["semantic_status"],
        "occurrences": len(hits),
        "candidate_operand_decodes": sum(len(x["candidate_operand_decodes"]) for x in hits),
    }, indent=2))


if __name__ == "__main__":
    main()
