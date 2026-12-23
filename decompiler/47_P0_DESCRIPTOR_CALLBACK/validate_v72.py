#!/usr/bin/env python3
"""Revision 72: recover caller CFGs for A0-writer candidates and descriptor parent."""
import argparse
import json
import pathlib

import validate_v71 as v71

v70 = v71.v70
v69 = v71.v69
v68 = v71.v68
v37 = v71.v37
base = v71.base


def caller_context(image, target, sites, *, back=0x1800, attempts=24):
    result = []
    for site_text in sites:
        site = int(site_text, 16)
        low = max(0x66001000, site - back)
        candidates = v68.prologues(image, low, site)
        reaching = []
        for entry in reversed(candidates[-attempts:]):
            cfg = v37.bounded_cfg_listing(
                image, entry, site + 0x20,
                stop_at=site, instruction_budget=2048
            )
            if cfg["reached_stop"]:
                reaching.append({
                    "entry": base.hx(entry),
                    "direct_call_xrefs": base.raw_call_xrefs(
                        image, [entry]
                    ).get(base.hx(entry), []),
                    "cfg_instruction_count": cfg["instruction_count"],
                    "cfg_tail": cfg["instructions"][-28:],
                })
        result.append({
            "target": base.hx(target),
            "callsite": site_text,
            "reaching_caller_candidates": reaching,
        })
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v71.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v71.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    targets = {
        "a0_writer_66098C85": (0x66098C85, ["66073888", "66073C9C", "66074338", "66074897", "66085676", "660BEE21"]),
        "a0_writer_6609CF3D": (0x6609CF3D, ["660C0482"]),
        "a0_writer_6609CFBE": (0x6609CFBE, ["660C0348"]),
        "a0_writer_6600AB41": (0x6600AB41, ["6600AB1D", "6600C7F1"]),
        "descriptor_parent_66068595": (0x66068595, ["6606865B", "66068746", "6606877A", "660687B0"]),
    }
    callers = {
        name: caller_context(image, target, sites)
        for name, (target, sites) in targets.items()
    }
    report["a0_writer_callers_v72"] = {
        "targets": callers,
        "scope": (
            "Caller candidates are retained only when a bounded CFG from a "
            "nearby prologue reaches the direct callsite. Stack pushes and "
            "register definitions are evidence for argument preparation, but "
            "cross-function object identity remains unproven."
        ),
    }
    (out / "report_v72.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print("P0_A0_WRITER_CALLERS_V72 " + json.dumps(
        report["a0_writer_callers_v72"], sort_keys=True
    ))
    print("P0_REPORT_V72 " + str(out / "report_v72.json"))


if __name__ == "__main__":
    main()
