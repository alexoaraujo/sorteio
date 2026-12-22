#!/usr/bin/env python3
"""Revision 57: trace post-allocation helpers and the origin of EBX in descriptor flow."""
import argparse
import json
import pathlib

import validate_v56 as v56

v55 = v56.v55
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


def prologues(image, low, high):
    raw = image.read_raw(low, high - low)
    needle = bytes.fromhex("558bec")
    found = []
    pos = 0
    while True:
        pos = raw.find(needle, pos)
        if pos < 0:
            break
        found.append(base.hx(low + pos))
        pos += 1
    return found


def helper_audit(image, address):
    entry = int(address, 16)
    end = min(entry + 0x400, 0x660FFFFF)
    return {
        "entry": address,
        "linear_listing": v37.linear_listing(image, entry, end),
        "cfg": v37.bounded_cfg_listing(image, entry, end, instruction_budget=1536),
        "direct_call_xrefs": base.raw_call_xrefs(image, [entry]).get(base.hx(entry), []),
    }


def caller_audit(image, site_text):
    site = int(site_text, 16)
    low = max(0x66000000, site - 0x500)
    candidates = prologues(image, low, site)
    reaching = []
    for candidate in candidates:
        cfg = v37.bounded_cfg_listing(
            image, int(candidate, 16), site + 0x10,
            stop_at=site, instruction_budget=1536,
        )
        if cfg["reached_stop"]:
            tail = [
                row for row in cfg["instructions"]
                if site - 0x50 <= int(row["va"], 16) <= site + 8
            ]
            reaching.append({
                "entry_candidate": candidate,
                "instruction_count": cfg["instruction_count"],
                "edge_count": len(cfg["edges"]),
                "tail": tail,
            })
    reaching.sort(key=lambda x: int(x["entry_candidate"], 16), reverse=True)
    return {
        "callsite": site_text,
        "call_bytes": image.read_raw(site, 5).hex(),
        "raw_window": image.read_raw(max(0x66000000, site-0x30), 0x40).hex(),
        "candidate_count": len(candidates),
        "reaching_candidates": reaching[:5],
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v56.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v56.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    helper_targets = ["6600C9B4", "660329D1", "66007FC4"]
    helpers = {target: helper_audit(image, target) for target in helper_targets}
    invoke_callers = base.raw_call_xrefs(image, [0x66032156]).get("66032156", [])
    caller_sites = [caller_audit(image, site) for site in invoke_callers]

    caller_cfg = report["allocator_initialization_interface_and_descriptor_flow_audit"]["descriptor_caller_66032156"]["cfg"]
    ebx_flow = [
        row for row in caller_cfg["instructions"]
        if "ebx" in row["op_str"] or "[ebp + 0xc]" in row["op_str"]
    ]
    report["post_allocation_helpers_and_ebx_provenance_audit"] = {
        "post_allocation_helpers": helpers,
        "direct_callers_of_66032156": invoke_callers,
        "caller_sites_of_66032156": caller_sites,
        "ebx_and_arg2_in_66032196": ebx_flow,
        "field_80_accesses": [
            row for row in caller_cfg["instructions"]
            if "[ebx + 0x80]" in row["op_str"]
        ],
        "scope": (
            "This is static argument and field-use tracing. It does not equate "
            "EBX+80h with child+74h without proving the base-pointer adjustment."
        ),
    }
    (out / "report_v57.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_POST_ALLOCATION_EBX_FLOW_V57 " + json.dumps(
        report["post_allocation_helpers_and_ebx_provenance_audit"], sort_keys=True
    ))
    print("P0_REPORT_V57 " + str(out / "report_v57.json"))


if __name__ == "__main__":
    main()
