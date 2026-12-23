#!/usr/bin/env python3
"""Revision 79: resolve the 6605B680 block boundary and descriptor parent alias."""
import argparse
import json
import pathlib

import validate_v78 as v78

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
v37 = v69.v37
base = v69.base


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v78.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v78.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    targets = [
        0x6605B680, 0x6605B681, 0x6605B6FF, 0x6605B701,
        0x6605B707, 0x6605B753, 0x6605B78C,
    ]
    branch_refs = v78.cross_module_branch_refs(
        base.ROOT / "decompiler/sorteio_original", targets
    )
    pointer_refs = v78.all_module_refs(
        base.ROOT / "decompiler/sorteio_original", targets
    )
    entries = v68.prologues(image, 0x6604B680, 0x6605B680)
    reaching = []
    for entry in entries[-64:]:
        c = v37.bounded_cfg_listing(
            image, entry, 0x6605B793,
            stop_at=0x6605B78C, instruction_budget=8192
        )
        if c["reached_stop"]:
            reaching.append({
                "entry": base.hx(entry),
                "direct_call_xrefs": base.raw_call_xrefs(
                    image, [entry]
                ).get(base.hx(entry), []),
                "cfg_tail": c["instructions"][-40:],
            })

    report["descriptor_parent_alias_6605B680_v79"] = {
        "bytes_before_block": v37.linear_listing(image, 0x6605B640, 0x6605B680),
        "block_entry_window": v37.linear_listing(image, 0x6605B680, 0x6605B720),
        "cfg_6605B680_to_store": v37.bounded_cfg_listing(
            image, 0x6605B680, 0x6605B793,
            stop_at=0x6605B78C, instruction_budget=1024
        ),
        "cfg_6605B753_to_store": v37.bounded_cfg_listing(
            image, 0x6605B753, 0x6605B793,
            stop_at=0x6605B78C, instruction_budget=256
        ),
        "nearby_reaching_prologue_candidates": reaching,
        "branch_references_by_module": branch_refs,
        "pointer_references_by_module": pointer_refs,
        "scope": (
            "The expression [ [EDI+30h]+A0h ]=[EDI+2Ch] is established "
            "within the block. The EDI loaded from [ESP+14h] has not yet "
            "been proven identical to the EDI/this used by 66068595."
        ),
    }
    (out / "report_v79.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print("P0_DESCRIPTOR_PARENT_ALIAS_6605B680_V79 " + json.dumps(
        report["descriptor_parent_alias_6605B680_v79"], sort_keys=True
    ))
    print("P0_REPORT_V79 " + str(out / "report_v79.json"))


if __name__ == "__main__":
    main()
