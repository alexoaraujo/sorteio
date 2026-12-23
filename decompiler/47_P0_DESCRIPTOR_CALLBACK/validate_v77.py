#!/usr/bin/env python3
"""Revision 77: prove branch reachability and the +A0 internal-pointer alias."""
import argparse
import json
import pathlib

import validate_v76 as v76

v75 = v76.v75
v74 = v76.v74
v73 = v76.v73
v72 = v73.v72
v71 = v72.v71
v70 = v71.v70
v69 = v70.v69
v68 = v69.v68
v37 = v69.v37
base = v69.base
X86_OP_IMM = v69.cs.x86.X86_OP_IMM


def branch_refs(image, targets):
    md = v69.cs.Cs(v69.cs.CS_ARCH_X86, v69.cs.CS_MODE_32)
    md.detail = True
    md.skipdata = True
    lookup = set(targets)
    refs = {base.hx(t): [] for t in targets}
    for section in v69.executable_sections(image):
        for ins in md.disasm(section["raw"], section["va"]):
            if ins.mnemonic == ".byte":
                continue
            if not (ins.mnemonic.startswith("j") or ins.mnemonic.startswith("call")):
                continue
            for operand in ins.operands:
                if operand.type == X86_OP_IMM and operand.imm in lookup:
                    refs[base.hx(operand.imm)].append({
                        "source": base.hx(ins.address),
                        "bytes": bytes(ins.bytes).hex(),
                        "mnemonic": ins.mnemonic,
                        "op_str": ins.op_str,
                        "section": section["name"],
                    })
    return refs


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v76.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v76.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    targets = [
        0x66032FED, 0x66032FF6, 0x66033009, 0x660331D7,
        0x6605B700, 0x6605B753, 0x6605B75D, 0x6605B78C,
    ]
    refs = branch_refs(image, targets)
    cfgs = {
        "initializer_entry_candidate_6605B700": v37.bounded_cfg_listing(
            image, 0x6605B700, 0x6605B793, stop_at=0x6605B78C, instruction_budget=512
        ),
        "initializer_block_6605B753": v37.bounded_cfg_listing(
            image, 0x6605B753, 0x6605B793, stop_at=0x6605B78C, instruction_budget=256
        ),
        "initializer_block_6605B75D": v37.bounded_cfg_listing(
            image, 0x6605B75D, 0x6605B793, stop_at=0x6605B78C, instruction_budget=256
        ),
        "descriptor_init_block_66032FED": v37.bounded_cfg_listing(
            image, 0x66032FED, 0x66033270, stop_at=0x660331D7, instruction_budget=512
        ),
    }
    report["a0_internal_pointer_alias_and_branch_refs_v77"] = {
        "branch_references": refs,
        "cfgs": cfgs,
        "direct_calls_and_absolute_refs": {
            base.hx(t): {
                "call_xrefs": base.raw_call_xrefs(image, [t]).get(base.hx(t), []),
                "pointer_refs": base.raw_refs(image, t),
            } for t in targets
        },
        "scope": (
            "The alias [ESI+A0h]=ESI+A4h is established only on the branch "
            "that reaches 6605B78C. It is not yet tied to the descriptor "
            "argument-4 object; branch references and block CFGs are recorded "
            "to identify the containing routine."
        ),
    }
    (out / "report_v77.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print("P0_A0_INTERNAL_POINTER_ALIAS_V77 " + json.dumps(
        report["a0_internal_pointer_alias_and_branch_refs_v77"], sort_keys=True
    ))
    print("P0_REPORT_V77 " + str(out / "report_v77.json"))


if __name__ == "__main__":
    main()
