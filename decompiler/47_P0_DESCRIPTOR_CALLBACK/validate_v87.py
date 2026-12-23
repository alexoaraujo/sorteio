#!/usr/bin/env python3
"""Revision 87: trace ESI definition in the direct caller at 66059C7D."""
import argparse
import json
import pathlib

import validate_v86 as v86

base = v86.base
v37 = v86.v37
CALLER = 0x66059C7D
CALLSITE = 0x66059D10


def writes_esi(row):
    mnemonic = row["mnemonic"].lower()
    operands = row["op_str"].strip().lower()
    destination = operands.split(",", 1)[0].strip() if "," in operands else operands
    if destination == "esi" and mnemonic not in ("cmp", "test", "push"):
        return True
    return mnemonic == "pop" and operands == "esi"


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()
    v86.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v86.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    listing = v37.linear_listing(image, CALLER, CALLSITE + 5)
    definitions = [row for row in listing if writes_esi(row) and int(row["va"], 16) < CALLSITE]
    last_definition = definitions[-1] if definitions else None
    uses = [
        row for row in listing
        if "esi" in row["op_str"].lower() or row["mnemonic"].lower() in ("push", "pop")
    ]
    cfg = v37.bounded_cfg_listing(
        image, CALLER, CALLSITE + 5, stop_at=CALLSITE, instruction_budget=4096
    )

    report["caller_esi_provenance_v87"] = {
        "caller_entry": base.hx(CALLER),
        "callsite": base.hx(CALLSITE),
        "callee_entry": base.hx(0x6605B67C),
        "caller_cfg_reaches_callsite": cfg["reached_stop"],
        "caller_cfg_instruction_count": cfg["instruction_count"],
        "caller_instructions_to_callsite": listing,
        "esi_definitions_before_push": definitions,
        "last_esi_definition_before_push": last_definition,
        "esi_related_instructions": uses,
        "push_esi_argument": {
            "va": "66059D0F",
            "bytes": "56",
            "mnemonic": "push",
            "op_str": "esi",
        },
        "call_instruction": {
            "va": "66059D10",
            "bytes": "e867190000",
            "mnemonic": "call",
            "target": base.hx(0x6605B67C),
        },
        "conclusion": (
            "The argument source is the ESI value reaching PUSH ESI at 66059D0F. "
            "The last linear ESI definition is reported as a candidate; path-sensitive "
            "dataflow and semantic receiver identity require the caller CFG/context."
        ),
        "scope": "Static PE-only analysis; no binary execution.",
    }
    (out / "report_v87.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    print("P0_CALLER_ESI_PROVENANCE_V87 " + json.dumps(
        report["caller_esi_provenance_v87"], sort_keys=True
    ))
    print("P0_REPORT_V87 " + str(out / "report_v87.json"))


if __name__ == "__main__":
    main()
