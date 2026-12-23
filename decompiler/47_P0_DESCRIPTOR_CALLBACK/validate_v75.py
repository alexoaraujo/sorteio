#!/usr/bin/env python3
"""Revision 75: inspect initialization blocks and unresolved instruction boundaries."""
import argparse
import json
import pathlib

import validate_v74 as v74

v73 = v74.v73
v72 = v73.v72
v71 = v72.v71
v70 = v71.v70
v69 = v70.v69
v68 = v69.v68
v37 = v69.v37
base = v69.base


def neighborhood(image, start, end):
    return v37.linear_listing(image, start, end)


def prologue_candidates(image, site, back=0x2000):
    low = max(0x66001000, site - back)
    entries = v68.prologues(image, low, site)
    return [{
        "entry": base.hx(entry),
        "direct_call_xrefs": base.raw_call_xrefs(image, [entry]).get(base.hx(entry), []),
        "absolute_pointer_refs": base.raw_refs(image, entry),
    } for entry in entries[-32:]]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v74.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v74.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    report["a0_candidate_initialization_blocks_v75"] = {
        "660331D7": {
            "windows": [
                neighborhood(image, 0x660330F0, 0x66033270),
                neighborhood(image, 0x66033140, 0x66033270),
            ],
            "nearby_prologues": prologue_candidates(image, 0x660331D7),
            "site_call_xrefs": base.raw_call_xrefs(image, [0x660331D7]).get("660331D7", []),
            "site_pointer_refs": base.raw_refs(image, 0x660331D7),
        },
        "66021582": {
            "windows": [
                neighborhood(image, 0x660214F0, 0x66021620),
                neighborhood(image, 0x66021540, 0x66021620),
            ],
            "nearby_prologues": prologue_candidates(image, 0x66021582),
            "site_call_xrefs": base.raw_call_xrefs(image, [0x66021582]).get("66021582", []),
            "site_pointer_refs": base.raw_refs(image, 0x66021582),
        },
        "6605B78C": {
            "windows": [
                neighborhood(image, 0x6605B700, 0x6605B840),
                neighborhood(image, 0x6605B750, 0x6605B840),
            ],
            "nearby_prologues": prologue_candidates(image, 0x6605B78C),
            "site_call_xrefs": base.raw_call_xrefs(image, [0x6605B78C]).get("6605B78C", []),
            "site_pointer_refs": base.raw_refs(image, 0x6605B78C),
        },
    }
    report["a0_candidate_initialization_blocks_v75"]["scope"] = (
        "Instruction windows are decoded from explicit start addresses and are "
        "not function-boundary proofs. The v75 output is intended to identify "
        "the initialization block and register state preceding the +A0 store."
    )
    (out / "report_v75.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print("P0_A0_CANDIDATE_INITIALIZATION_BLOCKS_V75 " + json.dumps(
        report["a0_candidate_initialization_blocks_v75"], sort_keys=True
    ))
    print("P0_REPORT_V75 " + str(out / "report_v75.json"))


if __name__ == "__main__":
    main()
