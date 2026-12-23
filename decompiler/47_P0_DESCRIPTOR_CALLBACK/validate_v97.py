#!/usr/bin/env python3
"""Revision 97: test whether 6605A045 is a continuation of 66059C7D."""
import argparse
import json
import pathlib
import validate_v37 as v37
import validate_v84 as v84

base = v37.base
START = 0x66059C7D
BRANCH_TARGET = 0x6605A045
CALLEE_SITE_1 = 0x66059D10
CALLEE_SITE_2 = 0x6605A047


def writes_reg(row, reg):
    mnemonic = row["mnemonic"].lower()
    operands = row["op_str"].strip().lower()
    dst = operands.split(",", 1)[0].strip() if "," in operands else operands
    return dst == reg and mnemonic not in ("cmp", "test", "push")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()
    out = args.out.resolve()
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    cfg = v37.bounded_cfg_listing(
        image, START, CALLEE_SITE_2 + 5, stop_at=BRANCH_TARGET,
        instruction_budget=12000,
    )
    listing = v37.linear_listing(image, START, CALLEE_SITE_2 + 5)
    esi_defs = [row for row in listing if writes_reg(row, "esi")]
    refs = v84.branch_refs(image, BRANCH_TARGET)
    report = {
        "candidate_owner": base.hx(START),
        "branch_target": base.hx(BRANCH_TARGET),
        "branch_refs_to_target": refs,
        "cfg_reaches_6605A045": cfg["reached_stop"],
        "cfg_instruction_count": cfg["instruction_count"],
        "cfg_edges": cfg.get("edges", []),
        "cfg_instructions": cfg["instructions"],
        "linear_instructions_to_6605A047": listing,
        "esi_definitions_in_linear_owner": esi_defs,
        "first_callsite_to_6605B67C": base.hx(CALLEE_SITE_1),
        "second_callsite_to_660653AB": base.hx(CALLEE_SITE_2),
        "conclusion": (
            "If the CFG from 66059C7D reaches 6605A045 and no intervening ESI "
            "definition lies on the path, the same first-argument receiver flows "
            "to both callees. This still does not establish identity with the "
            "separate 66068595 receiver path."
        ),
        "scope": "Static PE-only analysis; no original executable or DLL is run.",
    }
    (out / "report_v97.json").write_text(json.dumps(report,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print("P0_SHARED_OWNER_ESI_FLOW_V97 "+json.dumps(report,sort_keys=True))
    print("P0_REPORT_V97 "+str(out/"report_v97.json"))


if __name__ == "__main__":
    main()
