#!/usr/bin/env python3
"""Revision 41: resolve the OLEAUT32 ordinal crosswalk for dispatch parsing."""
import argparse
import hashlib
import json
import pathlib

import pefile
import validate_v40 as v40

v39 = v40.v39
base = v40.base


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v40.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v40.json").read_text(encoding="utf-8"))

    ole_path = base.ROOT / "decompiler/sorteio_original/OLEAUT32.DLL"
    ole = pefile.PE(str(ole_path), fast_load=False)
    exports = {}
    for symbol in ole.DIRECTORY_ENTRY_EXPORT.symbols:
        if symbol.name:
            exports[symbol.ordinal] = symbol.name.decode("ascii", errors="replace")
    expected = {
        7: "SysStringLen",
        8: "VariantInit",
        9: "VariantClear",
        28: "DispGetParam",
    }
    observed = {str(k): exports.get(k) for k in expected}
    for ordinal, name in expected.items():
        assert exports.get(ordinal) == name, (ordinal, exports.get(ordinal), name)

    imports = report["progid_dispatch_source_audit"]["iat_imports"]
    assert imports["66001A10"] == ["oleaut32.dll", 28]
    assert imports["660019DC"] == ["oleaut32.dll", 8]
    assert imports["660019E0"] == ["oleaut32.dll", 9]
    assert imports["660019D4"] == ["oleaut32.dll", 7]

    report["progid_dispatch_source_audit"]["oleaut32_ordinal_crosswalk"] = {
        "oleaut32_sha256": hashlib.sha256(ole_path.read_bytes()).hexdigest(),
        "exports": observed,
        "confirmed_api_roles": {
            "66001A10": "oleaut32!DispGetParam",
            "660019DC": "oleaut32!VariantInit",
            "660019E0": "oleaut32!VariantClear",
            "660019D4": "oleaut32!SysStringLen",
        },
        "scope": "The import ordinals are cross-checked against the export names of the repository's pinned OLEAUT32.DLL.",
    }
    report["progid_dispatch_source_audit"]["conclusion"] = (
        "Confirmed: oleaut32!DispGetParam retrieves DISPPARAMS argument index 0 "
        "as VT_BSTR into VARIANT [EBP-1Ch]. The BSTR union at [EBP-14h] is length-checked "
        "and forwarded unchanged through the pass-through helper and 6605AA98 to "
        "the CLSIDFromProgIDEx/CLSIDFromProgID resolver."
    )
    (out / "report_v41.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_PROGID_DISPATCH_SOURCE_V41 " + json.dumps(
        report["progid_dispatch_source_audit"]["oleaut32_ordinal_crosswalk"], sort_keys=True
    ))
    print("P0_REPORT_V41 " + str(out / "report_v41.json"))


if __name__ == "__main__":
    main()
