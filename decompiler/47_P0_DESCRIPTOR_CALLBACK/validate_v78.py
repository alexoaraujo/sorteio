#!/usr/bin/env python3
"""Revision 78: scan cross-module references and trace incoming ESI/EDI to the A0 writer."""
import argparse
import json
import pathlib

import capstone as cs
import validate_v77 as v77

v76 = v77.v76
v75 = v76.v75
v74 = v75.v74
v73 = v74.v73
v72 = v73.v72
v71 = v72.v71
v70 = v71.v70
v69 = v70.v69
v68 = v69.v68
v37 = v69.v37
base = v69.base
X86_OP_IMM = cs.x86.X86_OP_IMM


def all_module_refs(root, targets):
    result = {}
    for path in sorted(root.iterdir()):
        if path.suffix.lower() not in {".dll", ".exe", ".ocx"}:
            continue
        try:
            image = base.PEImage(path)
        except Exception as exc:
            result[path.name] = {"error": str(exc)}
            continue
        refs = {}
        for target in targets:
            refs[base.hx(target)] = {
                "absolute_refs": base.raw_refs(image, target),
                "relative_rva_refs": base.raw_refs(image, target - 0x66000000),
            }
        result[path.name] = {
            "image_base": base.hx(image.base),
            "size": len(image.data),
            "refs": refs,
        }
    return result


def cross_module_branch_refs(root, targets):
    result = {}
    for path in sorted(root.iterdir()):
        if path.suffix.lower() not in {".dll", ".exe", ".ocx"} or path.stat().st_size > 2_000_000:
            continue
        try:
            image = base.PEImage(path)
            sections = v69.executable_sections(image)
        except Exception:
            continue
        md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
        md.detail = True
        md.skipdata = True
        hits = []
        wanted = set(targets)
        for section in sections:
            for ins in md.disasm(section["raw"], section["va"]):
                if ins.mnemonic == ".byte" or not (
                    ins.mnemonic.startswith("j") or ins.mnemonic.startswith("call")
                ):
                    continue
                for operand in ins.operands:
                    if operand.type == X86_OP_IMM and operand.imm in wanted:
                        hits.append({
                            "source": base.hx(ins.address),
                            "target": base.hx(operand.imm),
                            "mnemonic": ins.mnemonic,
                            "bytes": bytes(ins.bytes).hex(),
                            "section": section["name"],
                        })
        result[path.name] = hits
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v77.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v77.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    targets = [
        0x6605B700, 0x6605B753, 0x6605B75D, 0x6605B78C,
        0x660331D7, 0x66032FED, 0x66032FF6, 0x660329D1,
    ]
    report["cross_module_a0_writer_provenance_v78"] = {
        "module_pointer_references": all_module_refs(
            base.ROOT / "decompiler/sorteio_original", targets
        ),
        "module_branch_references": cross_module_branch_refs(
            base.ROOT / "decompiler/sorteio_original", targets
        ),
        "entry_window_6605B700": v37.linear_listing(image, 0x6605B680, 0x6605B753),
        "cfg_6605B700_to_store": v37.bounded_cfg_listing(
            image, 0x6605B700, 0x6605B793, stop_at=0x6605B78C, instruction_budget=512
        ),
        "cfg_6605B753_to_store": v37.bounded_cfg_listing(
            image, 0x6605B753, 0x6605B793, stop_at=0x6605B78C, instruction_budget=256
        ),
        "scope": (
            "The module sweep is a raw-reference search across the archived PE "
            "set. Absence of a static pointer reference does not exclude a runtime "
            "computed or externally supplied function pointer."
        ),
    }
    (out / "report_v78.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_CROSS_MODULE_A0_WRITER_PROVENANCE_V78 " + json.dumps(
        report["cross_module_a0_writer_provenance_v78"], sort_keys=True
    ))
    print("P0_REPORT_V78 " + str(out / "report_v78.json"))


if __name__ == "__main__":
    main()
