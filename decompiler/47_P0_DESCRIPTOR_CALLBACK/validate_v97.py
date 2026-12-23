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



def find_path(edges, start, goal):
    adjacency = {}
    for edge in edges:
        adjacency.setdefault(edge["from"], []).append(edge["to"])
    queue = [start]
    previous = {start: None}
    for node in queue:
        if node == goal:
            break
        for successor in adjacency.get(node, []):
            if successor not in previous:
                previous[successor] = node
                queue.append(successor)
    if goal not in previous:
        return []
    path = []
    node = goal
    while node is not None:
        path.append(node)
        node = previous[node]
    return list(reversed(path))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()
    out = args.out.resolve()
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    cfg_to_continuation = v37.bounded_cfg_listing(
        image, START, CALLEE_SITE_2 + 5, stop_at=BRANCH_TARGET,
        instruction_budget=12000,
    )
    cfg_to_first_callee = v37.bounded_cfg_listing(
        image, START, CALLEE_SITE_1 + 5, stop_at=CALLEE_SITE_1,
        instruction_budget=12000,
    )
    path_to_continuation = find_path(
        cfg_to_continuation.get("edges", []), base.hx(START), base.hx(BRANCH_TARGET)
    )
    path_to_first_callee = find_path(
        cfg_to_first_callee.get("edges", []), base.hx(START), base.hx(CALLEE_SITE_1)
    )
    listing = v37.linear_listing(image, START, CALLEE_SITE_2 + 5)
    by_va = {row["va"]: row for row in listing}
    continuation_path_rows = [by_va[va] for va in path_to_continuation if va in by_va]
    first_callee_path_rows = [
        row for row in cfg_to_first_callee["instructions"]
        if row["va"] in path_to_first_callee
    ]
    esi_defs_continuation = [row for row in continuation_path_rows if writes_reg(row, "esi")]
    esi_defs_first_callee = [row for row in first_callee_path_rows if writes_reg(row, "esi")]
    refs = v84.branch_refs(image, BRANCH_TARGET)
    direct_calls_to_first = base.raw_call_xrefs(image, [0x6605B67C]).get(base.hx(0x6605B67C), [])
    direct_calls_to_second = base.raw_call_xrefs(image, [0x660653AB]).get(base.hx(0x660653AB), [])
    if not cfg_to_continuation["reached_stop"] or not cfg_to_first_callee["reached_stop"]:
        raise SystemExit("shared owner CFG did not reach both call paths")
    if not path_to_continuation or not path_to_first_callee:
        raise SystemExit("could not reconstruct bounded CFG paths")
    if [row["va"] for row in esi_defs_continuation] != ["66059C80"]:
        raise SystemExit("ESI is redefined on the path to the 660653AB call")
    if [row["va"] for row in esi_defs_first_callee] != ["66059C80"]:
        raise SystemExit("ESI is redefined on the path to the 6605B67C call")
    if "66059C80" not in path_to_continuation or "66059C80" not in path_to_first_callee:
        raise SystemExit("initial ESI load is not on both paths")
    if "66059D0F" not in path_to_first_callee:
        raise SystemExit("PUSH ESI is not on the 6605B67C path")
    if "66059F01" not in path_to_continuation:
        raise SystemExit("conditional branch to the continuation is not on the CFG path")
    if "66059D10" not in direct_calls_to_first or "6605A047" not in direct_calls_to_second:
        raise SystemExit("direct callee references do not match expected callsites")
    report = {
        "candidate_owner": base.hx(START),
        "branch_target": base.hx(BRANCH_TARGET),
        "branch_refs_to_target": refs,
        "cfg_reaches_6605A045": cfg_to_continuation["reached_stop"],
        "cfg_instruction_count": cfg_to_continuation["instruction_count"],
        "cfg_edges": cfg_to_continuation.get("edges", []),
        "path_to_6605A045": path_to_continuation,
        "path_to_66059D10": path_to_first_callee,
        "cfg_reaches_66059D10": cfg_to_first_callee["reached_stop"],
        "esi_definitions_on_path_to_6605A045": esi_defs_continuation,
        "esi_definitions_on_path_to_66059D10": esi_defs_first_callee,
        "direct_calls_to_6605B67C": direct_calls_to_first,
        "direct_calls_to_660653AB": direct_calls_to_second,
        "cfg_instructions": cfg_to_continuation["instructions"],
        "linear_instructions_to_6605A047": listing,
        "esi_definitions_in_linear_owner": [row for row in listing if writes_reg(row, "esi")],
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
