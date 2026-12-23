#!/usr/bin/env python3
"""Revision 81: recover the complete bounded body and stack/exit shape at 6605B680."""
import argparse
import json
import pathlib

import validate_v80 as v80

v79 = v80.v79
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


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v80.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v80.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    start = 0x6605B680
    end = 0x6605B900
    cfg = v37.bounded_cfg_listing(
        image, start, end, instruction_budget=1024
    )
    rows = cfg["instructions"]
    returns = [
        row for row in rows
        if row["mnemonic"].startswith("ret")
    ]
    indirect_control = [
        row for row in rows
        if row["mnemonic"] in ("call", "jmp")
        and "[" in row["op_str"]
    ]
    stack_ops = [
        row for row in rows
        if row["mnemonic"] in ("push", "pop", "enter", "leave")
        or ("esp" in row["op_str"].lower())
    ]
    report["complete_body_and_stack_shape_6605B680_v81"] = {
        "cfg_from_6605B680": cfg,
        "return_sites": returns,
        "indirect_control_transfers": indirect_control,
        "stack_operations_and_esp_references": stack_ops,
        "entry_context_bytes": v37.linear_listing(
            image, 0x6605B620, start
        ),
        "post_store_bytes": v37.linear_listing(
            image, 0x6605B78C, 0x6605B820
        ),
        "direct_call_xrefs_to_block": base.raw_call_xrefs(
            image, [start]
        ).get(base.hx(start), []),
        "scope": (
            "The CFG describes paths reachable from the selected block only. "
            "It does not prove that 6605B680 is a function entry. Stack offsets "
            "at this block may reflect caller-established register saves or an "
            "earlier unobserved prologue. The parent-object identity with "
            "66068595 remains unproven."
        ),
    }
    (out / "report_v81.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n",
        encoding="utf-8"
    )
    print("P0_COMPLETE_BODY_STACK_SHAPE_V81 " + json.dumps(
        report["complete_body_and_stack_shape_6605B680_v81"],
        sort_keys=True
    ))
    print("P0_REPORT_V81 " + str(out / "report_v81.json"))


if __name__ == "__main__":
    main()
