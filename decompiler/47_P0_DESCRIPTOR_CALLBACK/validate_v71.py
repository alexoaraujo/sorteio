#!/usr/bin/env python3
"""Revision 71: correlate A0 writers with descriptor and normalizer function CFGs."""
import argparse
import json
import pathlib

import validate_v70 as v70

v69 = v70.v69
v68 = v69.v68
v37 = v69.v37
base = v69.base


def field_audit(image, entry, end):
    cfg = v37.bounded_cfg_listing(image, entry, end, instruction_budget=2048)
    rows = cfg["instructions"]
    hits = [
        row for row in rows
        if any(token in row["op_str"].lower() for token in ("0xa0", "0x28", "0x74"))
    ]
    write_like = []
    for row in hits:
        first = row["op_str"].lower().split(",", 1)[0]
        if "[" in first and row["mnemonic"].lower() in {
            "mov", "add", "sub", "and", "or", "xor", "inc", "dec",
            "xchg", "cmpxchg", "neg", "not", "shl", "shr", "sar",
        }:
            write_like.append(row)
    xrefs = base.raw_call_xrefs(image, [entry]).get(base.hx(entry), [])
    callers = []
    for site_text in xrefs:
        site = int(site_text, 16)
        start = max(0x66001000, site - 0x20)
        callers.append({
            "callsite": site_text,
            "window": v37.linear_listing(image, start, site + 5),
        })
    return {
        "entry": base.hx(entry),
        "cfg": cfg,
        "field_hits": hits,
        "write_like_hits": write_like,
        "direct_call_xrefs": xrefs,
        "caller_windows": callers,
    }


def reaching_entries(image, site, back=0x2000, attempts=24):
    candidates = v68.prologues(image, max(0x66001000, site - back), site)
    out = []
    for entry in reversed(candidates[-attempts:]):
        cfg = v37.bounded_cfg_listing(
            image, entry, min(site + 0x20, entry + 0x1000),
            stop_at=site, instruction_budget=1536
        )
        if cfg["reached_stop"]:
            out.append({
                "entry": base.hx(entry),
                "direct_call_xrefs": base.raw_call_xrefs(
                    image, [entry]
                ).get(base.hx(entry), []),
                "cfg_tail": cfg["instructions"][-20:],
            })
    return out


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v70.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v70.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    roots = {
        "descriptor_66032196": (0x66032196, 0x66032600),
        "descriptor_parser_660329D1": (0x660329D1, 0x66032C00),
        "normalizer_6605B589": (0x6605B589, 0x6605B900),
        "parent_method_66068595": (0x66068595, 0x66068660),
        "a0_writer_6600AB41": (0x6600AB41, 0x6600AC80),
        "a0_writer_66098C85": (0x66098C85, 0x66099000),
        "a0_writer_6609CF3D": (0x6609CF3D, 0x6609D020),
        "a0_writer_6609CFBE": (0x6609CFBE, 0x6609D020),
        "nested_helper_66032876": (0x66032876, 0x66032A80),
    }
    audits = {
        name: field_audit(image, entry, end)
        for name, (entry, end) in roots.items()
    }
    unanchored = {
        "66021582": reaching_entries(image, 0x66021582),
        "660331D7": reaching_entries(image, 0x660331D7),
        "6605B78C": reaching_entries(image, 0x6605B78C),
    }
    report["descriptor_a0_writer_correlation_v71"] = {
        "function_audits": audits,
        "unanchored_candidate_reachability": unanchored,
        "scope": (
            "Intraprocedural CFG and direct-call cross-reference correlation. "
            "Field-offset matches do not establish object identity. Candidate "
            "function roots are retained as candidates unless their caller and "
            "receiver provenance are independently tied to descriptor arg4."
        ),
    }
    (out / "report_v71.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print("P0_DESCRIPTOR_A0_WRITER_CORRELATION_V71 " + json.dumps(
        report["descriptor_a0_writer_correlation_v71"], sort_keys=True
    ))
    print("P0_REPORT_V71 " + str(out / "report_v71.json"))


if __name__ == "__main__":
    main()
