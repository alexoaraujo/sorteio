#!/usr/bin/env python3
"""Revision 38: byte-backed identification of the late-bound ProgID resolver strings.

Runs the previous bounded v37 audit unchanged, then records the exact ANSI
strings passed to GetModuleHandleA/GetProcAddress by helper 0x6607009A.
No target executable or DLL is loaded or executed.
"""
import argparse
import json
import pathlib

import validate_v37 as previous

base = previous.base


def read_c_string(image, address, limit=256):
    raw = image.read_raw(address, limit)
    end = raw.find(b"\\x00")
    if end < 0:
        raise AssertionError(f"unterminated string at {base.hx(address)}")
    value = raw[:end]
    return {
        "va": base.hx(address),
        "bytes_hex": value.hex(),
        "ascii": value.decode("ascii", errors="strict"),
        "length": len(value),
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    # Preserve the v36/v37 checks and reports exactly as before.
    previous.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v37.json").read_text(encoding="utf-8"))

    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    module_import = base.import_at(image, 0x66001070)
    proc_import = base.import_at(image, 0x660011F4)
    fallback_import = base.import_at(image, 0x66001954)
    assert module_import == ("kernel32.dll", "GetModuleHandleA")
    assert proc_import == ("kernel32.dll", "GetProcAddress")
    assert fallback_import == ("ole32.dll", "CLSIDFromProgID")

    module_name = read_c_string(image, 0x66019A24)
    proc_name = read_c_string(image, 0x66019A10)
    assert module_name["ascii"] and proc_name["ascii"]

    resolver_cfg = previous.bounded_cfg_listing(
        image, 0x6607009A, 0x66070130, stop_at=0x66070121,
        instruction_budget=128,
    )
    assert resolver_cfg["instruction_count"] > 0
    callsite = previous.linear_listing(image, 0x6605C3D0, 0x6605C430)

    report["prog_id_resolution_audit"] = {
        "module_name_argument": module_name,
        "proc_name_argument": proc_name,
        "iat": {
            "66001070": list(module_import),
            "660011F4": list(proc_import),
            "66001954": list(fallback_import),
        },
        "resolver_cfg": resolver_cfg,
        "caller_6605C3AC_window": callsite,
        "control_flow": [
            "660700A8 passes the module-name pointer to GetModuleHandleA.",
            "660700B3 passes the procedure-name pointer and module handle to GetProcAddress.",
            "The resolved pointer is cached at 0x66110930 when non-null.",
            "When the cached/resolved pointer is null, the code loads the ole32!CLSIDFromProgID IAT entry.",
            "The function is invoked indirectly at 0x660700D9 with the input pointer from [EBP+8] and output pointer from [EBP+0Ch].",
        ],
        "scope": (
            "Byte-backed ANSI string identity and bounded static control flow only. "
            "This does not establish runtime branch selection, semantic origin of the "
            "ProgID input, CLSID identity, COM object identity, or any license-key content."
        ),
    }

    (out / "report_v38.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print("P0_PROGID_RESOLUTION_V38 " + json.dumps(report["prog_id_resolution_audit"], sort_keys=True))
    print("P0_REPORT_V38 " + str(out / "report_v38.json"))


if __name__ == "__main__":
    main()
