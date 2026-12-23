#!/usr/bin/env python3
"""Revision 90: decode immediate stack pushes at all direct calls to 66059C7D."""
import argparse
import json
import pathlib
import capstone as cs
import validate_v36 as base

TARGET = 0x66059C7D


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
        for back in range(1, 17):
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
            previous = rows[-2] if len(rows) > 1 else None
            if previous and previous["mnemonic"] == "push":
                alternatives.append({
                    "decode_start": base.hx(start),
                    "push_before_call": previous,
                    "call": call,
                    "window": rows[-8:],
                })
        decoded_sites.append({
            "callsite": base.hx(site),
            "raw_bytes_before_call": image.read_raw(site - 16, 21).hex(),
            "push_call_decodings": alternatives,
        })
    report = {
        "target": base.hx(TARGET),
        "direct_call_xrefs": sites,
        "callsite_decodings": decoded_sites,
        "conclusion": (
            "A PUSH immediately before a verified direct CALL is a concrete stack "
            "argument candidate. Alternative decodings are retained where x86 "
            "instruction boundaries cannot be established from a containing CFG."
        ),
        "scope": "Static PE bytes and Capstone decoding only; no binary execution.",
    }
    (out / "report_v90.json").write_text(json.dumps(report, indent=2, sort_keys=True)+"\n",encoding="utf-8")
    print("P0_DIRECT_CALL_ARGUMENTS_66059C7D_V90 "+json.dumps(report,sort_keys=True))
    print("P0_REPORT_V90 "+str(out/"report_v90.json"))


if __name__ == "__main__":
    main()
