#!/usr/bin/env python3
"""Revision 80: widen containing-function recovery for the 6605B680 cleanup block."""
import argparse
import json
import pathlib

import validate_v79 as v79

v78 = v79.v78
v77 = v78.v77
v76 = v77.v76
v75 = v76.v75
v74 = v75.v74
v73 = v74.v73
v72 = v73.v72
v71 = v72.v71
v70 = v71.v70
v69 = v70.v69
v68 = v69.v68
v37 = v68.v37
base = v68.base


def prologues(image, low, high):
    raw = image.read_raw(low, high - low)
    needle = bytes.fromhex("558bec")
    found = []
    pos = 0
    while True:
        pos = raw.find(needle, pos)
        if pos < 0:
            break
        found.append(low + pos)
        pos += 1
    return found


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v79.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v79.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    block = 0x6605B680
    low = 0x66001000
    candidates = prologues(image, low, block)
    selected = candidates[-256:]
    reaching = []
    for entry in selected:
        cfg = v37.bounded_cfg_listing(
            image, entry, block + 0x113, stop_at=0x6605B78C,
            instruction_budget=4096
        )
        if cfg["reached_stop"]:
            reaching.append({
                "entry": base.hx(entry),
                "instruction_count": cfg["instruction_count"],
                "edge_count": len(cfg["edges"]),
                "cfg_tail": cfg["instructions"][-48:],
                "direct_call_xrefs": base.raw_call_xrefs(
                    image, [entry]
                ).get(base.hx(entry), []),
            })

    targets = [0x6605B648, block, 0x6605B753, 0x6605B78C]
    call_refs = {
        base.hx(target): base.raw_call_xrefs(image, [target]).get(base.hx(target), [])
        for target in targets
    }
    report["wide_containing_function_recovery_6605B680_v80"] = {
        "prologue_scan": {
            "low": base.hx(low),
            "high_exclusive": base.hx(block),
            "total_candidates": len(candidates),
            "selected_last_256": [base.hx(x) for x in selected],
        },
        "reaching_prologue_candidates": reaching,
        "direct_call_xrefs": call_refs,
        "helper_6605B648_window": v37.linear_listing(
            image, 0x6605B648, 0x6605B680
        ),
        "block_6605B680_window": v37.linear_listing(
            image, 0x6605B680, 0x6605B753
        ),
        "scope": (
            "This revision widens bounded prologue recovery and records call "
            "references. A candidate is not accepted as the owner unless its "
            "CFG reaches 6605B78C without crossing RET or an invalid boundary. "
            "No identity with the receiver in 66068595 is inferred absent a "
            "shared caller/dataflow proof."
        ),
    }
    (out / "report_v80.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n",
        encoding="utf-8"
    )
    print("P0_WIDE_CONTAINING_FUNCTION_V80 " + json.dumps(
        report["wide_containing_function_recovery_6605B680_v80"],
        sort_keys=True
    ))
    print("P0_REPORT_V80 " + str(out / "report_v80.json"))


if __name__ == "__main__":
    main()
