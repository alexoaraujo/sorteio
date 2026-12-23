#!/usr/bin/env python3
"""Revision 70: validate candidate +A0 field writers against bounded function CFGs."""
import argparse
import json
import pathlib

import validate_v69 as v69

v68 = v69.v68
v37 = v69.v37
base = v69.base


def containing_functions(image, site, *, back=0x800, attempts=16):
    low = max(0x66001000, site - back)
    candidates = v68.prologues(image, low, site)
    result = []
    for entry in reversed(candidates[-attempts:]):
        cfg = v37.bounded_cfg_listing(
            image, entry, min(site + 0x20, entry + 0x800),
            stop_at=site, instruction_budget=1024
        )
        if cfg["reached_stop"]:
            result.append({
                "entry": base.hx(entry),
                "direct_call_xrefs": base.raw_call_xrefs(
                    image, [entry]
                ).get(base.hx(entry), []),
                "cfg_to_site_instruction_count": cfg["instruction_count"],
                "cfg_to_site_tail": cfg["instructions"][-16:],
            })
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v69.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v69.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    writers = report["descriptor_argument4_subobject_provenance_v69"]["field_writer_candidates"]
    a0_sites = writers["object_plus_A0"]
    validated_a0 = []
    for candidate in a0_sites:
        site = int(candidate["va"], 16)
        validated_a0.append({
            "candidate": candidate,
            "containing_function_candidates": containing_functions(image, site),
            "byte_window": v37.linear_listing(image, max(0x66001000, site - 0x10), site + 0x18),
        })

    # Keep object-register +28 writers in the same bounded windows as each +A0
    # writer; stack-local [ESP/EBP+28h] writes are excluded from this shortlist.
    plus28 = [
        item for item in writers["object_plus_28"]
        if not any(token in item["op_str"].lower() for token in ("[esp", "[ebp"))
    ]
    related_plus28 = []
    for a0 in validated_a0:
        entries = {
            int(fn["entry"], 16)
            for fn in a0["containing_function_candidates"]
        }
        for candidate in plus28:
            site = int(candidate["va"], 16)
            if any(entry <= site < entry + 0x800 for entry in entries):
                related_plus28.append(candidate)

    report["a0_writer_cfg_validation_v70"] = {
        "a0_writer_candidate_count": len(a0_sites),
        "a0_writer_candidates_with_reaching_cfg": sum(
            bool(item["containing_function_candidates"]) for item in validated_a0
        ),
        "a0_writer_candidates": validated_a0,
        "object_plus_28_writers_in_same_function_windows": related_plus28,
        "scope": (
            "The executable-section sweep from v69 supplies candidate sites. "
            "A candidate is promoted only to a bounded function-CFG-reachable "
            "write instruction; receiver identity and alias to descriptor arg4 "
            "remain unproven unless independently linked."
        ),
    }
    (out / "report_v70.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print("P0_A0_WRITER_CFG_VALIDATION_V70 " + json.dumps(
        report["a0_writer_cfg_validation_v70"], sort_keys=True
    ))
    print("P0_REPORT_V70 " + str(out / "report_v70.json"))


if __name__ == "__main__":
    main()
