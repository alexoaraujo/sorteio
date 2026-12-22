#!/usr/bin/env python3
"""Revision 64: trace context helper 66050CA9 and the object passed to 660329D1."""
import argparse
import json
import pathlib

import validate_v63 as v63

v62 = v63.v62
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
v39 = v40.v40 if hasattr(v40, "v40") else v40
v37 = v39.v37
base = v39.base


def helper(image, address, span=0x400):
    entry = int(address, 16)
    end = min(entry + span, 0x660FFFFF)
    cfg = v37.bounded_cfg_listing(image, entry, end, instruction_budget=1536)
    return {
        "entry": address,
        "linear_listing": v37.linear_listing(image, entry, end),
        "cfg": cfg,
        "direct_call_xrefs": base.raw_call_xrefs(image, [entry]).get(base.hx(entry), []),
        "field_74_hits": [
            row for row in cfg["instructions"]
            if "0x74" in row["op_str"]
        ],
        "field_148_hits": [
            row for row in cfg["instructions"]
            if "0x148" in row["op_str"]
        ],
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v63.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v63.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    descriptor_full = v37.bounded_cfg_listing(
        image, 0x66032196, 0x66032600, instruction_budget=2048
    )
    helpers = {
        "66050CA9": helper(image, "66050CA9"),
        "660329D1": helper(image, "660329D1"),
        "66032C79": helper(image, "66032C79"),
        "66031F79": helper(image, "66031F79"),
    }
    descriptor_calls = [
        row for row in descriptor_full["instructions"]
        if row["mnemonic"] == "call"
    ]
    descriptor_74 = [
        row for row in descriptor_full["instructions"]
        if "0x74" in row["op_str"]
    ]

    report["descriptor_context_and_interface_output_v64"] = {
        "descriptor_function_66032196": {
            "cfg": descriptor_full,
            "calls": descriptor_calls,
            "field_74_hits": descriptor_74,
            "ebx_arg2": "MOV EBX,[EBP+0Ch] at 6603219D",
            "esi_source": [
                "660321A2 LEA EAX,[EBP-0Ch]; push EAX; MOV ECX,EBX; CALL 66050CA9",
                "6603228B MOV EAX,[EBP-0Ch]; MOV ESI,[EAX+20h]",
            ],
        },
        "context_and_interface_helpers": helpers,
        "flow_to_329d1": [
            "66032196 passes [EBP+14h] as arg3 to 660329D1 at 66032360.",
            "660329D1 receives arg2 in ESI and arg3 in [EBP+14h].",
            "660329D1 stores the output of 66032C79 in [ESI+148h].",
        ],
        "scope": (
            "This traces the object pointer and context helper with RET-terminating "
            "CFGs. It does not equate ESI+148h with child+74h without proving "
            "the ESI-to-child base adjustment."
        ),
    }
    (out / "report_v64.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_DESCRIPTOR_CONTEXT_INTERFACE_OUTPUT_V64 " + json.dumps(
        report["descriptor_context_and_interface_output_v64"], sort_keys=True
    ))
    print("P0_REPORT_V64 " + str(out / "report_v64.json"))


if __name__ == "__main__":
    main()
