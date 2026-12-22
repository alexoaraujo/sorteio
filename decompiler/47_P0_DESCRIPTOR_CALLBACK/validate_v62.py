#!/usr/bin/env python3
"""Revision 62: validate +74h hits with CFG traversal that stops at RET."""
import argparse
import json
import pathlib
import capstone as cs
import struct

import validate_v61 as v61

v60 = v61.v60
v59 = v60.v59
v58 = v59.v58
v57 = v58.v57
v56 = v57.v56
v55 = v56.v55
v54 = v55.v54
v53 = v54.v53
v52 = v53.v52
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


def cfg_stop_ret(image, start, end, budget=512):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    pending = [start]
    seen = set()
    rows = []
    edges = []
    while pending and len(seen) < budget:
        address = pending.pop()
        while start <= address < end and address not in seen and len(seen) < budget:
            decoded = list(md.disasm(image.read_raw(address, min(15, end-address)), address, count=1))
            if not decoded:
                break
            ins = decoded[0]
            seen.add(address)
            rows.append({
                "va": base.hx(ins.address),
                "bytes": bytes(ins.bytes).hex(),
                "mnemonic": ins.mnemonic,
                "op_str": ins.op_str,
            })
            nxt = ins.address + ins.size
            successors = []
            if ins.mnemonic.startswith("ret") or ins.mnemonic in ("int3", "ud2"):
                successors = []
            elif ins.group(cs.CS_GRP_JUMP):
                target = next((op.imm for op in ins.operands if op.type == cs.x86.X86_OP_IMM), None)
                if target is not None and start <= target < end:
                    successors.append(target)
                if ins.mnemonic not in ("jmp", "ljmp") and start <= nxt < end:
                    successors.append(nxt)
            elif start <= nxt < end:
                successors.append(nxt)
            for succ in successors:
                edges.append({"from": base.hx(ins.address), "to": base.hx(succ)})
            if ins.mnemonic.startswith("ret") or ins.mnemonic in ("int3", "ud2"):
                break
            if ins.group(cs.CS_GRP_JUMP):
                for succ in reversed(successors):
                    if succ not in seen:
                        pending.append(succ)
                break
            address = nxt
    rows.sort(key=lambda r: int(r["va"], 16))
    unique = sorted({(e["from"],e["to"]) for e in edges})
    return {
        "instructions": rows,
        "edges": [{"from":a,"to":b} for a,b in unique],
        "instruction_count": len(rows),
        "budget_exhausted": len(seen) >= budget and bool(pending),
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v61.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v61.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    table = 0x6602818C
    targets = []
    for slot in range(0, 0x60, 4):
        target = struct.unpack("<I", image.read_raw(table+slot,4))[0]
        if 0x66000000 <= target < 0x66100000 and target not in targets:
            targets.append(target)
    methods = []
    for target in targets:
        cfg = cfg_stop_ret(image, target, min(target+0x180,0x660FFFFF), budget=512)
        hits = [
            row for row in cfg["instructions"]
            if any(token in row["op_str"] for token in ("0x58","0x74","0x80","0x30","0x34"))
        ]
        methods.append({
            "target": base.hx(target),
            "cfg": cfg,
            "offset_hits": hits,
        })

    helper = 0x66097ACE
    helper_cfg = cfg_stop_ret(image, helper, 0x66097C80, budget=1024)
    suspect = 0x66068884
    report["ret_bounded_interface_offset_audit"] = {
        "table_base": base.hx(table),
        "methods": methods,
        "suspect_66068884": {
            "bytes": image.read_raw(suspect, 16).hex(),
            "direct_call_xrefs": base.raw_call_xrefs(image, [suspect]).get(base.hx(suspect), []),
            "absolute_pointer_refs": base.raw_refs(image, suspect),
            "helper_66097ACE": {
                "linear_listing": v37.linear_listing(image, helper, 0x66097C80),
                "cfg": helper_cfg,
                "direct_call_xrefs": base.raw_call_xrefs(image, [helper]).get(base.hx(helper), []),
            },
        },
        "scope": (
            "This re-runs method CFGs with explicit mnemonic RET termination. "
            "Offsets observed only after a RET in the previous bounded listing "
            "are excluded from the method's reachable body."
        ),
    }
    (out / "report_v62.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_RET_BOUNDED_INTERFACE_OFFSETS_V62 " + json.dumps(
        report["ret_bounded_interface_offset_audit"], sort_keys=True
    ))
    print("P0_REPORT_V62 " + str(out / "report_v62.json"))


if __name__ == "__main__":
    main()
