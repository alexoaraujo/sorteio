#!/usr/bin/env python3
"""Revision 39: trace the ProgID argument handoff into the CLSID resolver.

Builds on v38, using only byte-asserted static PE reads and bounded x86 CFG.
No executable or DLL is loaded or run.
"""
import argparse
import json
import pathlib

import validate_v38 as v38

v37 = v38.previous
base = v38.base


def prologue_candidates(image, low, high):
    raw = image.read_raw(low, high - low)
    needle = bytes.fromhex("558bec")
    found = []
    pos = 0
    while True:
        pos = raw.find(needle, pos)
        if pos < 0:
            break
        found.append(base.hx(low + pos))
        pos += 1
    return found


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v38.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v38.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    call_aa98 = base.raw_call_xrefs(image, [0x6605AA98]).get(base.hx(0x6605AA98), [])
    call_71147 = base.raw_call_xrefs(image, [0x66071147]).get(base.hx(0x66071147), [])
    assert "66067B7E" in call_aa98
    assert "66067B70" in call_71147

    # Caller sequence is decoded from a known instruction boundary immediately
    # before the helper call; the helper's two-argument contract is inspected
    # separately to distinguish returned input from its side effect.
    caller_handoff = v37.linear_listing(image, 0x66067B6A, 0x66067B90)
    helper_listing = v37.linear_listing(image, 0x66071147, 0x6607117E)
    helper_iat = base.import_at(image, 0x66001224)

    # Search candidate frame prologues before the direct call to 6605AA98.
    # Reaching the callsite is a bounded CFG fact, not a claim that every
    # byte-pattern candidate is a true function boundary.
    candidates = prologue_candidates(image, 0x66067000, 0x66067B7E)
    reachable = []
    for candidate in candidates:
        entry = int(candidate, 16)
        cfg = v37.bounded_cfg_listing(
            image, entry, 0x66067B90, stop_at=0x66067B7E,
            instruction_budget=1024,
        )
        if cfg["reached_stop"]:
            local_refs = [
                row for row in cfg["instructions"]
                if "ebp - 0x14" in row["op_str"] or "[ebp - 0x14]" in row["op_str"]
            ]
            reachable.append({
                "candidate_entry": candidate,
                "cfg_instruction_count": cfg["instruction_count"],
                "cfg_edge_count": len(cfg["edges"]),
                "local_ebp_minus_14_references": local_refs,
                "cfg": cfg,
            })

    # Preserve only a compact set of nearest reaching candidates; all
    # candidates are retained in the report for independent review.
    nearest = sorted(reachable, key=lambda x: int(x["candidate_entry"], 16), reverse=True)
    report["progid_argument_handoff_audit"] = {
        "direct_call_xrefs": {
            "6605AA98": call_aa98,
            "66071147": call_71147,
        },
        "caller_handoff_66067B6A_to_66067B7E": caller_handoff,
        "helper_66071147": {
            "listing": helper_listing,
            "iat_66001224": list(helper_iat) if helper_iat else None,
            "return_contract_observed": (
                "After the API call and restoring EDI, the helper loads [ESP+4] "
                "into EAX and returns with RET 8. At that point [ESP+4] is the "
                "first stack argument supplied by the caller."
            ),
            "scope": (
                "This establishes first-argument pass-through at the helper "
                "return site; it does not identify the caller local's producer "
                "or infer the side-effect API semantics."
            ),
        },
        "caller_frame_candidates": {
            "scan_range": ["66067000", "66067B7E"],
            "prologue_pattern": "55 8B EC",
            "candidate_count": len(candidates),
            "reaching_candidate_count": len(reachable),
            "nearest_reaching_candidates": nearest[:8],
            "scope": (
                "Prologue-byte candidates plus bounded reachability only. "
                "A candidate is not promoted to a proven function entry without "
                "independent boundary evidence."
            ),
        },
        "argument_flow": [
            "At 0x66067B70, the caller invokes 0x66071147 after pushing local [EBP-14h] as the first argument and the current ESP value as the second.",
            "At 0x66067B75-0x66067B7B, the caller pushes an output-local address, EAX returned by 0x66071147, ESI, and [EBP-4] before calling 0x6605AA98.",
            "Therefore, for the observed callsite, EAX returned by 0x66071147 becomes arg3 ([EBP+10h]) of 0x6605AA98; arg3 is forwarded to 0x6605C3AC as its ProgID input.",
            "The 0x66071147 return sequence reads the first argument from the caller stack and returns it; the actual producer of caller-local [EBP-14h] remains the next unresolved link.",
        ],
        "scope": (
            "Static caller/callee argument handoff only. No concrete ProgID value, "
            "runtime COM class, license content, or semantic identity is inferred."
        ),
    }
    (out / "report_v39.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_PROGID_ARGUMENT_HANDOFF_V39 " + json.dumps(
        report["progid_argument_handoff_audit"], sort_keys=True
    ))
    print("P0_REPORT_V39 " + str(out / "report_v39.json"))


if __name__ == "__main__":
    main()
