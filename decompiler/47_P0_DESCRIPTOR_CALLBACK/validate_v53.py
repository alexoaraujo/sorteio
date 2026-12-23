#!/usr/bin/env python3
"""Revision 53: trace the heap-allocation path that constructs the Invoke receiver."""
import argparse
import json
import pathlib

import validate_v52 as v52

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

    v52.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v52.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    alloc_import = base.import_at(image, 0x660010D0)
    assert alloc_import == ("kernel32.dll", "HeapAlloc"), alloc_import
    wrapper_entry = 0x6600993D
    wrapper_callers = base.raw_call_xrefs(image, [wrapper_entry]).get(base.hx(wrapper_entry), [])
    allocator_entry = 0x660099B4
    allocator_callers = base.raw_call_xrefs(image, [allocator_entry]).get(base.hx(allocator_entry), [])
    allocator_cfg = v37.bounded_cfg_listing(
        image, allocator_entry, 0x66009A5E, stop_at=0x660099FE,
        instruction_budget=1024,
    )
    assert allocator_cfg["reached_stop"]
    relevant = [
        row for row in allocator_cfg["instructions"]
        if 0x660099D0 <= int(row["va"], 16) <= 0x66009A05
    ]

    report["invoke_receiver_heap_allocation_audit"] = {
        "heap_alloc_iat": {
            "address": "660010D0",
            "import": list(alloc_import),
        },
        "wrapper_entry": base.hx(wrapper_entry),
        "wrapper_direct_call_xrefs": wrapper_callers,
        "allocator_entry": base.hx(allocator_entry),
        "allocator_direct_call_xrefs": allocator_callers,
        "allocator_cfg": allocator_cfg,
        "allocation_sequence": relevant,
        "allocation_contract": {
            "heap_handle_source": "[0x6610E6C8]",
            "size": "0x104 bytes",
            "flags": "0x8 (HEAP_ZERO_MEMORY)",
            "api": "HeapAlloc",
            "returned_allocation": "EAX",
            "header_store": "MOV [EAX],ESI",
            "constructor_this": "ECX=EAX+4",
            "constructor": "CALL 0x66009A5E",
            "constructor_return": "EAX=object base (ESI inside constructor)",
        },
        "interpretation": (
            "The wrapper 0x6600993D calls allocator 0x660099B4, which obtains 0x104 bytes from HeapAlloc, stores "
            "the heap-handle value in the first DWORD, advances the pointer by 4, "
            "and passes that adjusted address as ECX to the multi-interface "
            "constructor that installs the IDispatch subobject at +84h."
        ),
        "scope": (
            "Static allocator call/argument evidence. The identity of the higher-level "
            "owner and the meaning of the allocated runtime class remain unresolved."
        ),
    }
    (out / "report_v53.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_INVOKE_RECEIVER_HEAP_ALLOCATION_V53 " + json.dumps(
        report["invoke_receiver_heap_allocation_audit"], sort_keys=True
    ))
    print("P0_REPORT_V53 " + str(out / "report_v53.json"))


if __name__ == "__main__":
    main()
