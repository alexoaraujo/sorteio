#!/usr/bin/env python3
"""Revision 56: inspect the allocator's initialization interface and post-call object flow."""
import argparse
import json
import pathlib
import struct
import re

import validate_v55 as v55

v54 = v55.v54
v53 = v54.v53
v52 = v53.v52
v51 = v52.v51
v50 = v51.v50
v49 = v50.v49
v48 = v49.v48
v47 = v48.v47
v46 = v47.v46
v45 = v46.v45
v44 = v45.v44
v43 = v44.v43
v42 = v43.v42
v41 = v42.v41
v40 = v41.v40
v39 = v40.v39
v37 = v39.v37
base = v39.base


def iat_calls(image, rows):
    found = {}
    for row in rows:
        if row["mnemonic"] != "call":
            continue
        for value in re.findall(r"0x([0-9a-fA-F]{8})", row["op_str"]):
            address = int(value, 16)
            try:
                imported = base.import_at(image, address)
            except ValueError:
                imported = None
            if imported:
                found[base.hx(address)] = list(imported)
    return found


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v55.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v55.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    # Allocator implementation, including the internal object-interface call.
    alloc = v37.bounded_cfg_listing(
        image, 0x660099B4, 0x66009A60, instruction_budget=1024
    )
    alloc_rows = alloc["instructions"]
    iface_table = 0x6601AB70
    iface_entries = []
    for slot in range(0, 0x20, 4):
        target = struct.unpack("<I", image.read_raw(iface_table + slot, 4))[0]
        iface_entries.append({
            "slot": f"+{slot:02X}h",
            "cell": base.hx(iface_table + slot),
            "target": base.hx(target),
            "direct_call_xrefs": base.raw_call_xrefs(image, [target]).get(base.hx(target), []),
        })
    init_method = struct.unpack("<I", image.read_raw(iface_table, 4))[0]
    init_listing = v37.linear_listing(image, init_method, min(init_method + 0x180, 0x660FFFFF))
    init_cfg = v37.bounded_cfg_listing(
        image, init_method, min(init_method + 0x200, 0x660FFFFF),
        instruction_budget=512,
    )

    # Extend the descriptor-adjacent caller past the allocator callsite to see
    # where the out-pointer and newly constructed object are consumed.
    caller_cfg = v37.bounded_cfg_listing(
        image, 0x66032156, 0x66032380, instruction_budget=2048
    )
    caller_rows = caller_cfg["instructions"]
    caller_post = [
        row for row in caller_rows
        if 0x66032270 <= int(row["va"], 16) <= 0x66032380
    ]
    object_field_refs = [
        row for row in caller_rows
        if any(token in row["op_str"] for token in (
            "ebp + 0x14", "esi + 0x74", "ebx + 0x74",
            "edi + 0x74", "esi + 0x84", "ebx + 0x84",
        ))
    ]

    report["allocator_initialization_interface_and_descriptor_flow_audit"] = {
        "allocator_660099B4": {
            "cfg": alloc,
            "iat_calls": iat_calls(image, alloc_rows),
            "direct_call_xrefs": base.raw_call_xrefs(image, [0x660099B4]).get("660099b4", []),
            "interface_callsite": "66009A42",
            "interface_this": "&[ESI+1Ch]",
            "interface_arguments": [
                "[EBP+8h] (allocator arg1)",
                "EBX (allocator arg2)",
                "[EBP+10h] (allocator arg3 output slot)",
            ],
        },
        "initialization_interface_vtable": {
            "base": base.hx(iface_table),
            "entries": iface_entries,
            "base_reference_sites": base.raw_refs(image, iface_table),
            "slot0_target": base.hx(init_method),
            "slot0_linear_listing": init_listing,
            "slot0_cfg": init_cfg,
        },
        "descriptor_caller_66032156": {
            "cfg": caller_cfg,
            "post_allocator_window": caller_post,
            "object_field_references": object_field_refs,
            "direct_call_xrefs": base.raw_call_xrefs(image, [0x66032156]).get("66032156", []),
        },
        "scope": (
            "Static object-interface invocation and post-call field-flow only. "
            "The +74h field is reported only where directly referenced; no alias "
            "with child+74h is inferred absent pointer-provenance evidence."
        ),
    }
    (out / "report_v56.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_ALLOCATOR_INIT_INTERFACE_V56 " + json.dumps(
        report["allocator_initialization_interface_and_descriptor_flow_audit"], sort_keys=True
    ))
    print("P0_REPORT_V56 " + str(out / "report_v56.json"))


if __name__ == "__main__":
    main()
