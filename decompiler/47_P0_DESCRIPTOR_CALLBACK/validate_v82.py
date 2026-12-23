#!/usr/bin/env python3
"""Revision 82: inspect callees and callsite contracts of the 6605B680 unlink path."""
import argparse
import json
import pathlib

import validate_v81 as v81

v80 = v81.v80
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

    v81.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v81.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    callsites = [
        {"site": 0x6605B6DE, "target": 0x660566E3, "role": "cleanup notification candidate"},
        {"site": 0x6605B6F8, "target": 0x6604C692, "role": "node-associated helper candidate"},
        {"site": 0x6605B702, "target": 0x6604C800, "role": "node-associated helper candidate"},
        {"site": 0x6605B77F, "target": 0x6605B648, "role": "unlink/list helper candidate"},
    ]
    callee_audits = {}
    for item in callsites:
        target = item["target"]
        key = base.hx(target)
        refs = base.raw_call_xrefs(image, [target]).get(key, [])
        callee_audits[key] = {
            "callsite_inside_6605B680": base.hx(item["site"]),
            "role_label_is_provisional": item["role"],
            "callsite_bytes": image.read_raw(item["site"], 5).hex(),
            "all_direct_call_xrefs": refs,
            "caller_contexts": [
                {
                    "callsite": site,
                    "listing": v37.linear_listing(
                        image, max(0x66000000, int(site, 16) - 0x18),
                        int(site, 16) + 8
                    ),
                }
                for site in refs
            ],
            "callee_bounded_cfg": v37.bounded_cfg_listing(
                image, target, target + 0x180, instruction_budget=256
            ),
            "callee_linear_listing": v37.linear_listing(
                image, target, target + 0x180
            ),
            "scope": (
                "Address is a direct-call target candidate. Bounded disassembly "
                "does not prove a complete function boundary, semantic type, "
                "ownership, or identity of the receiver."
            ),
        }

    # Record the exact local register/stack setup at the four calls.
    body = report["complete_body_and_stack_shape_6605B680_v81"]
    rows = {row["va"]: row for row in body["cfg_from_6605B680"]["instructions"]}
    call_contracts = []
    for item in callsites:
        site = base.hx(item["site"])
        call_contracts.append({
            "site": site,
            "target": base.hx(item["target"]),
            "immediately_preceding_instructions": [
                rows[va] for va in sorted(rows)
                if int(site, 16) - 0x10 <= int(va, 16) < int(site, 16)
            ],
            "call_instruction": rows[site],
            "interpretation": (
                "Only explicit register/stack preparation is recorded; no "
                "semantic argument names are assigned."
            ),
        })

    report["unlink_path_callee_and_callsite_audit_v82"] = {
        "callsite_contracts": call_contracts,
        "callee_audits": callee_audits,
        "entry_status": (
            "No direct CALL xref to 6605B680 was found in prior bounded audits. "
            "This revision follows its direct callees only; it does not resolve "
            "an indirect entry mechanism or establish a containing function."
        ),
        "descriptor_identity": (
            "The object loaded from [ESP+14h] at 6605B680 remains unaliased "
            "to the receiver used by 66068595."
        ),
    }
    (out / "report_v82.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n",
        encoding="utf-8"
    )
    print("P0_UNLINK_PATH_CALLEE_AUDIT_V82 " + json.dumps(
        report["unlink_path_callee_and_callsite_audit_v82"], sort_keys=True
    ))
    print("P0_REPORT_V82 " + str(out / "report_v82.json"))


if __name__ == "__main__":
    main()
