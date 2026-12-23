#!/usr/bin/env python3
"""Verify PE HIGHLOW relocations for the 660687A4 raw DWORD contexts."""
import argparse
import collections
import hashlib
import json
import pathlib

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
        for candidate in occurrence["neighboring_executable_address_candidates"]:
            field_va = int(candidate["field_va"], 16)
            value = int(candidate["value"], 16)
            relocation_type = relocations.get(field_va - IMAGE_BASE)
            destination_section = next((sec for sec in sections
                if sec["executable"] and sec["va"] <= value < sec["va"] + sec["raw_size"]), None)
            destination_counts[candidate["value"]] += 1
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
    assert highlow_matches == 33, f"expected 33 HIGHLOW target fields, got {highlow_matches}"
    assert len(field_rows) == 363, f"expected 363 neighboring fields, got {len(field_rows)}"
    assert highlow_fields == 363, f"expected 363 HIGHLOW neighboring fields, got {highlow_fields}"
    assert executable_destinations == 363, f"expected 363 executable raw-backed destinations, got {executable_destinations}"

    report = {
        "status": "PASS_HIGHLOW_RELOCATION_BACKED_ABSOLUTE_VA_FIELDS",
        "semantic_status": "ABSOLUTE_VA_FIELDS_PROVEN_BY_IMAGE_REL_BASED_HIGHLOW; FUNCTION_ENTRY_AND_STRUCTURE_OWNER_UNPROVEN",
        "source": {"size": len(data), "sha256": sha, "image_base": f"{IMAGE_BASE:08X}"},
        "target": "660687A4",
        "relocation_type": HIGHLOW,
        "relocation_name": "IMAGE_REL_BASED_HIGHLOW",
        "raw_occurrence_count": len(match_rows),
        "raw_occurrences_with_highlow_relocation": highlow_matches,
        "neighboring_field_count": len(field_rows),
        "neighboring_fields_with_highlow_relocation": highlow_fields,
        "neighboring_values_in_executable_raw_backed_sections": executable_destinations,
        "unique_neighboring_destination_values": len(destination_counts),
        "destination_value_frequency": [
            {"value": value, "field_observations": count}
            for value, count in sorted(destination_counts.items(), key=lambda x: (-x[1], x[0]))
        ],
        "matched_fields": match_rows,
        "neighboring_fields": field_rows,
        "interpretation": [
            "HIGHLOW proves the loader applies the image-base delta to each listed 32-bit field.",
            "This establishes absolute relocatable VA fields and executable raw-backed destination ranges.",
            "It does not prove a function entry, function boundary, table owner, field semantics, or runtime reachability.",
        ],
    }
    args.out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({
        "status": report["status"],
        "raw_occurrences": len(match_rows),
        "raw_occurrences_highlow": highlow_matches,
        "neighboring_fields": len(field_rows),
        "neighboring_fields_highlow": highlow_fields,
        "executable_raw_backed_destinations": executable_destinations,
        "unique_destination_values": len(destination_counts),
    }, indent=2))


if __name__ == "__main__":
    main()
