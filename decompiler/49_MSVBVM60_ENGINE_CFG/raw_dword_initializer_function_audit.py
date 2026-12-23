#!/usr/bin/env python3
"""Bounded audit of constructor-shaped routines containing subtable initializers."""
import argparse
import collections
import hashlib
import json
import pathlib
import struct

import capstone
import pefile

SOURCE_SIZE = 1_386_496
SOURCE_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
IMAGE_BASE = 0x66000000
PROLOGUE = bytes.fromhex("56 8B F1")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dll", required=True, type=pathlib.Path)
    ap.add_argument("--relocation-audit", required=True, type=pathlib.Path)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()

    data = args.dll.read_bytes()
    sha = hashlib.sha256(data).hexdigest()
    assert len(data) == SOURCE_SIZE and sha == SOURCE_SHA256
    pe = pefile.PE(data=data, fast_load=False)
    assert pe.OPTIONAL_HEADER.ImageBase == IMAGE_BASE
    text_section = next(
        sec for sec in pe.sections if sec.Name.rstrip(bytes([0])) == b".text"
    )
    raw_start = text_section.PointerToRawData
    raw_end = raw_start + text_section.SizeOfRawData
    text_va = IMAGE_BASE + text_section.VirtualAddress

    evidence = json.loads(args.relocation_audit.read_text(encoding="utf-8"))
    assert evidence["status"] == "PASS_HIGHLOW_RELOCATION_BACKED_ABSOLUTE_VA_FIELDS"
    assert len(evidence["subtable_initializers"]) == 99

    template_by_site = {}
    for template in evidence["context_templates"]:
        for site in template["sites"]:
            template_by_site[site] = template["template_id"]

    initializers_by_site = collections.defaultdict(dict)
    for row in evidence["subtable_initializers"]:
        initializers_by_site[row["descriptor_site"]][row["descriptor_slot_index"]] = row

    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    routine_rows = []

    for site, anchors_by_slot in sorted(initializers_by_site.items()):
        assert set(anchors_by_slot) == {1, 7, 11}
        anchors = {
            slot: int(row["instruction_va"], 16)
            for slot, row in anchors_by_slot.items()
        }
        anchor_va = anchors[11]
        anchor_offset = raw_start + (anchor_va - text_va)

        prologue_offsets = []
        pos = data.rfind(PROLOGUE, max(raw_start, anchor_offset - 512), anchor_offset)
        while pos >= 0:
            prologue_offsets.append(pos)
            pos = data.rfind(PROLOGUE, max(raw_start, anchor_offset - 512), pos)

        valid_candidates = []
        for prologue_offset in sorted(prologue_offsets, reverse=True):
            start_va = text_va + (prologue_offset - raw_start)
            instructions = list(md.disasm(data[prologue_offset:min(raw_end, prologue_offset + 512)], start_va))
            anchor_index = next(
                (i for i, insn in enumerate(instructions) if insn.address == anchor_va),
                None,
            )
            if anchor_index is None:
                continue
            if anchor_index and instructions[anchor_index - 1].address + instructions[anchor_index - 1].size != anchor_va:
                continue
            ret_index = next(
                (i for i, insn in enumerate(instructions[anchor_index:], anchor_index)
                 if insn.mnemonic.startswith("ret")),
                None,
            )
            if ret_index is None:
                continue
            body = instructions[:ret_index + 1]
            if not all(anchor in {insn.address for insn in body} for anchor in anchors.values()):
                continue
            if len(body) < 3:
                continue
            if not (
                body[-3].mnemonic == "mov" and body[-3].op_str == "eax, esi"
                and body[-2].mnemonic == "pop" and body[-2].op_str == "esi"
                and body[-1].mnemonic == "ret" and body[-1].op_str == "8"
            ):
                continue
            if body[0].bytes != PROLOGUE[:1] or body[1].bytes != PROLOGUE[1:]:
                continue
            if any(left.address + left.size != right.address for left, right in zip(body, body[1:])):
                continue
            branch_count = sum(insn.group(capstone.CS_GRP_JUMP) for insn in body)
            if branch_count:
                continue

            direct_calls = []
            for insn in body:
                if insn.mnemonic == "call" and insn.operands and insn.operands[0].type == capstone.x86.X86_OP_IMM:
                    direct_calls.append({
                        "site": f"{insn.address:08X}",
                        "target": f"{insn.operands[0].imm & 0xFFFFFFFF:08X}",
                    })

            valid_candidates.append({
                "start": start_va,
                "end": body[-1].address + body[-1].size,
                "size": body[-1].address + body[-1].size - start_va,
                "instruction_count": len(body),
                "anchor_index": anchor_index,
                "valid_prologue_candidates": len(prologue_offsets),
                "prologue_bytes": PROLOGUE.hex().upper(),
                "epilogue": [
                    f"{body[-3].mnemonic} {body[-3].op_str}",
                    f"{body[-2].mnemonic} {body[-2].op_str}",
                    f"{body[-1].mnemonic} {body[-1].op_str}",
                ],
                "branch_instruction_count": branch_count,
                "direct_calls": direct_calls,
            })

        assert valid_candidates, f"no bounded constructor-shaped routine found for descriptor {site}"
        chosen = max(valid_candidates, key=lambda item: item["start"])
        routine_rows.append({
            "descriptor_site": site,
            "template_id": template_by_site[site],
            "initializer_instruction_vas": {
                str(slot): f"{address:08X}" for slot, address in sorted(anchors.items())
            },
            **chosen,
        })

    starts = {row["start"] for row in routine_rows}
    assert len(routine_rows) == 33 and len(starts) == 33
    assert sum(len(row["direct_calls"]) for row in routine_rows) == 69
    intervals = sorted((row["start"], row["end"]) for row in routine_rows)
    assert all(left[1] <= right[0] for left, right in zip(intervals, intervals[1:]))

    internal_call_counts = collections.Counter()
    for row in routine_rows:
        for call in row["direct_calls"]:
            target = int(call["target"], 16)
            if target in starts:
                internal_call_counts[f"{target:08X}"] += 1
    assert internal_call_counts == collections.Counter({
        "66033014": 25,
        "66081AEB": 4,
        "660693AC": 2,
        "66044389": 1,
    })

    # Search all raw-backed .text bytes for exact E8 rel32 encodings targeting
    # the 33 candidate entries. Outside the bounded routine bodies these remain
    # callsite candidates until their caller instruction boundaries are anchored.
    text_bytes = data[raw_start:raw_end]
    direct_call_reference_rows = []
    for offset in range(0, len(text_bytes) - 4):
        if text_bytes[offset] != 0xE8:
            continue
        site_va = text_va + offset
        relative = struct.unpack_from("<i", text_bytes, offset + 1)[0]
        target_va = (site_va + 5 + relative) & 0xFFFFFFFF
        if target_va not in starts:
            continue
        decoded = list(md.disasm(text_bytes[offset:offset + 5], site_va, count=1))
        assert len(decoded) == 1 and decoded[0].size == 5 and decoded[0].mnemonic == "call"
        assert (decoded[0].operands[0].imm & 0xFFFFFFFF) == target_va
        inside = any(row["start"] <= site_va < row["end"] for row in routine_rows)
        direct_call_reference_rows.append({
            "site": f"{site_va:08X}",
            "target": f"{target_va:08X}",
            "inside_bounded_routine_candidate": inside,
            "instruction_boundary_proven": inside,
            "evidence": "linear-routine-instruction" if inside else "exact-E8-rel32-byte-pattern-and-Capstone-decode-only",
        })

    internal_reference_count = sum(row["inside_bounded_routine_candidate"] for row in direct_call_reference_rows)
    external_reference_count = len(direct_call_reference_rows) - internal_reference_count
    target_reference_counts = collections.Counter(row["target"] for row in direct_call_reference_rows)
    assert len(direct_call_reference_rows) == 63
    assert internal_reference_count == 32 and external_reference_count == 31
    assert {int(target, 16) for target in target_reference_counts} == starts
    assert sum(target_reference_counts.values()) == 63

    report = {
        "status": "PASS_33_CONSTRUCTOR_SHAPED_ROUTINE_CANDIDATES",
        "semantic_status": "33_DISTINCT_LINEAR_ROUTINE_CANDIDATES_WITH_SHARED_PROLOGUE_EPILOGUE_AND_99_SUBTABLE_INITIALIZERS; FINAL_FUNCTION_BOUNDARIES_AND_CLASS_IDENTITIES_REMAIN_UNPROVEN",
        "source": {"size": len(data), "sha256": sha, "image_base": f"{IMAGE_BASE:08X}"},
        "routine_candidate_count": len(routine_rows),
        "unique_routine_start_count": len(starts),
        "all_candidates_have_prologue_56_8B_F1": True,
        "all_candidates_have_epilogue_MOV_EAX_ESI_POP_ESI_RET8": True,
        "all_candidates_are_linear_without_direct_branch_instructions": True,
        "initializer_instruction_count": sum(len(row["initializer_instruction_vas"]) for row in routine_rows),
        "direct_call_instruction_count": sum(len(row["direct_calls"]) for row in routine_rows),
        "internal_constructor_call_edges": [
            {"target": target, "count": count}
            for target, count in sorted(internal_call_counts.items(), key=lambda item: (-item[1], item[0]))
        ],
        "direct_call_reference_scan": {
            "exact_e8_rel32_references_to_candidate_entries": len(direct_call_reference_rows),
            "inside_bounded_routine_bodies": internal_reference_count,
            "outside_bounded_routine_bodies": external_reference_count,
            "all_33_candidate_entries_referenced": len(target_reference_counts) == 33,
            "target_reference_counts": [
                {"target": target, "count": count}
                for target, count in sorted(target_reference_counts.items(), key=lambda item: (-item[1], item[0]))
            ],
            "references": direct_call_reference_rows,
        },
        "routine_size_distribution": [
            {"bytes": size, "count": count}
            for size, count in sorted(collections.Counter(row["size"] for row in routine_rows).items())
        ],
        "routine_candidates": routine_rows,
        "interpretation": [
            "Each bounded routine candidate starts with push esi; mov esi, ecx.",
            "Each candidate contains all three verified subtable pointer initializer MOVs for one descriptor.",
            "Each candidate ends at the first linear ret 8 after those initializers with mov eax, esi; pop esi immediately before it.",
            "No direct branch instructions occur within the bounded linear extents; all 33 extents are non-overlapping.",
            "These are constructor-shaped routine candidates, not yet named functions or proven class constructors.",
            "The 32 direct calls among the candidate set show a small initializer hierarchy; object class and COM interface identities remain unknown.",
        ],
    }
    args.out.write_text(json.dumps(report, indent=2) + chr(10), encoding="utf-8")
    print(json.dumps({
        "status": report["status"],
        "routines": len(routine_rows),
        "unique_starts": len(starts),
        "initializer_instructions": report["initializer_instruction_count"],
        "direct_calls": report["direct_call_instruction_count"],
        "direct_call_references": len(direct_call_reference_rows),
        "internal_reference_count": internal_reference_count,
        "external_callsite_candidates": external_reference_count,
        "internal_constructor_call_edges": report["internal_constructor_call_edges"],
        "routine_size_distribution": report["routine_size_distribution"],
    }, indent=2))


if __name__ == "__main__":
    main()
