#!/usr/bin/env python3
"""Revision 95: identify owners and register sources for calls into 660653AB."""
import argparse
import json
import pathlib
import validate_v36 as base
import validate_v37 as v37

SITES = [0x66048E08, 0x6604A0D6, 0x6605A047]
TARGET = 0x660653AB


def reg_writes(rows, reg):
    out = []
    for row in rows:
        mnemonic = row["mnemonic"].lower()
        operands = row["op_str"].strip().lower()
        dst = operands.split(",", 1)[0].strip() if "," in operands else operands
        if dst == reg and mnemonic not in ("cmp", "test", "push"):
            out.append(row)
    return out


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    parser.add_argument("--max-back", type=lambda x: int(x, 0), default=0x4000)
    args = parser.parse_args()
    out = args.out.resolve()
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]
    reports = []
    for site in SITES:
        owners = base.owner_candidates(image, site, budget=12000)
        owner_reports = []
        for owner in owners:
            start = int(owner["root"], 16)
            listing = v37.linear_listing(image, start, site + 5)
            ecx_defs = reg_writes(listing, "ecx")
            esi_defs = reg_writes(listing, "esi")
            owner_reports.append({
                "owner": owner,
                "last_ecx_definition": ecx_defs[-1] if ecx_defs else None,
                "ecx_definitions": ecx_defs,
                "last_esi_definition": esi_defs[-1] if esi_defs else None,
                "esi_definitions": esi_defs,
                "callsite_tail": [row for row in listing if int(row["va"], 16) >= site - 0x40],
            })
        reports.append({
            "callsite": base.hx(site),
            "target": base.hx(TARGET),
            "owner_candidates": owner_reports,
            "raw_bytes_before_call": image.read_raw(site - 32, 37).hex(),
        })
    report = {
        "target_method": base.hx(TARGET),
        "callers": reports,
        "raw_refs_to_6605A045": base.raw_refs(image, 0x6605A045),
        "raw_refs_to_660653AB": base.raw_refs(image, TARGET),
        "direct_calls_to_6605A045": base.raw_call_xrefs(image, [0x6605A045]).get(base.hx(0x6605A045), []),
        "conclusion": (
            "A caller owner is promoted only when owner_candidates yields a bounded "
            "CFG reaching the verified CALL. Register definitions are candidates "
            "for this-pointer provenance and require path review."
        ),
        "scope": "Static PE-only analysis; no original executable or DLL is run.",
    }
    (out / "report_v95.json").write_text(json.dumps(report,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print("P0_660653AB_CALLER_OWNERS_V95 "+json.dumps(report,sort_keys=True))
    print("P0_REPORT_V95 "+str(out/"report_v95.json"))


if __name__ == "__main__":
    main()
