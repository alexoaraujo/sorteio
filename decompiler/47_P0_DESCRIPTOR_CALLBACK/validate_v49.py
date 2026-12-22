#!/usr/bin/env python3
"""Revision 49: trace the installer of the IDispatch vtable at 0x6601ACB0."""
import argparse
import json
import pathlib

import validate_v48 as v48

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


def prologues(image, low, high):
    raw = image.read_raw(low, high - low)
    needle = bytes.fromhex("558bec")
    found = []
    pos = 0
    while True:
        pos = raw.find(needle, pos)
        if pos < 0:
            break
        found.append(base.hx(low + pos))
        pos += 1
    return found


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v48.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v48.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    table = 0x6601ACB0
    site = 0x66009AAD
    refs = base.raw_refs(image, table)
    assert base.hx(site) in refs
    raw_site = image.read_raw(site - 8, 20)
    candidates = prologues(image, 0x66009000, site)
    reaching = []
    for candidate in candidates:
        cfg = v37.bounded_cfg_listing(
            image, int(candidate, 16), site + 0x20,
            stop_at=site, instruction_budget=1024,
        )
        if cfg["reached_stop"]:
            tail = [
                row for row in cfg["instructions"]
                if site - 0x40 <= int(row["va"], 16) <= site + 0x10
            ]
            reaching.append({
                "candidate_entry": candidate,
                "instruction_count": cfg["instruction_count"],
                "edge_count": len(cfg["edges"]),
                "tail": tail,
                "cfg": cfg,
            })
    nearest = sorted(reaching, key=lambda x: int(x["candidate_entry"], 16), reverse=True)

    report["invoke_vtable_installer_audit"] = {
        "vtable_base": base.hx(table),
        "installer_reference_site": base.hx(site),
        "installer_reference_bytes_window": {
            "start": base.hx(site - 8),
            "bytes": raw_site.hex(),
        },
        "vtable_base_reference_sites": refs,
        "candidate_prologue_scan": {
            "range": ["66009000", base.hx(site)],
            "candidate_count": len(candidates),
            "reaching_count": len(reaching),
            "nearest_reaching_candidates": nearest[:8],
        },
        "vtable_entries": report["invoke_vtable_audit"]["entries"],
        "scope": (
            "This identifies the code site containing the absolute vtable-base "
            "reference and bounded candidate CFGs. It does not infer class name, "
            "object lifetime, or application-level ownership."
        ),
    }
    (out / "report_v49.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_INVOKE_VTABLE_INSTALLER_V49 " + json.dumps(
        report["invoke_vtable_installer_audit"], sort_keys=True
    ))
    print("P0_REPORT_V49 " + str(out / "report_v49.json"))


if __name__ == "__main__":
    main()
