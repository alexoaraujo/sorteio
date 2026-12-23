#!/usr/bin/env python3
"""Revision 76: extend CFG through the 660331D7 initialization block."""
import argparse
import json
import pathlib

import validate_v75 as v75

v74 = v75.v74
v73 = v75.v73
v72 = v73.v72
v71 = v72.v71
v70 = v71.v70
v69 = v70.v69
v68 = v69.v68
v37 = v69.v37
base = v69.base


def cfg(image, entry, end, stop_at=None, budget=8192):
    return v37.bounded_cfg_listing(
        image, entry, end, stop_at=stop_at, instruction_budget=budget
    )


def register_definitions(rows, register):
    out = []
    for row in rows:
        op = row["op_str"].lower().replace(" ", "")
        if op.startswith(register.lower() + ",") or (
            row["mnemonic"].lower() in {"xor", "and", "or", "add", "sub", "inc", "dec", "pop"}
            and register.lower() in op.split(",")[0]
        ):
            out.append(row)
    return out


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v75.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v75.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    owner_cfg = cfg(image, 0x660329D1, 0x66033300, stop_at=0x660331D7, budget=8192)
    block_cfg = cfg(image, 0x66032FED, 0x66033300, stop_at=0x660331D7, budget=4096)
    entries = v68.prologues(image, 0x66031100, 0x660331D7)
    nearby = []
    for entry in entries[-48:]:
        c = cfg(image, entry, 0x660331F0, stop_at=0x660331D7, budget=8192)
        if c["reached_stop"]:
            nearby.append({
                "entry": base.hx(entry),
                "direct_call_xrefs": base.raw_call_xrefs(image, [entry]).get(base.hx(entry), []),
                "cfg_tail": c["instructions"][-32:],
            })

    targets = [0x66032FED, 0x66032FF6, 0x66033009, 0x66033100, 0x66033152, 0x660331D7]
    refs = {
        base.hx(target): {
            "direct_call_xrefs": base.raw_call_xrefs(image, [target]).get(base.hx(target), []),
            "absolute_pointer_refs": base.raw_refs(image, target),
        } for target in targets
    }
    report["descriptor_a0_initializer_owner_v76"] = {
        "cfg_from_descriptor_parser_660329D1": owner_cfg,
        "cfg_from_branch_target_66032FED": block_cfg,
        "reaching_nearby_prologue_candidates": nearby,
        "ebx_definitions_before_store": register_definitions(
            [x for x in owner_cfg["instructions"] if int(x["va"], 16) < 0x660331D7], "ebx"
        ),
        "branch_target_references": refs,
        "post_ret_6605B78C_window": v37.linear_listing(image, 0x6605B753, 0x6605B7D0),
        "scope": (
            "A CFG from a branch target is a basic-block reachability check, "
            "not proof of function ownership. Function ownership requires a "
            "reaching entry or a corroborated call/jump reference."
        ),
    }
    (out / "report_v76.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print("P0_DESCRIPTOR_A0_INITIALIZER_OWNER_V76 " + json.dumps(
        report["descriptor_a0_initializer_owner_v76"], sort_keys=True
    ))
    print("P0_REPORT_V76 " + str(out / "report_v76.json"))


if __name__ == "__main__":
    main()
