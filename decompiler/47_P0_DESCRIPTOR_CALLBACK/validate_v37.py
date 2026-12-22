#!/usr/bin/env python3
"""Bounded audit of the runtime-selected hash callback at MSVBVM60!6610EC38.

This extends v36 without changing its conclusions. It inspects original PE bytes,
disassembles bounded ranges with Capstone, and never executes the DLL or COM.
"""
import argparse
import json
import pathlib
import struct

import capstone as cs
import validate_v36 as base


def linear_listing(image, start, end):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    raw = image.read_raw(start, end - start)
    rows = []
    for ins in md.disasm(raw, start):
        rows.append({
            "va": base.hx(ins.address),
            "bytes": bytes(ins.bytes).hex(),
            "mnemonic": ins.mnemonic,
            "op_str": ins.op_str,
        })
        if ins.mnemonic.startswith("ret"):
            break
    return rows


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    # Preserve all v36 checks and its report before adding the new bounded audit.
    base.main()
    out = args.out.resolve()
    rt = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(rt) == base.EXPECTED["MSVBVM60.DLL"]

    slot = 0x6610EC38
    slot_bytes = rt.read_raw(slot, 4)
    slot_initial = struct.unpack("<I", slot_bytes)[0]
    refs = base.raw_refs(rt, slot)
    indirect_calls = []
    for site_text in refs:
        site = int(site_text, 16)
        if site >= 2 and rt.read_raw(site - 2, 6) == bytes.fromhex("ff1538ec1066"):
            indirect_calls.append(base.hx(site - 2))

    # The branch is TEST EBX,EBX; install the B target; JNE skips the
    # alternate A-target write. Therefore EBX==0 selects A, nonzero selects B.
    selector = rt.read_raw(0x66004879, 24)
    expected_selector = bytes.fromhex(
        "85dbc70538ec10669d3d0666750ac70538ec10660e490066"
    )
    assert selector == expected_selector, selector.hex()

    # The TEST EBX selector is guarded by earlier state/locale branches.
    # Record their exact encodings and destinations so the report does not
    # imply that every direct entry necessarily reaches the selector.
    selector_entry_guards = [
        {"va": "6600483B", "bytes": "391d3cec1066", "meaning": "CMP [0x6610EC3C],EBX"},
        {"va": "66004844", "bytes": "7551", "meaning": "JNE 66004897; bypasses TEST EBX"},
        {"va": "6600485B", "bytes": "0f842a930100", "meaning": "JE 6601DB8B; bypasses TEST EBX"},
        {"va": "66004864", "bytes": "0f8407930100", "meaning": "JE 6601DB71; bypasses TEST EBX"},
        {"va": "6600486B", "bytes": "0f84ec920100", "meaning": "JE 6601DB5D; bypasses TEST EBX"},
        {"va": "66004873", "bytes": "0f852c930100", "meaning": "JNE 6601DBA5; bypasses TEST EBX"},
    ]
    for guard in selector_entry_guards:
        assert rt.read_raw(int(guard["va"], 16), len(bytes.fromhex(guard["bytes"]))) == bytes.fromhex(guard["bytes"])
    assert rt.read_raw(0x66004838, 3) == bytes.fromhex("5333db")
    assert rt.read_raw(0x66004848, 6) == bytes.fromhex("ff15e8110066")
    assert rt.read_raw(0x66004879, 2) == bytes.fromhex("85db")
    hash_selector_initializer = linear_listing(rt, 0x66004838, 0x6600490E)
    selector_initializer_callers = base.raw_call_xrefs(rt, [0x66004838]).get(base.hx(0x66004838), [])
    # Bounded instruction windows for the three documented original arg5
    # producers. These are review aids, not CFG or alias proofs.
    arg5_origin_windows = [
        {
            "function_entry": "660328DC",
            "callsite": "66032935",
            "label": "record_wrapper_660328DC",
            "listing": linear_listing(rt, 0x660328DC, 0x66032970),
            "entry_linear_reaches_callsite": any(row["va"] == "66032935" for row in linear_listing(rt, 0x660328DC, 0x66032970)),
            "callsite_tail": linear_listing(rt, 0x66032935, 0x66032955),
        },
        {
            "function_entry": "6605AA98",
            "callsite": "6605AC87",
            "label": "alternate_direct_caller_6605AA98",
            "listing": linear_listing(rt, 0x6605AA98, 0x6605ACB8),
            "entry_linear_reaches_callsite": any(row["va"] == "6605AC87" for row in linear_listing(rt, 0x6605AA98, 0x6605ACB8)),
            "callsite_tail": linear_listing(rt, 0x6605AC87, 0x6605ACA7),
        },
        {
            "function_entry": "6606752A",
            "callsite": "66067598",
            "label": "child_collection_getter_6606752A",
            "listing": linear_listing(rt, 0x6606752A, 0x660675C0),
            "entry_linear_reaches_callsite": any(row["va"] == "66067598" for row in linear_listing(rt, 0x6606752A, 0x660675C0)),
            "callsite_tail": linear_listing(rt, 0x66067598, 0x660675B8),
        },
    ]
    selector_initializer_refs = base.raw_refs(rt, 0x66004838)
    selector_initializer_caller_reports = [
        base.callsite_report(rt, int(site, 16), 0x66004838, 0)
        for site in selector_initializer_callers
    ]
    hash_a = linear_listing(rt, 0x6600490E, 0x66004934)
    hash_b = linear_listing(rt, 0x66063D9D, 0x66063DE0)
    hash_b_special_path = linear_listing(rt, 0x66063DD4, 0x66063DE5)
    selector_field = 0x661108B4
    selector_field_refs = base.raw_refs(rt, selector_field)
    selector_field_contexts = []
    for site_text in selector_field_refs:
        site = int(site_text, 16)
        selector_field_contexts.append({
            "operand_site": site_text,
            "instruction_va": base.hx(site - 2),
            "instruction_bytes": rt.read_raw(site - 2, 6).hex(),
        })
    assert rt.read_raw(0x6600490E, 9) == bytes.fromhex("8b4c240433c00fbe11")
    assert rt.read_raw(0x66063D9D, 9) == bytes.fromhex("8b54240433c00fbe0a")
    assert slot_initial == 0
    assert len(refs) == 19
    assert len(indirect_calls) == 17
    assert hash_a and hash_b and hash_b_special_path
    assert len(selector_field_refs) == 2
    assert hash_b_special_path[-1]["mnemonic"] == "jmp"
    assert hash_b_special_path[-1]["op_str"] == "0x66063dbc"

    report = {
        "status": "PASS_BOUNDED_RUNTIME_HASH_SELECTOR_AUDIT",
        "source": {
            "file": "decompiler/sorteio_original/MSVBVM60.DLL",
            "sha1": base.EXPECTED["MSVBVM60.DLL"],
            "execution_performed": False,
        },
        "slot": {
            "va": base.hx(slot),
            "raw_bytes": slot_bytes.hex(),
            "initial_pointer": base.hx(slot_initial),
            "interpretation": "zero in the on-disk PE; runtime initialization is required before indirect calls",
            "absolute_reference_count": len(refs),
            "absolute_reference_sites": refs,
            "indirect_call_count": len(indirect_calls),
            "indirect_call_sites": indirect_calls,
        },
        "selector": {
            "range": ["66004879", "66004891"],
            "bytes": selector.hex(),
            "condition": "TEST EBX,EBX followed by JNE +0Ah",
            "ebx_zero_target": "6600490E",
            "ebx_nonzero_target": "66063D9D",
            "confidence": "instruction-level control-flow interpretation; EBX semantic source remains unresolved",
        },
        "arg5_origin_windows": {
            "scope": "bounded linear disassembly from documented function-entry candidates; not a recovered CFG and not an interprocedural alias proof",
            "windows": arg5_origin_windows,
        },
        "hash_selector_initializer": {
            "entry_candidate": "66004838",
            "listing": hash_selector_initializer,
            "direct_rel32_callers": selector_initializer_callers,
            "direct_caller_reports": selector_initializer_caller_reports,
            "absolute_reference_sites": selector_initializer_refs,
            "entry_register_setup": "PUSH EBX; XOR EBX,EBX at 66004838..6600483A",
            "ebx_test": "TEST EBX,EBX at 66004879",
            "intervening_call": "IAT call at 66004848; prior v36 IAT audit maps 660011E8 to KERNEL32!GetUserDefaultLCID, whose Win32 x86 ABI preserves EBX",
            "entry_guards": selector_entry_guards,
            "interpretation": "the function has a direct rel32 caller at 66003D32 and explicitly zeros EBX; however, earlier state/locale conditional branches can bypass 66004879. Only paths that reach TEST EBX,EBX select A (EBX is zero there); this is not an unconditional conclusion for every invocation. Other indirect entries are not excluded",
        },
        "hash_candidate_a": {
            "entry": "6600490E",
            "listing_until_return": hash_a,
            "observed_structure": "byte-oriented loop reads lookup data at 66019738, rotates accumulator left by 2, and adds the transformed byte",
        },
        "hash_candidate_b": {
            "entry": "66063D9D",
            "listing_until_return": hash_b,
            "special_branch_path": hash_b_special_path,
            "special_selector_field": {
                "displacement": base.hx(selector_field),
                "reference_count": len(selector_field_refs),
                "reference_contexts": selector_field_contexts,
                "alias_status": "unresolved: one access uses ECX+disp32 and the other ESI+disp32; no object/base identity is inferred",
            },
            "observed_structure": "separate byte-oriented path also reads lookup data at 66019738 and rotates/adds; a matching branch transforms the byte through a second table selected by ESI<<8 at 661106B0 before returning to the main hash loop",
        },
        "limits": [
            "The PE does not identify which selector value occurs in a particular runtime session.",
            "The semantic origin of EBX and the meaning of the two hash variants are not established.",
            "No final claim is made about case folding, locale equivalence, token identity, or collision policy from this selector alone.",
            "The analysis does not execute MSVBVM60.DLL, COM, Sorteio.exe, ADO, SQL, or any authorization flow.",
        ],
    }
    (out / "report_v37.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_RUNTIME_HASH_SELECTOR_V37 " + json.dumps(report, sort_keys=True))
    print("P0_REPORT_V37 " + str(out / "report_v37.json"))


if __name__ == "__main__":
    main()
