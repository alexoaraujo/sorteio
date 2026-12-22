#!/usr/bin/env python3
"""Revision 50: decode the vtable installer block and adjacent interface cells."""
import argparse
import json
import pathlib
import struct

import validate_v49 as v49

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

    v49.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v49.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    target = 0x66009AAB
    expected = bytes.fromhex("c707b0ac0166")
    assert image.read_raw(target, len(expected)) == expected
    candidates = []
    for start in range(0x66009A40, target + 1):
        rows = v37.linear_listing(image, start, 0x66009B80)
        hit = next((i for i, row in enumerate(rows) if int(row["va"], 16) == target), None)
        if hit is not None and bytes.fromhex(rows[hit]["bytes"]) == expected:
            candidates.append({
                "start": base.hx(start),
                "instructions_before_target": hit,
                "listing": rows,
            })
    candidates.sort(key=lambda x: int(x["start"], 16), reverse=True)

    adjacent = []
    for address in (0x6601ACB0, 0x6601ACA0):
        entries = []
        for slot in range(0, 0x1C, 4):
            value = struct.unpack("<I", image.read_raw(address + slot, 4))[0]
            entries.append({"slot": f"+{slot:02X}h", "value": base.hx(value)})
        adjacent.append({
            "base": base.hx(address),
            "entries": entries,
            "reference_sites": base.raw_refs(image, address),
        })

    report["invoke_vtable_installer_block_audit"] = {
        "installer_instruction": {
            "va": base.hx(target),
            "bytes": image.read_raw(target, 6).hex(),
            "decoded_effect": "MOV DWORD PTR [EDI], 0x6601ACB0",
        },
        "adjacent_instruction_bytes": image.read_raw(target + 6, 32).hex(),
        "linear_decode_candidates": candidates[:6],
        "adjacent_pointer_tables": adjacent,
        "edi_role": (
            "At this store, EDI is the address receiving the IDispatch vtable "
            "pointer. This is consistent with the Invoke method subtracting 0x84 "
            "from its this pointer, but does not alone prove the full object layout."
        ),
        "scope": (
            "Byte-backed vtable installation and adjacent pointer-table inspection. "
            "Candidate linear decode starts are review aids, not proven function entries."
        ),
    }
    (out / "report_v50.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_INVOKE_VTABLE_INSTALLER_BLOCK_V50 " + json.dumps(
        report["invoke_vtable_installer_block_audit"], sort_keys=True
    ))
    print("P0_REPORT_V50 " + str(out / "report_v50.json"))


if __name__ == "__main__":
    main()
