#!/usr/bin/env python3
"""Verify PE HIGHLOW relocations for every DWORD slot around 660687A4."""
import argparse
import collections
import hashlib
import json
import pathlib
import struct

import pefile

SOURCE_SIZE = 1_386_496
SOURCE_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
IMAGE_BASE = 0x66000000
HIGHLOW = 3


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dll", required=True, type=pathlib.Path)
    ap.add_argument("--context", required=True, type=pathlib.Path)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()

    data = args.dll.read_bytes()
    sha = hashlib.sha256(data).hexdigest()
    assert len(data) == SOURCE_SIZE and sha == SOURCE_SHA256
    pe = pefile.PE(data=data, fast_load=False)
    assert pe.OPTIONAL_HEADER.ImageBase == IMAGE_BASE

    sections = []
    for sec in pe.sections:
        sections.append({
            "name": sec.Name.rstrip(b"\0").decode("ascii", "replace"),
            "va": IMAGE_BASE + sec.VirtualAddress,
            "raw_size": sec.SizeOfRawData,
            "executable": bool(sec.Characteristics & 0x20000000),
        })

    relocations = {}
    for block in getattr(pe, "DIRECTORY_ENTRY_BASERELOC", []):
        for entry in block.entries:
            if entry.type:
                relocations[entry.rva] = entry.type

    context = json.loads(args.context.read_text(encoding="utf-8"))
    assert context["source"]["sha256"] == SOURCE_SHA256
    assert context["target"] == "660687A4"
    assert len(context["occurrences"]) == 33

    match_rows = []
    field_rows = []
    destination_counts = collections.Counter()
    for occurrence in context["occurrences"]:
        site = int(occurrence["site"], 16)
        match_type = relocations.get(site - IMAGE_BASE)
        match_rows.append({
            "field_va": f"{site:08X}",
            "value": "660687A4",
            "relocation_type": match_type,
            "relocation_name": "IMAGE_REL_BASED_HIGHLOW" if match_type == HIGHLOW else None,
            "absolute_va_relocation_proven": match_type == HIGHLOW,
        })

        context_bytes = bytes.fromhex(occurrence["context_hex"])
        context_start = int(occurrence["context_start"], 16)
        target_offset = occurrence["target_byte_offset_in_context"]
        assert len(context_bytes) == 52 and target_offset == 24
        for offset in range(0, len(context_bytes) - 3, 4):
            if offset == target_offset:
                continue
            value = struct.unpack_from("<I", context_bytes, offset)[0]
            field_va = context_start + offset
            relocation_type = relocations.get(field_va - IMAGE_BASE)
            destination_section = next((sec for sec in sections
                if sec["executable"] and sec["va"] <= value < sec["va"] + sec["raw_size"]), None)
            destination_counts[f"{value:08X}"] += 1
            field_rows.append({
                "occurrence_site": occurrence["site"],
                "field_va": f"{field_va:08X}",
                "value": f"{value:08X}",
                "relocation_type": relocation_type,
                "relocation_name": "IMAGE_REL_BASED_HIGHLOW" if relocation_type == HIGHLOW else None,
                "absolute_va_relocation_proven": relocation_type == HIGHLOW,
                "destination_section": destination_section["name"] if destination_section else None,
                "destination_is_executable_raw_backed": destination_section is not None,
            })

    highlow_matches = sum(x["relocation_type"] == HIGHLOW for x in match_rows)
    highlow_fields = sum(x["relocation_type"] == HIGHLOW for x in field_rows)
    executable_destinations = sum(x["destination_is_executable_raw_backed"] for x in field_rows)
    zero_unrelocated_fields = sum(x["value"] == "00000000" and x["relocation_type"] is None for x in field_rows)
    assert highlow_matches == 33, f"expected 33 HIGHLOW target fields, got {highlow_matches}"
    assert len(field_rows) == 396, f"expected 396 neighboring DWORD slots, got {len(field_rows)}"
    assert highlow_fields == 363, f"expected 363 HIGHLOW neighboring fields, got {highlow_fields}"
    assert executable_destinations == 363, f"expected 363 executable raw-backed destinations, got {executable_destinations}"
    assert zero_unrelocated_fields == 33, f"expected 33 zero/unrelocated slots, got {zero_unrelocated_fields}"
    assert highlow_fields + zero_unrelocated_fields == len(field_rows)

    report = {
        "status": "PASS_HIGHLOW_RELOCATION_BACKED_ABSOLUTE_VA_FIELDS",
        "semantic_status": "ABSOLUTE_VA_FIELDS_PROVEN_BY_IMAGE_REL_BASED_HIGHLOW; FUNCTION_ENTRY_AND_STRUCTURE_OWNER_UNPROVEN",
        "source": {"size": len(data), "sha256": sha, "image_base": f"{IMAGE_BASE:08X}"},
        "target": "660687A4",
        "relocation_type": HIGHLOW,
        "relocation_name": "IMAGE_REL_BASED_HIGHLOW",
        "raw_occurrence_count": len(match_rows),
        "raw_occurrences_with_highlow_relocation": highlow_matches,
        "neighboring_dword_slot_count": len(field_rows),
        "neighboring_fields_with_highlow_relocation": highlow_fields,
        "zero_neighboring_fields_without_relocation": zero_unrelocated_fields,
        "neighboring_values_in_executable_raw_backed_sections": executable_destinations,
        "unique_neighboring_values_including_zero": len(destination_counts),
        "unique_nonzero_destination_values": len([v for v in destination_counts if v != "00000000"]),
        "destination_value_frequency": [
            {"value": value, "field_observations": count}
            for value, count in sorted(destination_counts.items(), key=lambda x: (-x[1], x[0]))
        ],
        "matched_fields": match_rows,
        "neighboring_fields": field_rows,
        "interpretation": [
            "HIGHLOW proves the loader applies the image-base delta to each listed 32-bit field.",
            "All 33 target fields and 363 nonzero neighboring fields are absolute relocatable VA fields.",
            "The remaining one slot in each 52-byte context is a zero DWORD with no base relocation.",
            "The 363 nonzero neighboring VAs fall within executable raw-backed image ranges.",
            "This does not prove a function entry, function boundary, table owner, field semantics, or runtime reachability.",
        ],
    }
    args.out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({
        "status": report["status"],
        "raw_occurrences_highlow": highlow_matches,
        "neighboring_dword_slots": len(field_rows),
        "neighboring_fields_highlow": highlow_fields,
        "zero_unrelocated_slots": zero_unrelocated_fields,
        "executable_raw_backed_destinations": executable_destinations,
        "unique_nonzero_destination_values": report["unique_nonzero_destination_values"],
    }, indent=2))


if __name__ == "__main__":
    main()
