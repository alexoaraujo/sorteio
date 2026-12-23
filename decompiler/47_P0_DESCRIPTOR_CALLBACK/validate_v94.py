#!/usr/bin/env python3
"""Revision 94: decode ECX setup at direct calls to 660653AB."""
import argparse
import json
import pathlib
import capstone as cs
import validate_v36 as base

TARGET = 0x660653AB


def writes_ecx(row):
    mnemonic = row["mnemonic"].lower()
    operands = row["op_str"].strip().lower()
    destination = operands.split(",", 1)[0].strip() if "," in operands else operands
    return destination == "ecx" and mnemonic not in ("cmp", "test", "push")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()
    out = args.out.resolve()
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]
    sites = base.raw_call_xrefs(image, [TARGET]).get(base.hx(TARGET), [])
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    decoded_sites = []
    for site_text in sites:
        site = int(site_text, 16)
        alternatives = []
        for back in range(1, 33):
            start = site - back
            raw = image.read_raw(start, back + 5)
            rows = [{
                "va": base.hx(ins.address),
                "bytes": bytes(ins.bytes).hex(),
                "mnemonic": ins.mnemonic,
                "op_str": ins.op_str,
            } for ins in md.disasm(raw, start)]
            if not rows or int(rows[-1]["va"], 16) != site:
                continue
            call = rows[-1]
            if call["mnemonic"] != "call" or int(call["op_str"], 16) != TARGET:
                continue
            defs = [row for row in rows[:-1] if writes_ecx(row)]
            alternatives.append({
                "decode_start": base.hx(start),
                "last_ecx_definition": defs[-1] if defs else None,
                "ecx_definitions": defs,
                "window": rows[-10:],
            })
        decoded_sites.append({
            "callsite": base.hx(site),
            "raw_bytes_before_call": image.read_raw(site - 32, 37).hex(),
            "ecx_setup_alternatives": alternatives,
        })
    report = {
        "target_method": base.hx(TARGET),
        "direct_call_xrefs": sites,
        "callsite_decodings": decoded_sites,
        "conclusion": (
            "The last decoded write to ECX is a candidate this-pointer setup. "
            "Alternative decodings are preserved because these caller function "
            "boundaries have not yet been independently recovered."
        ),
        "scope": "Static PE bytes and Capstone decoding only; no binary execution.",
    }
    (out / "report_v94.json").write_text(json.dumps(report,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print("P0_ECX_SETUP_660653AB_V94 "+json.dumps(report,sort_keys=True))
    print("P0_REPORT_V94 "+str(out/"report_v94.json"))


if __name__ == "__main__":
    main()
