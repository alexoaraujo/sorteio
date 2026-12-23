#!/usr/bin/env python3
"""Revision 84: recover the stack-owning entry context and static entry references for 6605B680."""
import argparse
import json
import pathlib
import capstone as cs
import validate_v83 as v83

base = v83.base
v37 = v83.v37
X86_OP_IMM = cs.x86.X86_OP_IMM


def branch_refs(image, target):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    md.skipdata = True
    hits = []
    for section in v83.v82.v81.v80.v79.v78.v77.v76.v75.v74.v73.v72.v71.v70.v69.executable_sections(image):
        for ins in md.disasm(section["raw"], section["va"]):
            if ins.mnemonic == ".byte" or not (
                ins.mnemonic.startswith("j") or ins.mnemonic.startswith("call")
            ):
                continue
            for op in ins.operands:
                if op.type == X86_OP_IMM and op.imm == target:
                    hits.append({
                        "source": base.hx(ins.address),
                        "target": base.hx(target),
                        "mnemonic": ins.mnemonic,
                        "bytes": bytes(ins.bytes).hex(),
                        "section": section["name"],
                    })
    return hits


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--out", type=pathlib.Path, required=True)
    a = p.parse_args()
    v83.main()
    out = a.out.resolve()
    report = json.loads((out / "report_v83.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    target = 0x6605B680
    starts = [0x6605B5A0, 0x6605B5BA, 0x6605B5BE, 0x6605B620, 0x6605B631, 0x6605B648]
    candidate_cfgs = {}
    for start in starts:
        candidate_cfgs[base.hx(start)] = v37.bounded_cfg_listing(
            image, start, target + 1, stop_at=target, instruction_budget=1024
        )

    # The target's entry load is [ESP+14h]. The exit restores four nonvolatile
    # registers before RET 4. Test whether a bounded predecessor path accounts
    # for those pushes without assuming a conventional EBP prologue.
    linear_predecessor = v37.linear_listing(image, 0x6605B5A0, target)
    stack_events = []
    for row in linear_predecessor:
        if row["mnemonic"] in ("push", "pop", "enter", "leave") or "esp" in row["op_str"].lower():
            stack_events.append(row)

    report["entry_and_stack_owner_recovery_6605B680_v84"] = {
        "target": base.hx(target),
        "raw_absolute_pointer_refs": base.raw_refs(image, target),
        "raw_rva_refs": base.raw_refs(image, target - image.base),
        "direct_call_xrefs": base.raw_call_xrefs(image, [target]).get(base.hx(target), []),
        "direct_branch_immediate_xrefs": branch_refs(image, target),
        "predecessor_linear_listing": linear_predecessor,
        "predecessor_stack_events": stack_events,
        "candidate_entry_cfgs": candidate_cfgs,
        "stack_contract": {
            "entry_instruction": "6605B680 MOV EDI,[ESP+14h]",
            "exit_sequence": ["6605B74C POP EDI", "6605B74D POP ESI", "6605B74E POP EBP", "6605B74F POP EBX", "6605B750 RET 4"],
            "observation": "Four restored registers imply four corresponding saved values must be present on every path reaching this exit; [ESP+14h] is compatible with a first stack argument only after four 4-byte saves, but this is not accepted as proof until a reachable predecessor path is byte- and CFG-validated."
        },
        "scope": "Static PE-only analysis. Absence of direct pointer/call/branch references does not exclude computed dispatch, runtime patching, or an external caller. No receiver alias is inferred from offsets alone."
    }
    (out / "report_v84.json").write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print("P0_ENTRY_STACK_OWNER_RECOVERY_V84 " + json.dumps(report["entry_and_stack_owner_recovery_6605B680_v84"], sort_keys=True))
    print("P0_REPORT_V84 " + str(out / "report_v84.json"))


if __name__ == "__main__":
    main()
