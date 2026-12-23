#!/usr/bin/env python3
"""Revision 51: recover the function entry and EDI/ESI relation for the vtable installer."""
import argparse
import json
import pathlib

import validate_v50 as v50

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


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v50.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v50.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    target = 0x66009AAB
    ret = 0x66009AF6
    candidates = []
    for start in range(0x66009A40, target + 1):
        rows = v37.linear_listing(image, start, 0x66009B10)
        by_va = {int(row["va"], 16): i for i, row in enumerate(rows)}
        if target not in by_va or ret not in by_va:
            continue
        prefix = rows[:by_va[target]]
        if not prefix:
            continue
        first = prefix[0]
        reg_pushes = [
            row for row in prefix[:8]
            if row["mnemonic"] == "push" and row["op_str"] in ("esi", "edi", "ebx")
        ]
        relation = [
            row for row in prefix
            if ("edi" in row["op_str"] and "esi" in row["op_str"])
            or ("0x84" in row["op_str"] and ("edi" in row["op_str"] or "esi" in row["op_str"]))
        ]
        candidates.append({
            "start": base.hx(start),
            "first_instruction": first,
            "prologue_register_pushes": reg_pushes,
            "edi_esi_relation_candidates": relation,
            "listing": rows,
        })
    candidates.sort(
        key=lambda x: (
            len(x["prologue_register_pushes"]) > 0,
            int(x["start"], 16),
        ),
        reverse=True,
    )

    for candidate in candidates[:12]:
        entry = int(candidate["start"], 16)
        candidate["call_xrefs_to_start"] = base.raw_call_xrefs(image, [entry]).get(base.hx(entry), [])

    report["invoke_vtable_constructor_entry_audit"] = {
        "installer_target": base.hx(target),
        "return_va": base.hx(ret),
        "candidate_count": len(candidates),
        "candidate_linear_functions": candidates[:12],
        "scope": (
            "Linear decoding candidates that include both the vtable store and "
            "RET. The first decoded instruction and register-save pattern are "
            "review evidence, not a proven function boundary absent independent "
            "caller/CFG evidence."
        ),
    }
    (out / "report_v51.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_INVOKE_VTABLE_CONSTRUCTOR_ENTRY_V51 " + json.dumps(
        report["invoke_vtable_constructor_entry_audit"], sort_keys=True
    ))
    print("P0_REPORT_V51 " + str(out / "report_v51.json"))


if __name__ == "__main__":
    main()
