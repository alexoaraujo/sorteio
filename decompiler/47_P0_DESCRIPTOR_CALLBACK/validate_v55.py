#!/usr/bin/env python3
"""Revision 55: inspect allocator and descriptor-adjacent helper bodies."""
import argparse
import json
import pathlib
import re

import validate_v54 as v54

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


def resolve_call_iats(image, rows):
    addresses = set()
    for row in rows:
        if row["mnemonic"] == "call":
            for value in re.findall(r"0x([0-9a-fA-F]{8})", row["op_str"]):
                address = int(value, 16)
                if 0x66000000 <= address <= 0x6601FFFF:
                    try:
                        imported = base.import_at(image, address)
                    except ValueError:
                        imported = None
                    if imported:
                        addresses.add(address)
    return {
        base.hx(address): list(base.import_at(image, address))
        for address in sorted(addresses)
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v54.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v54.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    allocator = 0x6600993D
    alloc_listing = v37.linear_listing(image, allocator, 0x66009A5E)
    alloc_cfg = v37.bounded_cfg_listing(
        image, allocator, 0x66009A5E, instruction_budget=1024
    )
    helper = 0x66032009
    helper_listing = v37.linear_listing(image, helper, 0x66032156)
    helper_cfg = v37.bounded_cfg_listing(
        image, helper, 0x66032156, instruction_budget=1024
    )
    caller = 0x66032156
    caller_cfg = v37.bounded_cfg_listing(
        image, caller, 0x66032290, stop_at=0x6603227F,
        instruction_budget=1536,
    )

    report["allocator_and_descriptor_helper_body_audit"] = {
        "allocator_6600993D": {
            "linear_listing": alloc_listing,
            "cfg": alloc_cfg,
            "iat_calls": resolve_call_iats(image, alloc_listing),
            "direct_call_xrefs": base.raw_call_xrefs(image, [allocator]).get(base.hx(allocator), []),
        },
        "descriptor_adjacent_helper_66032009": {
            "linear_listing": helper_listing,
            "cfg": helper_cfg,
            "iat_calls": resolve_call_iats(image, helper_listing),
            "direct_call_xrefs": base.raw_call_xrefs(image, [helper]).get(base.hx(helper), []),
        },
        "caller_66032156": {
            "cfg": caller_cfg,
            "direct_call_xrefs": base.raw_call_xrefs(image, [caller]).get(base.hx(caller), []),
        },
        "other_call_xrefs": {
            "660327D8": base.raw_call_xrefs(image, [0x660327D8]).get("660327d8", []),
            "66032855": base.raw_call_xrefs(image, [0x66032855]).get("66032855", []),
            "6605AA98": base.raw_call_xrefs(image, [0x6605AA98]).get("6605aa98", []),
        },
        "scope": (
            "Bounded static disassembly and IAT resolution. No helper or object "
            "is assigned an application-level name without independent evidence."
        ),
    }
    (out / "report_v55.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_ALLOCATOR_DESCRIPTOR_HELPERS_V55 " + json.dumps(
        report["allocator_and_descriptor_helper_body_audit"], sort_keys=True
    ))
    print("P0_REPORT_V55 " + str(out / "report_v55.json"))


if __name__ == "__main__":
    main()
