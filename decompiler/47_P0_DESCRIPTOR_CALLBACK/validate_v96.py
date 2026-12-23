#!/usr/bin/env python3
"""Revision 96: search static branch/call references to the 6605A045 continuation block."""
import argparse
import json
import pathlib
import validate_v84 as v84

base = v84.base


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()
    out = args.out.resolve()
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]
    targets = [0x6605A045, 0x660653AB, 0x660687A4, 0x66068595]
    refs = {
        base.hx(target): {
            "branch_or_call_refs": v84.branch_refs(image, target),
            "absolute_data_refs": base.raw_refs(image, target),
            "direct_call_refs": base.raw_call_xrefs(image, [target]).get(base.hx(target), []),
        }
        for target in targets
    }
    report = {
        "targets": refs,
        "conclusion": (
            "Empty static refs do not rule out computed or runtime dispatch. "
            "A block with no direct refs remains an unowned continuation candidate."
        ),
        "scope": "Static PE-only scan; no original executable or DLL is run.",
    }
    (out / "report_v96.json").write_text(json.dumps(report,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print("P0_STATIC_ENTRY_REFERENCES_V96 "+json.dumps(report,sort_keys=True))
    print("P0_REPORT_V96 "+str(out/"report_v96.json"))


if __name__ == "__main__":
    main()
