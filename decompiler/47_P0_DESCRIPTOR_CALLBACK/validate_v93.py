#!/usr/bin/env python3
"""Revision 93: inspect the next code block after RET at 660653AA."""
import argparse
import json
import pathlib
import validate_v37 as v37

base = v37.base
START = 0x660653AB
SITE = 0x660653D3


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()
    out = args.out.resolve()
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]
    linear = v37.linear_listing(image, START, SITE + 5)
    cfg = v37.bounded_cfg_listing(
        image, START, SITE + 5, stop_at=SITE, instruction_budget=2048
    )
    refs = base.raw_call_xrefs(image, [START]).get(base.hx(START), [])
    report = {
        "candidate_entry": base.hx(START),
        "callers_of_candidate": refs,
        "target_callsite": base.hx(SITE),
        "linear_listing": linear,
        "cfg_reaches_callsite": cfg["reached_stop"],
        "cfg_instruction_count": cfg["instruction_count"],
        "cfg_listing": cfg["instructions"],
        "conclusion": "Promote only if the candidate entry has a CFG path to 660653D3.",
        "scope": "Static PE-only analysis; no original executable or DLL is run.",
    }
    (out / "report_v93.json").write_text(json.dumps(report,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print("P0_POST_RET_CALLER_660653AB_V93 "+json.dumps(report,sort_keys=True))
    print("P0_REPORT_V93 "+str(out/"report_v93.json"))


if __name__ == "__main__":
    main()
