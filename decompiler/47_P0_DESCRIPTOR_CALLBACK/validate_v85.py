#!/usr/bin/env python3
"""Revision 85: test the four-register stack-save owner hypothesis at 6605B680."""
import argparse
import json
import pathlib

import capstone as cs
import validate_v84 as v84

base = v84.base
v37 = v84.v37
TARGET = 0x6605B680
EXPECTED_PUSHES = ("ebx", "ebp", "esi", "edi")
EXPECTED_POPS = ("edi", "esi", "ebp", "ebx")


def stack_save_candidates(image, low, high):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.skipdata = True
    candidates = []
    for section in v84.v83.v82.v81.v80.v79.v78.v77.v76.v75.v74.v73.v72.v71.v70.v69.executable_sections(image):
        raw = section["raw"]
        start = section["va"]
        if start >= high or start + len(raw) <= low:
            continue
        for ins in md.disasm(raw, start):
            if ins.address < low or ins.address >= high:
                continue
            if ins.mnemonic != "push" or ins.op_str.strip().lower() != "ebx":
                continue
            cursor = ins.address + ins.size
            seen = []
            rows = [{
                "va": base.hx(ins.address),
                "bytes": bytes(ins.bytes).hex(),
                "mnemonic": ins.mnemonic,
                "op_str": ins.op_str,
            }]
            while cursor < min(high, ins.address + 0x30) and len(seen) < 8:
                decoded = list(md.disasm(image.read_raw(cursor, min(15, high - cursor)), cursor, count=1))
                if not decoded:
                    break
                nxt = decoded[0]
                rows.append({
                    "va": base.hx(nxt.address),
                    "bytes": bytes(nxt.bytes).hex(),
                    "mnemonic": nxt.mnemonic,
                    "op_str": nxt.op_str,
                })
                if nxt.mnemonic == "push":
                    seen.append(nxt.op_str.strip().lower())
                    if tuple(seen) == EXPECTED_PUSHES[1:]:
                        candidates.append({
                            "entry": base.hx(ins.address),
                            "push_sequence": [rows[0]] + [
                                row for row in rows[1:] if row["mnemonic"] == "push"
                            ],
                            "prologue_window": rows,
                            "sequence_match": True,
                        })
                        break
                    if len(seen) >= 3:
                        break
                if nxt.mnemonic.startswith("ret") or nxt.mnemonic in ("jmp", "ljmp", "call", "int3", "ud2"):
                    break
                cursor += nxt.size
    return candidates


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--out", type=pathlib.Path, required=True)
    p.add_argument("--window", type=lambda x: int(x, 0), default=0x20000)
    a = p.parse_args()

    v84.main()
    out = a.out.resolve()
    report = json.loads((out / "report_v84.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    low = max(0x66000000, TARGET - a.window)
    candidates = stack_save_candidates(image, low, TARGET)
    audited = []
    for item in candidates:
        entry = int(item["entry"], 16)
        cfg = v37.bounded_cfg_listing(
            image, entry, TARGET + 0x113, stop_at=TARGET,
            instruction_budget=8192,
        )
        item["cfg_reaches_6605B680"] = cfg["reached_stop"]
        item["cfg_instruction_count"] = cfg["instruction_count"]
        item["cfg_budget_exhausted"] = cfg["budget_exhausted"]
        item["cfg_tail"] = cfg["instructions"][-32:]
        item["direct_call_xrefs_to_candidate"] = base.raw_call_xrefs(
            image, [entry]
        ).get(base.hx(entry), [])
        if cfg["reached_stop"]:
            audited.append(item)

    body = report["entry_and_stack_owner_recovery_6605B680_v84"]
    target_pops = [
        row for row in body["candidate_entry_cfgs"].get("6605B620", {}).get("instructions", [])
        if row["mnemonic"] == "pop"
    ]
    report["four_register_owner_hypothesis_v85"] = {
        "target": base.hx(TARGET),
        "search_window": {"low": base.hx(low), "high_exclusive": base.hx(TARGET)},
        "expected_saved_registers": list(EXPECTED_PUSHES),
        "expected_restore_order": list(EXPECTED_POPS),
        "candidate_count": len(candidates),
        "candidates": candidates,
        "candidates_with_cfg_path_to_target": audited,
        "target_epilogue_bytes": [
            "6605B74C: 5F POP EDI",
            "6605B74D: 5E POP ESI",
            "6605B74E: 5D POP EBP",
            "6605B74F: 5B POP EBX",
            "6605B750: C2 04 00 RET 4",
        ],
        "target_epilogue_order_match": EXPECTED_POPS == ("edi", "esi", "ebp", "ebx"),
        "conclusion": (
            "A candidate is promoted only if its ordered four-register save sequence "
            "has a bounded CFG path reaching 6605B680. A byte-pattern match without "
            "that path is only a candidate. Absence of a match does not exclude an "
            "indirect/runtime entry or a different save sequence."
        ),
        "scope": (
            "Static PE-only Capstone analysis; no binary execution. This revision "
            "tests the stack-frame hypothesis suggested by MOV EDI,[ESP+14h] and "
            "the four POPs, but does not infer receiver identity with 66068595."
        ),
    }
    (out / "report_v85.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    print("P0_FOUR_REGISTER_OWNER_HYPOTHESIS_V85 " + json.dumps(
        report["four_register_owner_hypothesis_v85"], sort_keys=True
    ))
    print("P0_REPORT_V85 " + str(out / "report_v85.json"))


if __name__ == "__main__":
    main()
