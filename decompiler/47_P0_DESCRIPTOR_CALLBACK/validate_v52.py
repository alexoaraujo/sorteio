#!/usr/bin/env python3
"""Revision 52: trace callers of the object constructor that installs the Invoke vtable."""
import argparse
import json
import pathlib

import validate_v51 as v51

v50 = v51.v50
v49 = v50.v49
v48 = v49.v48
v47 = v48.v47
v46 = v47.v46
v45 = v46.v45
v44 = v45.v44
v43 = v44.v43
v42 = v43.v42
v41 = v42.v41
v40 = v41.v40
v39 = v40.v39
v37 = v39.v37
base = v39.base


def prologues(image, low, high):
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

    v51.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v51.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    ctor = 0x66009A5E
    callsites = base.raw_call_xrefs(image, [ctor]).get(base.hx(ctor), [])
    assert callsites == ["660099FE", "6604DE9C", "660884E9", "6608EB5F"]

    helper = v37.linear_listing(image, 0x66009740, 0x660097A0)
    caller_audits = []
    for site_text in callsites:
        site = int(site_text, 16)
        low = max(0x66000000, site - 0x400)
        candidates = prologues(image, low, site)
        reaching = []
        for candidate in candidates:
            cfg = v37.bounded_cfg_listing(
                image, int(candidate, 16), site + 0x10,
                stop_at=site, instruction_budget=1024,
            )
            if cfg["reached_stop"]:
                tail = [
                    row for row in cfg["instructions"]
                    if site - 0x40 <= int(row["va"], 16) <= site + 8
                ]
                reaching.append({
                    "candidate_entry": candidate,
                    "instruction_count": cfg["instruction_count"],
                    "edge_count": len(cfg["edges"]),
                    "tail": tail,
                })
        reaching.sort(key=lambda x: int(x["candidate_entry"], 16), reverse=True)
        caller_audits.append({
            "callsite": site_text,
            "call_bytes": image.read_raw(site, 5).hex(),
            "raw_window": image.read_raw(site - 0x20, 0x30).hex(),
            "candidate_count": len(candidates),
            "reaching_candidates": reaching[:5],
        })

    report["invoke_object_constructor_callers_audit"] = {
        "constructor_entry": base.hx(ctor),
        "constructor_entry_bytes": image.read_raw(ctor, 16).hex(),
        "constructor_contract": {
            "this_in": "ECX",
            "base_register": "ESI=ECX",
            "dispatch_subobject": "EDI=ESI+84h",
            "dispatch_vtable_store": "MOV [EDI],0x6601ACB0 at 66009AAB",
            "return": "EAX=ESI; RET",
            "init_helper_calls": ["66009A62 -> 66009740", "66009AA6 -> 66009740"],
        },
        "common_initializer_66009740": helper,
        "common_initializer_call_xrefs": base.raw_call_xrefs(image, [0x66009740]).get("66009740", []),
        "constructor_direct_call_xrefs": callsites,
        "caller_audits": caller_audits,
        "scope": (
            "The constructor-to-vtable relationship is byte-locked. Caller CFGs "
            "are bounded and only report reachable prologue candidates; absent "
            "a candidate, raw callsite bytes remain evidence but not a function "
            "identity. No object class name is inferred."
        ),
    }
    (out / "report_v52.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_INVOKE_OBJECT_CONSTRUCTOR_CALLERS_V52 " + json.dumps(
        report["invoke_object_constructor_callers_audit"], sort_keys=True
    ))
    print("P0_REPORT_V52 " + str(out / "report_v52.json"))


if __name__ == "__main__":
    main()
