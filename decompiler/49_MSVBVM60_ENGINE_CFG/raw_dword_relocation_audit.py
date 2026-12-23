#!/usr/bin/env python3
"""Verify PE HIGHLOW relocations for all DWORD slots around 660687A4."""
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
        context_start = int(occurrence["context_start"], 16)
        context_bytes = bytes.fromhex(occurrence["context_hex"])
        target_offset = occurrence["target_byte_offset_in_context"]
        assert len(context_bytes) == 52 and target_offset == 24
        assert site == context_start + target_offset
        match_type = relocations.get(site - IMAGE_BASE)
        assert match_type == HIGHLOW, f"target field {site:08X} lacks HIGHLOW relocation"
        match_rows.append({
            "field_va": f"{site:08X}",
            "context_offset": target_offset,
            "slot_index": target_offset // 4,
            "value": "660687A4",
            "relocation_type": match_type,
            "relocation_name": "IMAGE_REL_BASED_HIGHLOW",
            "absolute_va_relocation_proven": True,
        })

        occurrence_fields = []
        for offset in range(0, len(context_bytes) - 3, 4):
            if offset == target_offset:
                continue
            value = struct.unpack_from("<I", context_bytes, offset)[0]
            field_va = context_start + offset
            relocation_type = relocations.get(field_va - IMAGE_BASE)
            destination_section = next((sec for sec in sections
                if sec["executable"] and sec["va"] <= value < sec["va"] + sec["raw_size"]), None)
            is_null = value == 0 and relocation_type is None and offset == 0
            if value == 0:
                assert is_null, f"unexpected zero/non-relocated slot at {field_va:08X}"
            else:
                assert relocation_type == HIGHLOW, f"nonzero neighboring field {field_va:08X} lacks HIGHLOW relocation"
                assert destination_section is not None, f"nonzero value {value:08X} is not executable raw-backed"
            destination_counts[f"{value:08X}"] += 1
            row = {
                "occurrence_site": occurrence["site"],
                "field_va": f"{field_va:08X}",
                "context_offset": offset,
                "slot_index": offset // 4,
                "value": f"{value:08X}",
                "relocation_type": relocation_type,
                "relocation_name": "IMAGE_REL_BASED_HIGHLOW" if relocation_type == HIGHLOW else None,
                "absolute_va_relocation_proven": relocation_type == HIGHLOW,
                "field_class": "ZERO_NULL_SLOT" if is_null else "ABSOLUTE_VA_HIGHLOW_TO_EXECUTABLE",
                "destination_section": destination_section["name"] if destination_section else None,
                "destination_is_executable_raw_backed": destination_section is not None,
            }
            occurrence_fields.append(row)
            field_rows.append(row)

        assert len(occurrence_fields) == 12
        assert sum(x["field_class"] == "ZERO_NULL_SLOT" for x in occurrence_fields) == 1
        assert occurrence_fields[0]["context_offset"] == 0
        assert all(x["field_class"] == "ABSOLUTE_VA_HIGHLOW_TO_EXECUTABLE"
                   for x in occurrence_fields[1:])

        # Cross-check that every nonzero neighboring slot is represented in the
        # original executable-address candidate list, and no null slot is.
        listed = {x["field_va"] for x in occurrence["neighboring_executable_address_candidates"]}
        expected = {x["field_va"] for x in occurrence_fields if x["field_class"] != "ZERO_NULL_SLOT"}
        assert listed == expected

    # Group the exact 52-byte contexts into deterministic 13-DWORD templates.
    template_groups = collections.defaultdict(list)
    all_slot_vectors = []
    for occurrence in context["occurrences"]:
        raw_context = bytes.fromhex(occurrence["context_hex"])
        values = [struct.unpack_from("<I", raw_context, offset)[0]
                  for offset in range(0, len(raw_context), 4)]
        assert len(values) == 13
        all_slot_vectors.append(values)
        template_groups[occurrence["context_hex"]].append(occurrence)

    common_slot_indices = [
        index for index in range(13)
        if len({values[index] for values in all_slot_vectors}) == 1
    ]
    variable_slot_indices = [index for index in range(13) if index not in common_slot_indices]
    assert common_slot_indices == [0, 4, 5, 6, 10]
    assert variable_slot_indices == [1, 2, 3, 7, 8, 9, 11, 12]

    context_templates = []
    ordered_templates = sorted(
        template_groups.items(),
        key=lambda item: (-len(item[1]), item[0]),
    )
    template_frequencies = [len(items) for _, items in ordered_templates]
    assert template_frequencies == [28, 2, 2, 1]
    for template_index, (context_hex, items) in enumerate(ordered_templates, 1):
        representative = items[0]
        raw_context = bytes.fromhex(context_hex)
        context_start = int(representative["context_start"], 16)
        values = [struct.unpack_from("<I", raw_context, offset)[0]
                  for offset in range(0, len(raw_context), 4)]
        candidate_by_field = {
            row["field_va"]: row
            for row in representative["neighboring_executable_address_candidates"]
        }
        slots = []
        for slot_index, value in enumerate(values):
            offset = slot_index * 4
            field_va = context_start + offset
            candidate = candidate_by_field.get(f"{field_va:08X}")
            destination_section = next((sec for sec in sections
                if sec["executable"] and sec["va"] <= value < sec["va"] + sec["raw_size"]), None)
            if slot_index == 0:
                field_role = "ZERO_NULL_SLOT"
            elif slot_index == 6:
                field_role = "MATCHED_TARGET_CODE_ADDRESS"
            else:
                field_role = "NEIGHBORING_CODE_ADDRESS"
            slots.append({
                "slot_index": slot_index,
                "context_offset": offset,
                "field_va": f"{field_va:08X}",
                "value": f"{value:08X}",
                "field_role": field_role,
                "relocation_type": relocations.get(field_va - IMAGE_BASE),
                "destination_section": destination_section["name"] if destination_section else None,
                "first_instruction": candidate.get("first_instruction") if candidate else None,
            })
        context_templates.append({
            "template_id": f"T{template_index}",
            "occurrence_count": len(items),
            "sites": [item["site"] for item in items],
            "context_start_values": [item["context_start"] for item in items],
            "slot_values": [f"{value:08X}" for value in values],
            "slots": slots,
        })

    slot_value_profile = []
    for slot_index in range(13):
        counts = collections.Counter(values[slot_index] for values in all_slot_vectors)
        slot_value_profile.append({
            "slot_index": slot_index,
            "unique_value_count": len(counts),
            "values": [
                {"value": f"{value:08X}", "occurrence_count": count}
                for value, count in sorted(counts.items(), key=lambda item: (-item[1], item[0]))
            ],
        })

    site_raw_reference_count = sum(data.count(struct.pack("<I", int(item["site"], 16)))
                                   for item in context["occurrences"])
    context_start_raw_reference_count = sum(data.count(struct.pack("<I", int(item["context_start"], 16)))
                                            for item in context["occurrences"])
    assert site_raw_reference_count == 0
    assert context_start_raw_reference_count == 0

    highlow_matches = sum(x["relocation_type"] == HIGHLOW for x in match_rows)
    highlow_neighbors = sum(x["relocation_type"] == HIGHLOW for x in field_rows)
    executable_destinations = sum(x["destination_is_executable_raw_backed"] for x in field_rows)
    zero_unrelocated_fields = sum(x["field_class"] == "ZERO_NULL_SLOT" for x in field_rows)
    assert highlow_matches == 33
    assert len(field_rows) == 396
    assert highlow_neighbors == 363
    assert executable_destinations == 363
    assert zero_unrelocated_fields == 33
    assert highlow_matches + highlow_neighbors == 396
    assert len(destination_counts) == 31  # 30 neighboring VAs plus the null value.

    report = {
        "status": "PASS_HIGHLOW_RELOCATION_BACKED_ABSOLUTE_VA_FIELDS",
        "semantic_status": "12_ABSOLUTE_RELOCATABLE_EXECUTABLE_VA_SLOTS_PLUS_ONE_NULL_SLOT_PER_52_BYTE_CONTEXT; FUNCTION_ENTRY_AND_STRUCTURE_OWNER_UNPROVEN",
        "source": {"size": len(data), "sha256": sha, "image_base": f"{IMAGE_BASE:08X}"},
        "target": "660687A4",
        "relocation_type": HIGHLOW,
        "relocation_name": "IMAGE_REL_BASED_HIGHLOW",
        "context_count": len(match_rows),
        "dword_slots_per_context": 13,
        "target_slot_index": 6,
        "null_slot_index": 0,
        "relocatable_code_address_slots_per_context": 12,
        "matched_target_fields_with_highlow_relocation": highlow_matches,
        "neighboring_dword_slot_count": len(field_rows),
        "neighboring_nonzero_fields_with_highlow_relocation": highlow_neighbors,
        "zero_neighboring_fields_without_relocation": zero_unrelocated_fields,
        "neighboring_nonzero_values_in_executable_raw_backed_sections": executable_destinations,
        "total_highlow_absolute_va_fields_in_contexts": highlow_matches + highlow_neighbors,
        "unique_neighboring_values_including_zero": len(destination_counts),
        "unique_nonzero_neighboring_destination_values": len([v for v in destination_counts if v != "00000000"]),
        "destination_value_frequency": [
            {"value": value, "field_observations": count}
            for value, count in sorted(destination_counts.items(), key=lambda x: (-x[1], x[0]))
        ],
        "context_template_count": len(context_templates),
        "context_template_frequencies": template_frequencies,
        "common_slot_indices": common_slot_indices,
        "variable_slot_indices": variable_slot_indices,
        "slot_value_profile": slot_value_profile,
        "context_templates": context_templates,
        "exact_raw_dword_reference_scan": {
            "scope": "full original DLL byte array",
            "site_va_reference_count": site_raw_reference_count,
            "context_start_va_reference_count": context_start_raw_reference_count,
            "interpretation": "No exact literal DWORD references to the 33 matched field VAs or 33 context-start VAs were found; derived-base and relative references are not excluded.",
        },
        "matched_fields": match_rows,
        "neighboring_fields": field_rows,
        "interpretation": [
            "Each 52-byte context contains 13 aligned DWORD slots.",
            "Slot 0 is a zero DWORD with no base relocation; slots 1 through 12 are IMAGE_REL_BASED_HIGHLOW absolute VAs.",
            "The matched 660687A4 field is slot 6 in every context.",
            "All 12 relocated VAs per context point into executable raw-backed PE sections.",
            "This proves relocatable code-address fields, not function entries, function boundaries, table ownership, field semantics, or runtime reachability.",
        ],
    }
    args.out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({
        "status": report["status"],
        "contexts": len(match_rows),
        "dword_slots_per_context": 13,
        "target_fields_highlow": highlow_matches,
        "neighboring_slots": len(field_rows),
        "neighboring_highlow": highlow_neighbors,
        "zero_null_slots": zero_unrelocated_fields,
        "total_highlow_code_address_fields": highlow_matches + highlow_neighbors,
        "unique_nonzero_neighboring_destination_values": report["unique_nonzero_neighboring_destination_values"],
        "context_template_frequencies": template_frequencies,
        "common_slot_indices": common_slot_indices,
        "variable_slot_indices": variable_slot_indices,
        "exact_site_and_context_start_raw_references": [site_raw_reference_count, context_start_raw_reference_count],
    }, indent=2))


if __name__ == "__main__":
    main()
