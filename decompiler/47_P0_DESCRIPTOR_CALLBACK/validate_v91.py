#!/usr/bin/env python3
"""Revision 91: test whether the known callee 66065395 owns callsite 660653D3."""
import argparse
import json
import pathlib
import validate_v37 as v37

base = v37.base
START = 0x66065395
SITE = 0x660653D3


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()
    out = args.out.resolve()
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]
    cfg = v37.bounded_cfg_listing(image, START, SITE + 5, stop_at=SITE, instruction_budget=4096)
    listing = v37.linear_listing(image, START, SITE + 5)
    refs = base.raw_call_xrefs(image, [START]).get(base.hx(START), [])
    report = {
        "candidate_function_entry": base.hx(START),
        "known_callers": refs,
        "target_callsite": base.hx(SITE),
        "cfg_reaches_target_callsite": cfg["reached_stop"],
        "cfg_instruction_count": cfg["instruction_count"],
        "cfg_instructions": cfg["instructions"],
        "linear_instructions": listing,
        "conclusion": (
            "If CFG reaches 660653D3, the callsite is intraprocedural to 66065395. "
            "This identifies the containing caller but does not alone establish "
            "the semantic identity of ECX."
        ),
        "scope": "Static PE-only analysis; no binary execution.",
    }
    (out / "report_v91.json").write_text(json.dumps(report,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print("P0_KNOWN_CALLER_66065395_V91 "+json.dumps(report,sort_keys=True))
    print("P0_REPORT_V91 "+str(out/"report_v91.json"))


if __name__ == "__main__":
    main()
