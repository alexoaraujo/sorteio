#!/usr/bin/env python3
"""Revision 73: inspect complete bounded caller CFGs for A0-writer callsites."""
import argparse
import json
import pathlib

import validate_v72 as v72

v71 = v72.v71
v70 = v72.v70
v69 = v72.v69
v68 = v72.v68
v37 = v72.v37
base = v72.base


def caller_cfg(image, entry, callsite):
    cfg = v37.bounded_cfg_listing(
        image, entry, callsite + 0x20,
        stop_at=callsite, instruction_budget=2048
    )
    rows = cfg["instructions"]
    field_hits = [
        row for row in rows
        if any(token in row["op_str"].lower() for token in ("0x30", "0x34", "0xa0", "0x28"))
    ]
    return {
        "entry": base.hx(entry),
        "callsite": base.hx(callsite),
        "cfg_reaches_callsite": cfg["reached_stop"],
        "instruction_count": cfg["instruction_count"],
        "instructions": rows,
        "field_hits": field_hits,
        "callsite_tail": rows[-40:],
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v72.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v72.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    roots = {
        "call_66098C85_from_66073888": (0x660736FA, 0x66073888),
        "call_66098C85_from_66073C9C": (0x66073A5C, 0x66073C9C),
        "call_66098C85_from_66074338": (0x6607415D, 0x66074338),
        "call_66098C85_from_66074897": (0x660745A7, 0x66074897),
        "call_66098C85_from_66085676": (0x6608526D, 0x66085676),
        "call_66098C85_from_660BEE21": (0x660BEC66, 0x660BEE21),
        "call_6609CF3D_from_660C0482": (0x660C02D0, 0x660C0482),
        "call_6609CFBE_from_660C0348": (0x660C02D0, 0x660C0348),
        "call_66068595_from_660687B0": (0x660687A4, 0x660687B0),
    }
    audits = {
        name: caller_cfg(image, entry, site)
        for name, (entry, site) in roots.items()
    }
    report["a0_writer_caller_register_provenance_v73"] = {
        "caller_cfgs": audits,
        "scope": (
            "Full bounded intraprocedural caller CFGs to direct callsites. "
            "Field offsets and argument-register preparation are recorded; "
            "the report does not assert aliasing between independently passed "
            "objects without a continuous reaching-definition chain."
        ),
    }
    (out / "report_v73.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print("P0_A0_WRITER_CALLER_REGISTER_PROVENANCE_V73 " + json.dumps(
        report["a0_writer_caller_register_provenance_v73"], sort_keys=True
    ))
    print("P0_REPORT_V73 " + str(out / "report_v73.json"))


if __name__ == "__main__":
    main()
