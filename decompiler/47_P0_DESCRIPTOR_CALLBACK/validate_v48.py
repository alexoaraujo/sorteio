#!/usr/bin/env python3
"""Revision 48: reconstruct the vtable containing the IDispatch::Invoke entry."""
import argparse
import json
import pathlib
import struct

import validate_v47 as v47

v46 = v47.v46
v45 = v46.v45
v44 = v45.v44
v43 = v44.v43
v42 = v43.v42
v41 = v42.v41
v40 = v41.v40
v39 = v40.v39
base = v39.base


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v47.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v47.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    invoke = 0x660675C2
    cell = 0x6601ACC8
    assert struct.unpack("<I", image.read_raw(cell, 4))[0] == invoke
    table = cell - 0x18
    entries = []
    for slot in range(0, 0x1C, 4):
        target = struct.unpack("<I", image.read_raw(table + slot, 4))[0]
        entries.append({
            "slot_offset": f"+{slot:02X}h",
            "cell_va": base.hx(table + slot),
            "target_va": base.hx(target),
            "target_in_runtime_image": image.base <= target < image.base + len(image.data),
            "direct_call_xrefs": base.raw_call_xrefs(image, [target]).get(base.hx(target), []),
            "absolute_pointer_refs": base.raw_refs(image, target),
        })

    table_refs = base.raw_refs(image, table)
    report["invoke_vtable_audit"] = {
        "invoke_target": base.hx(invoke),
        "invoke_cell": base.hx(cell),
        "candidate_vtable_base": base.hx(table),
        "candidate_vtable_size": 0x1C,
        "entries": entries,
        "vtable_base_reference_sites": table_refs,
        "vtable_base_reference_contexts": [
            {
                "site": site,
                "bytes": image.read_raw(max(0x66000000, int(site, 16)-8), 20).hex(),
            }
            for site in table_refs
        ],
        "expected_IDispatch_slot_order": [
            "IUnknown::QueryInterface",
            "IUnknown::AddRef",
            "IUnknown::Release",
            "IDispatch::GetTypeInfoCount",
            "IDispatch::GetTypeInfo",
            "IDispatch::GetIDsOfNames",
            "IDispatch::Invoke",
        ],
        "scope": (
            "The +18h cell is byte-locked to 0x660675C2. Slot names are assigned "
            "by the standard IDispatch vtable contract; object construction and "
            "runtime receiver identity remain separate questions."
        ),
    }
    (out / "report_v48.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_INVOKE_VTABLE_V48 " + json.dumps(
        report["invoke_vtable_audit"], sort_keys=True
    ))
    print("P0_REPORT_V48 " + str(out / "report_v48.json"))


if __name__ == "__main__":
    main()
