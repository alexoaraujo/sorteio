#!/usr/bin/env python3
"""Revision 63: re-audit the true descriptor function entry 0x66032196 after RET fix."""
import argparse
import json
import pathlib

import validate_v62 as v62

v61 = v62.v61
v60 = v61.v60
v59 = v60.v59
v58 = v59.v58
v57 = v58.v57
v56 = v57.v56
v55 = v56.v55
v54 = v55.v54
v53 = v54.v53
v52 = v53.v52
v51 = v52.v51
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


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v62.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v62.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    wrapper = 0x66032156
    descriptor_fn = 0x66032196
    wrapper_listing = v37.linear_listing(image, wrapper, 0x66032196)
    wrapper_cfg = v37.bounded_cfg_listing(image, wrapper, 0x66032196, instruction_budget=512)
    descriptor_cfg = v37.bounded_cfg_listing(
        image, descriptor_fn, 0x66032380, instruction_budget=1536
    )
    descriptor_rows = descriptor_cfg["instructions"]
    calls = [
        row for row in descriptor_rows
        if row["mnemonic"] == "call"
    ]
    callsite_slices = {}
    for target in ("660099b4", "6600993d", "660329d1"):
        match = next((i for i, row in enumerate(descriptor_rows)
                      if row["mnemonic"] == "call" and target in row["op_str"].lower()), None)
        if match is not None:
            callsite_slices[target] = descriptor_rows[max(0, match-7):match+1]
    target_addrs = {
        "66031F79": 0x66031F79,
        "66032009": 0x66032009,
        "660099B4": 0x660099B4,
        "6600993D": 0x6600993D,
        "6600C9B4": 0x6600C9B4,
        "66007FC4": 0x66007FC4,
        "660329D1": 0x660329D1,
    }
    target_call_xrefs = {
        key: base.raw_call_xrefs(image, [value]).get(base.hx(value), [])
        for key, value in target_addrs.items()
    }
    field80 = [
        row for row in descriptor_rows
        if "[ebx + 0x80]" in row["op_str"]
    ]
    field74 = [
        row for row in descriptor_rows
        if any(token in row["op_str"] for token in (
            "[ebx + 0x74]", "[eax + 0x74]", "[esi + 0x74]", "[edi + 0x74]",
        ))
    ]

    # Caller 66068595 passes [EAX+58h] as arg2 to wrapper 66032156.
    parent_cfg = v37.bounded_cfg_listing(
        image, 0x66068595, 0x66068680, instruction_budget=512
    )
    parent_arg2 = [
        row for row in parent_cfg["instructions"]
        if int(row["va"], 16) in (0x660685C5, 0x660685D4, 0x660685D7, 0x660685DA)
    ]

    report["corrected_descriptor_constructor_flow_v63"] = {
        "wrapper_66032156": {
            "linear_listing": wrapper_listing,
            "cfg": wrapper_cfg,
            "direct_call_xrefs": base.raw_call_xrefs(image, [wrapper]).get(base.hx(wrapper), []),
            "calls_descriptor_function": "CALL 0x66032196 at 0x66032168",
        },
        "descriptor_function_66032196": {
            "direct_call_xrefs": base.raw_call_xrefs(image, [descriptor_fn]).get(base.hx(descriptor_fn), []),
            "cfg": descriptor_cfg,
            "call_instructions": calls,
            "callsite_argument_slices": callsite_slices,
            "target_call_xrefs": target_call_xrefs,
            "ebx_definition": "MOV EBX,[EBP+0Ch] at 0x6603219D (arg2)",
            "field_80_accesses": field80,
            "field_74_accesses": field74,
        },
        "parent_to_descriptor_argument_flow": {
            "parent_method": "0x66068595",
            "parent_cfg": parent_cfg,
            "argument_setup": parent_arg2,
            "chain": [
                "66068595: EAX=[EDI+30h]",
                "66068595: push [EAX+58h] as arg2 to 66032156",
                "66032156: forwards arg2 to 66032196",
                "66032196: EBX=[EBP+0Ch] (arg2)",
                "66032196: uses [EBX+80h] for the separate 0x434-byte helper object",
            ],
        },
        "scope": (
            "All CFGs use the corrected RET-terminating traversal. The chain "
            "proves EBX originates from [EAX+58h] and that [EBX+80h] is a field "
            "of that pointed-to object. It does not prove equivalence to "
            "parent+74h or any child+74h field."
        ),
    }
    (out / "report_v63.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_CORRECTED_DESCRIPTOR_CONSTRUCTOR_FLOW_V63 " + json.dumps(
        report["corrected_descriptor_constructor_flow_v63"], sort_keys=True
    ))
    print("P0_REPORT_V63 " + str(out / "report_v63.json"))


if __name__ == "__main__":
    main()
