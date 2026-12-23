#!/usr/bin/env python3
"""Revision 74: resolve unanchored A0 writers through xrefs, pointers, and wider CFG search."""
import argparse
import json
import pathlib

import validate_v73 as v73

v72 = v73.v72
v71 = v73.v71
v70 = v73.v70
v69 = v73.v69
v68 = v73.v68
v37 = v73.v37
base = v73.base


def inspect_site(image, site, *, back=0x10000, attempts=64):
    low = max(0x66001000, site - back)
    candidates = v68.prologues(image, low, site)
    reaching = []
    for entry in reversed(candidates[-attempts:]):
        cfg = v37.bounded_cfg_listing(
            image, entry, min(site + 0x20, entry + 0x1800),
            stop_at=site, instruction_budget=2048
        )
        if cfg["reached_stop"]:
            reaching.append({
                "entry": base.hx(entry),
                "direct_call_xrefs": base.raw_call_xrefs(
                    image, [entry]
                ).get(base.hx(entry), []),
                "cfg_instruction_count": cfg["instruction_count"],
                "cfg_tail": cfg["instructions"][-24:],
            })
    return {
        "site": base.hx(site),
        "byte_window": v37.linear_listing(image, max(0x66001000, site - 0x40), site + 0x60),
        "direct_call_xrefs": base.raw_call_xrefs(image, [site]).get(base.hx(site), []),
        "absolute_pointer_refs": base.raw_refs(image, site),
        "prologue_candidate_count": len(candidates),
        "reaching_function_candidates": reaching,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v73.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v73.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    sites = {
        "writer_66021582": 0x66021582,
        "writer_660331D7": 0x660331D7,
        "writer_6605B78C": 0x6605B78C,
    }
    audits = {
        name: inspect_site(image, site)
        for name, site in sites.items()
    }
    report["unanchored_a0_writer_resolution_v74"] = {
        "sites": audits,
        "scope": (
            "Wider prologue search, bounded CFG reachability, direct call xrefs, "
            "and exact absolute pointer references. A linear byte window alone "
            "does not establish an instruction boundary or function owner."
        ),
    }
    (out / "report_v74.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print("P0_UNANCHORED_A0_WRITER_RESOLUTION_V74 " + json.dumps(
        report["unanchored_a0_writer_resolution_v74"], sort_keys=True
    ))
    print("P0_REPORT_V74 " + str(out / "report_v74.json"))


if __name__ == "__main__":
    main()
