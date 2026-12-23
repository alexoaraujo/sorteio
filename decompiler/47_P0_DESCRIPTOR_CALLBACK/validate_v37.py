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



def bounded_cfg_listing(image, start, end, stop_at=None, instruction_budget=512):
    """Recover bounded intraprocedural instruction reachability; calls are not followed."""
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    pending = [start]
    seen = set()
    rows = []
    edges = []
    while pending and len(seen) < instruction_budget:
        address = pending.pop()
        while start <= address < end and address not in seen and len(seen) < instruction_budget:
            decoded = list(md.disasm(image.read_raw(address, min(15, end - address)), address, count=1))
            if not decoded:
                break
            ins = decoded[0]
            seen.add(address)
            row = {
                "va": base.hx(ins.address),
                "bytes": bytes(ins.bytes).hex(),
                "mnemonic": ins.mnemonic,
                "op_str": ins.op_str,
            }
            rows.append(row)
            next_address = ins.address + ins.size
            successors = []
            if ins.group(cs.CS_GRP_RET):
                successors = []
            elif ins.group(cs.CS_GRP_JUMP):
                target = next((op.imm for op in ins.operands if op.type == cs.x86.X86_OP_IMM), None)
                if target is not None and start <= target < end:
                    successors.append(target)
                if ins.mnemonic not in ("jmp", "ljmp") and start <= next_address < end:
                    successors.append(next_address)
            elif ins.mnemonic.startswith("call"):
                if start <= next_address < end:
                    successors.append(next_address)
            elif start <= next_address < end:
                successors.append(next_address)
            for successor in successors:
                edges.append({"from": base.hx(ins.address), "to": base.hx(successor)})
            if stop_at is not None and ins.address == stop_at:
                break
            if ins.group(cs.CS_GRP_RET) or ins.mnemonic.startswith("ret") or ins.mnemonic in ("int3", "ud2"):
                break
            if ins.group(cs.CS_GRP_JUMP):
                for successor in reversed(successors):
                    if successor not in seen:
                        pending.append(successor)
                break
            address = next_address
    rows.sort(key=lambda item: int(item["va"], 16))
    unique_edges = {(e["from"], e["to"]) for e in edges}
    return {
        "instructions": rows,
        "edges": [{"from": a, "to": b} for a, b in sorted(unique_edges)],
        "reached_stop": stop_at is not None and stop_at in seen,
        "instruction_count": len(rows),
        "budget": instruction_budget,
        "budget_exhausted": len(seen) >= instruction_budget and bool(pending),
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    # Preserve all v36 checks and its report before adding the new bounded audit.
    base.main()
    out = args.out.resolve()
    base_report = json.loads((out / "report_v36.json").read_text(encoding="utf-8"))
    arg5_callsite_addresses = {"66032935", "6605AC87", "66067598"}
    arg5_source_evidence = [
        item for item in base_report.get("callsite_argument_slices", [])
        if item.get("site") in arg5_callsite_addresses
    ]
    assert {item["site"] for item in arg5_source_evidence} == arg5_callsite_addresses
    assert all(item.get("arg5_source") for item in arg5_source_evidence)
    rt = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(rt) == base.EXPECTED["MSVBVM60.DLL"]
    # Resolve the previously opaque indirect call through the PE import table.
    misc_status_import = base.import_at(rt, 0x66001998)
    assert misc_status_import == ("ole32.dll", "OleRegGetMiscStatus")
    sys_alloc_string_import = base.import_at(rt, 0x660019F0)
    assert sys_alloc_string_import == ("oleaut32.dll", 2)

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
    # Recover actual branch reachability for each known arg5 producer window.
    # This is intraprocedural and bounded; call targets are deliberately not followed.
    for window in arg5_origin_windows:
        cfg = bounded_cfg_listing(
            rt,
            int(window["function_entry"], 16),
            int(window["callsite"], 16) + 0x20,
            stop_at=int(window["callsite"], 16),
        )
        window["cfg_listing"] = cfg
        window["cfg_reaches_callsite"] = cfg["reached_stop"]

    # The third producer's immediate base [ESI+20h] remains unresolved.
    # Preserve every ESI use/definition in the bounded CFG so reviewers can
    # distinguish local register writes from memory-base reads. This is an
    # instruction inventory, not a reaching-definitions or alias proof.
    third_arg5_window = next(
        item for item in arg5_origin_windows if item["callsite"] == "66067598"
    )
    third_arg5_cfg_rows = third_arg5_window["cfg_listing"]["instructions"]
    esi_register_flow = []
    for row in third_arg5_cfg_rows:
        operands = row["op_str"]
        upper = operands.upper()
        if "ESI" not in upper:
            continue
        first_operand = upper.split(",", 1)[0].strip()
        mnemonic = row["mnemonic"].lower()
        defines_esi = (
            (mnemonic not in ("push", "cmp", "test") and first_operand == "ESI")
            or (mnemonic == "pop" and upper.strip() == "ESI")
        )
        esi_register_flow.append({
            "va": row["va"],
            "bytes": row["bytes"],
            "mnemonic": row["mnemonic"],
            "op_str": operands,
            "defines_esi": defines_esi,
            "uses_esi": True,
        })
    assert any(
        row["va"] == "66067584" and row["bytes"] == "8b4e20"
        for row in third_arg5_cfg_rows
    )
    assert any(
        row["va"] == "6606758A" and row["bytes"] == "ff7124"
        for row in third_arg5_cfg_rows
    )
    third_arg5_direct_call_xrefs = base.raw_call_xrefs(
        rt, [0x6606752A]
    ).get("6606752A", [])
    third_arg5_raw_reference_sites = base.raw_refs(rt, 0x6606752A)
    third_arg5_reference_contexts = []
    for site_text in third_arg5_raw_reference_sites:
        site = int(site_text, 16)
        third_arg5_reference_contexts.append({
            "operand_site": site_text,
            "window": linear_listing(rt, max(0x66000000, site - 0x10), site + 0x10),
        })
    assert esi_register_flow[0]["va"] == "6606752A"
    assert esi_register_flow[0]["defines_esi"] is False
    assert esi_register_flow[1]["va"] == "6606752B"
    assert esi_register_flow[1]["defines_esi"] is True
    third_arg5_esi_audit = {
        "function_entry": "6606752A",
        "callsite": "66067598",
        "cfg_reaches_callsite": third_arg5_window["cfg_reaches_callsite"],
        "base_register": "ESI",
        "base_object_load": "66067584 MOV ECX,[ESI+20h]",
        "arg5_field_load": "6606758A PUSH [ECX+24h]",
        "esi_register_flow": esi_register_flow,
        "direct_call_xrefs": third_arg5_direct_call_xrefs,
        "raw_reference_sites": third_arg5_raw_reference_sites,
        "reference_contexts": third_arg5_reference_contexts,
        "incoming_register_contract": "ESI is loaded from [ESP+8] at function entry 6606752B; it is the second stack argument under the observed x86 entry convention, not an internally constructed object in this function",
        "scope": "bounded intraprocedural instruction inventory; does not resolve the incoming ESI object, its constructor, the provenance of field +20h, or alias with child+74h",
    }
    assert third_arg5_esi_audit["cfg_reaches_callsite"]

    # Explicit, byte-backed producer slices for arg5. These records describe
    # immediate dataflow only; they do not claim object identity or aliasing.
    arg5_provenance_chains = [
        {
            "callsite": "66032935",
            "arg5_push": "6603292A",
            "source": "[EBP-8]",
            "definition": "660328E8 LEA EAX,[EBP-8]; 660328F1 PUSH EAX; 660328F6 MOV EAX,[ESI+58h]; 660328FC PUSH [EAX+7Ch]; 660328FF CALL 660327D8",
            "interpretation": "helper 660327D8 reads a serialized record; on the non-0xFF selector path it writes 0x66031F20 + 2*selector_byte through the fifth-argument output pointer [EBP+18h], which is caller local [EBP-8]; that table-entry pointer is pushed as arg5",
            "confidence": "serialized selector-to-static-table pointer proven on the observed branch; table entry semantics and relation to descriptor/child+74h unresolved",
        },
        {
            "callsite": "6605AC87",
            "arg5_push": "6605AC7B",
            "source": "EBX",
            "definition": "6605ABC5 MOV EBX,[EAX+0Ch] after CALL 66062D15; alternate branch obtains [EBP-0Ch] via 6605C240/6605C3AC then 6605AC15 MOV EAX,[EBP-0Ch]; 6605AC18 MOV EBX,[EAX+0Ch]",
            "interpretation": "66062D15 performs a hash-bucket lookup and returns a matching node pointer or null; EBX is then loaded from node field +0Ch. An alternate helper path can supply the object through [EBP-0Ch] before the same +0Ch load",
            "confidence": "hash lookup and field load statically traced; payload type and equivalence of alternate path unresolved",
        },
        {
            "callsite": "66067598",
            "arg5_push": "6606758A",
            "source": "[ECX+24h]",
            "definition": "66067584 MOV ECX,[ESI+20h]; 6606758A PUSH [ECX+24h]",
            "interpretation": "arg5 is field +24h of the object referenced by [ESI+20h] at this point",
            "confidence": "immediate memory provenance; relation to descriptor/child+74h unresolved",
        },
    ]
    # Trace the shared pre-reader stream helper used immediately before two reader callsites.
    # This is a bounded caller/callee inventory; it does not assert object aliasing.
    serialized_stream_helper_call_xrefs = base.raw_call_xrefs(rt, [0x660549E8]).get(
        base.hx(0x660549E8), []
    )
    serialized_stream_helper_callsite_contexts = []
    for site_text in serialized_stream_helper_call_xrefs:
        site = int(site_text, 16)
        serialized_stream_helper_callsite_contexts.append({
            "callsite": site_text,
            "call_bytes": rt.read_raw(site, 5).hex(),
            "window": linear_listing(rt, site - 0x20, site + 0x10),
        })
    serialized_stream_helper_cfg = bounded_cfg_listing(
        rt, 0x660549E8, 0x66054B20, instruction_budget=256
    )
    serialized_stream_helper_listing = linear_listing(rt, 0x660549E8, 0x66054B20)

    serialized_reader_cfg = bounded_cfg_listing(
        rt, 0x660327D8, 0x66032880, instruction_budget=256
    )
    serialized_reader_call_xrefs = base.raw_call_xrefs(rt, [0x660327D8]).get(
        base.hx(0x660327D8), []
    )
    serialized_reader_callsite_contexts = []
    for site_text in serialized_reader_call_xrefs:
        site = int(site_text, 16)
        call_bytes = rt.read_raw(site, 5)
        assert call_bytes[0] == 0xE8
        serialized_reader_callsite_contexts.append({
            "callsite": site_text,
            "call_bytes": call_bytes.hex(),
            "window": linear_listing(rt, site - 0x20, site + 0x10),
        })
    stream_advance_helper_listing = linear_listing(rt, 0x66032855, 0x66032890)
    stream_advance_helper_call_xrefs = base.raw_call_xrefs(rt, [0x66032855]).get(
        base.hx(0x66032855), []
    )
    arg5_helper_details = {
        "serialized_reader_660327D8": {
            "stream_cursor": "[ESI+14h]",
            "stream_buffer": "[ESI+4]",
            "record_copy": "copy DWORD [buffer+cursor] and byte [buffer+cursor+4] to output buffer [EDI]; optional WORD is copied on signed-length path",
            "selector": "read byte [buffer+advanced_cursor]; if selector != 0xFF, compute 0x66031F20 + 2*selector and store through pointer [EBP+18h]",
            "caller_output": "caller 660328DC passes &[EBP-8] as fifth argument; that local is later pushed as arg5 at 6603292A",
            "table_base": "66031F20",
            "table_stride": 2,
            "semantic_label": None,
        },
        "hash_lookup_66062D15": {
            "hash_helper": "66008BF0",
            "bucket_array_base": "[ESI]",
            "bucket_index": "zero-extended AL from hash helper",
            "key_compare_helper": "66008D09",
            "collision_link": "[node]",
            "return": "matching node pointer in EAX, or null when bucket/chain has no match",
            "caller_payload": "[node+0Ch] loaded into EBX at 6605ABC5 or 6605AC18",
            "semantic_label": None,
        },
    }

    expected_bytes = {
        0x660328E8: "8d45f8", 0x660328F1: "50", 0x660328F6: "8b4658",
        0x660328FC: "ff707c", 0x660328FF: "e8d4feffff",
        0x660327E4: "8b4614", 0x660327E7: "8b4e04",
        0x660327EA: "8b1401", 0x660327ED: "8a5c0804",
        0x660327F1: "8917", 0x660327FE: "885f04",
        0x66032822: "8a0c01", 0x66032825: "40", 0x66032826: "80f9ff",
        0x66032829: "894614", 0x6603282C: "741f", 0x6603282E: "0fb6c1",
        0x66032831: "8d0445201f0366", 0x6603283E: "8901",
        0x66062D2E: "e8bd5efaff", 0x66062D36: "8b3486",
        0x66062D43: "e8c15ffaff", 0x66062D4C: "8b36",
        0x66062D58: "8bc6", 0x6605AC18: "8b580c",
        0x6605ABC5: "8b580c", 0x6605AC15: "8b45f4", 0x6605AC18: "8b580c",
        0x6605AC7B: "53", 0x66067584: "8b4e20", 0x6606758A: "ff7124",
    }
    expected_bytes.update({
        0x6603261D: "53", 0x66032624: "e8bf230200", 0x66032639: "53",
        0x6603271A: "53", 0x6603271B: "e8c8220200", 0x66032731: "53",
        0x660549EE: "53", 0x66054A66: "5b",
    })
    assert {"66032624", "6603271B"}.issubset(set(serialized_stream_helper_call_xrefs))
    for va, expected in expected_bytes.items():
        assert rt.read_raw(va, len(bytes.fromhex(expected))) == bytes.fromhex(expected), base.hx(va)

    # Extend the second arg5 producer audit: recover bounded control-flow
    # and direct callsite contexts around the EBX payload loads. Calls are not
    # followed; this records provenance boundaries, not payload semantics.
    hash_payload_caller_cfg = bounded_cfg_listing(
        rt, 0x6605AA98, 0x6605ACA7, stop_at=0x6605AC87, instruction_budget=512
    )
    hash_payload_helper_targets = [0x66062D15, 0x6605C240, 0x6605C3AC]
    hash_payload_helper_call_xrefs = {
        base.hx(target): base.raw_call_xrefs(rt, [target]).get(base.hx(target), [])
        for target in hash_payload_helper_targets
    }
    hash_payload_helper_call_contexts = []
    for target_text, sites in hash_payload_helper_call_xrefs.items():
        for site_text in sites:
            site = int(site_text, 16)
            hash_payload_helper_call_contexts.append({
                "target": target_text,
                "callsite": site_text,
                "call_bytes": rt.read_raw(site, 5).hex(),
                "window": linear_listing(rt, max(0x66000000, site - 0x18), site + 0x10),
            })
    # Bounded intraprocedural views of the two alternate helpers. Their
    # exact contracts and any output-object semantics remain unresolved.
    hash_payload_alternate_helper_cfgs = {
        "6605C240": bounded_cfg_listing(
            rt, 0x6605C240, 0x6605C3AC, instruction_budget=192
        ),
        "6605C3AC": bounded_cfg_listing(
            rt, 0x6605C3AC, 0x6605C4C0, instruction_budget=192
        ),
    }
    hash_payload_nested_helper = 0x6605C433
    hash_payload_nested_helper_cfg = bounded_cfg_listing(
        rt, hash_payload_nested_helper, 0x6605C900, instruction_budget=512
    )
    hash_payload_nested_helper_call_xrefs = base.raw_call_xrefs(
        rt, [hash_payload_nested_helper]
    ).get(base.hx(hash_payload_nested_helper), [])
    hash_payload_alternate_helper_linear = {
        "6605C240": linear_listing(rt, 0x6605C240, 0x6605C3AC),
        "6605C3AC": linear_listing(rt, 0x6605C3AC, 0x6605C4C0),
    }
    hash_payload_load_slices = [
        {
            "va": "6605ABC5",
            "bytes": rt.read_raw(0x6605ABC5, 3).hex(),
            "instruction": "MOV EBX,[EAX+0Ch]",
            "preceding_lookup": "66062D15",
            "scope": "immediate payload load from returned EAX; EAX's semantic object type is unresolved",
        },
        {
            "va": "6605AC15",
            "bytes": rt.read_raw(0x6605AC15, 6).hex(),
            "instruction": "MOV EAX,[EBP-0Ch]; MOV EBX,[EAX+0Ch] follows at 6605AC18",
            "preceding_helpers": ["6605C240", "6605C3AC"],
            "scope": "alternate object pointer is read from a local; helper return/payload equivalence is unresolved",
        },
        {
            "va": "6605AC18",
            "bytes": rt.read_raw(0x6605AC18, 3).hex(),
            "instruction": "MOV EBX,[EAX+0Ch]",
            "scope": "same displacement as primary path; equal offset does not establish same object or payload",
        },
        {
            "va": "6605AC7B",
            "bytes": rt.read_raw(0x6605AC7B, 1).hex(),
            "instruction": "PUSH EBX",
            "scope": "forwards the current EBX value as logical arg5 at callsite 6605AC87",
        },
    ]
    assert hash_payload_caller_cfg["reached_stop"]
    assert rt.read_raw(0x6605ABB9, 5) == bytes.fromhex("e857810000")
    assert rt.read_raw(0x6605ABC0, 3) == bytes.fromhex("8945f4")
    assert rt.read_raw(0x6605ABDC, 3) == bytes.fromhex("8d45f4")
    assert rt.read_raw(0x6605ABDF, 1) == bytes.fromhex("50")
    assert rt.read_raw(0x6605ABE8, 5) == bytes.fromhex("e853160000")
    assert rt.read_raw(0x6605ABFC, 3) == bytes.fromhex("8d45f4")
    assert rt.read_raw(0x6605ABFF, 1) == bytes.fromhex("50")
    assert rt.read_raw(0x6605AC06, 5) == bytes.fromhex("e8a1170000")
    helper_contract_bytes = {
        0x6605C248: "8b7508", 0x6605C24C: "8b7d14",
        0x6605C255: "832700", 0x6605C29C: "e8746a0000",
        0x6605C2A3: "8907", 0x6605C3B3: "8b5d10",
        0x6605C3BA: "832300", 0x6605C403: "ff1598190066",
        0x6605C420: "e80e000000",
    }
    for va, expected in helper_contract_bytes.items():
        assert rt.read_raw(va, len(bytes.fromhex(expected))) == bytes.fromhex(expected), base.hx(va)
    assert rt.read_raw(0x6605ABC5, 3) == bytes.fromhex("8b580c")
    assert rt.read_raw(0x6605AC15, 3) == bytes.fromhex("8b45f4")
    assert rt.read_raw(0x6605AC18, 3) == bytes.fromhex("8b580c")
    assert rt.read_raw(0x6605AC7B, 1) == bytes.fromhex("53")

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
    # The helper indexes a WORD region, but a 512-byte read crosses into code.
    # Bound the candidate table using the observed contiguous ordinal prefix and
    # preserve the following bytes as a separate code-boundary diagnostic.
    selector_table_base = 0x66031F20
    # Inventory every absolute code/data reference to the candidate table base.
    # This is a cross-reference inventory, not proof of the serialized byte's domain.
    selector_table_base_refs = base.raw_refs(rt, selector_table_base)
    selector_table_base_ref_contexts = [
        {
            "operand_site": site_text,
            "surrounding_bytes": rt.read_raw(max(0x66000000, int(site_text, 16) - 8), 16).hex(),
        }
        for site_text in selector_table_base_refs
    ]
    selector_table_raw = rt.read_raw(selector_table_base, 44 * 2)
    selector_table_words = list(struct.unpack("<44H", selector_table_raw))
    assert selector_table_words == list(range(44))
    selector_padding = rt.read_raw(selector_table_base + 88, 1)
    assert selector_padding == bytes([0])
    selector_code_start = selector_table_base + 89
    selector_code_prefix = rt.read_raw(selector_code_start, 7)
    assert selector_code_prefix == bytes.fromhex("558bec518b450c")
    selector_code_listing = linear_listing(rt, selector_code_start, selector_code_start + 0xA0)
    selector_code_cfg = bounded_cfg_listing(rt, selector_code_start, selector_code_start + 0x90, stop_at=0x66031FF7, instruction_budget=128)
    selector_code_call_xrefs = base.raw_call_xrefs(rt, [selector_code_start]).get(base.hx(selector_code_start), [])
    selector_code_callsite_contexts = []
    for site_text in selector_code_call_xrefs:
        site = int(site_text, 16)
        call_bytes = rt.read_raw(site, 5)
        assert call_bytes[0] == 0xE8
        selector_code_callsite_contexts.append({
            "callsite": site_text,
            "call_bytes": call_bytes.hex(),
            "window": linear_listing(rt, site - 0x20, site + 0x10),
        })
    selector_table_window = rt.read_raw(selector_table_base, 512)
    selector_table_summary = {
        "base": base.hx(selector_table_base),
        "candidate_entry_count": len(selector_table_words),
        "entry_width_bytes": 2,
        "raw_bytes": selector_table_raw.hex(),
        "values_u16": selector_table_words,
        "values_are_identity_ordinals": selector_table_words == list(range(44)),
        "following_padding_va": base.hx(selector_table_base + 88),
        "following_padding_byte": selector_padding.hex(),
        "candidate_code_start": base.hx(selector_code_start),
        "candidate_code_prefix": selector_code_prefix.hex(),
        "candidate_code_listing": selector_code_listing,
        "candidate_code_cfg": selector_code_cfg,
        "candidate_code_direct_call_xrefs": selector_code_call_xrefs,
        "candidate_code_callsite_contexts": selector_code_callsite_contexts,
        "diagnostic_512_byte_window_sha256": __import__("hashlib").sha256(selector_table_window).hexdigest(),
        "interpretation": "44 contiguous WORD identity ordinals are observed before a zero byte and an x86 function-prologue candidate; table extent is a candidate pending selector-domain proof, and selector values above 43 are not shown safe",
    }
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

    # Follow the two direct helper boundaries that produce/consume the
    # [EBP-4] object in 6605C433. These bounded views are evidence inventories,
    # not semantic interface identification or runtime target resolution.
    object_helper_targets = {
        "6606FF18": 0x6606FF18,
        "6605BD62": 0x6605BD62,
        "6606AEF7": 0x6606AEF7,
        "6605BA92": 0x6605BA92,
        "6605B952": 0x6605B952,
        "66071147": 0x66071147,
        "6607009A": 0x6607009A,
    }
    object_helper_audits = {}
    for name, target in object_helper_targets.items():
        object_helper_audits[name] = {
            "entry_candidate": base.hx(target),
            "direct_call_xrefs": base.raw_call_xrefs(rt, [target]).get(base.hx(target), []),
            "bounded_cfg": bounded_cfg_listing(
                rt, target, target + 0x180, instruction_budget=192
            ),
            "linear_listing": linear_listing(rt, target, target + 0x180),
            "scope": "bounded static view from an address candidate; callsites and instructions do not establish object type, vtable contract, ownership, or runtime target",
        }

    class_object_callsite = {
        "va": "6605C568",
        "instructions": [
            "6605C568 LEA EAX,[EBP-4]",
            "6605C56B PUSH EAX",
            "6605C56C PUSH 0x660307D0",
            "6605C571 PUSH 0",
            "6605C573 LEA EAX,[EBP-0F8h]",
            "6605C579 PUSH 3",
            "6605C57B PUSH EAX",
            "6605C57C CALL 6606FF18",
        ],
        "bytes": {
            base.hx(address): rt.read_raw(address, size).hex()
            for address, size in (
                (0x6605C568, 3), (0x6605C56B, 1), (0x6605C56C, 5),
                (0x6605C571, 2), (0x6605C573, 6), (0x6605C579, 2),
                (0x6605C57B, 1), (0x6605C57C, 5),
            )
        },
        "iid_pointer": "660307D0",
        "iid_bytes": rt.read_raw(0x660307D0, 16).hex(),
        "query_interface_iid_pointer": "660307C0",
        "query_interface_iid_bytes": rt.read_raw(0x660307C0, 16).hex(),
        "clsid_local": "[EBP-0F8h]",
        "clsctx": 3,
        "server_info": 0,
        "out_interface_cell": "[EBP-4]",
        "scope": "stack argument order matches CoGetClassObject ABI; IID bytes are decoded as standard IID_IClassFactory",
    }
    assert rt.read_raw(0x6605C57C, 5) == bytes.fromhex("e897390100")
    assert rt.read_raw(0x6605C56C, 5) == bytes.fromhex("68d0070366")

    object_helper_iat_imports = {
        base.hx(address): base.import_at(rt, address)
        for address in (0x6600195C, 0x660010D0, 0x66001228, 0x660010D4, 0x660019D4, 0x660019E8, 0x66001070, 0x660011F4, 0x66001954)
    }

    class_factory2_license_flow = {
        "query_interface": {
            "callsite": "6605C753",
            "bytes": rt.read_raw(0x6605C747, 12).hex(),
            "iid_pointer": "660307C0",
            "iid_bytes": rt.read_raw(0x660307C0, 16).hex(),
            "iid_guid": "B196B28F-BAB4-101A-B69C-00AA00341D07",
            "iid_name": "IID_IClassFactory2",
            "out_cell": "[EBP-8]",
        },
        "get_lic_info": {
            "callsite": "6605C767",
            "bytes": rt.read_raw(0x6605C760, 8).hex(),
            "interface": "[EBP-8]",
            "vtable_slot": "+14h",
            "method": "IClassFactory2::GetLicInfo",
            "output": "[EBP-2Ch] (LICINFO-shaped local)",
            "subsequent_flag_test": "6605C774 CMP DWORD PTR [EBP-28h],0",
        },
        "request_lic_key": {
            "callsite": "6605C78B",
            "bytes": rt.read_raw(0x6605C781, 11).hex(),
            "interface": "[EBP-8]",
            "vtable_slot": "+18h",
            "method": "IClassFactory2::RequestLicKey",
            "reserved": 0,
            "bstr_out_cell": "[EBP-18h]",
            "post_call": [
                "6605C794 PUSH [EBP-18h]",
                "6605C797 CALL [0x660019D4]",
                "6605C79D PUSH [EBP-18h]",
                "6605C7A2 CALL [0x660019E8]",
            ],
            "scope": "records only the API method dispatch and subsequent BSTR length/free handling; does not read, emit, persist, or reconstruct the license key value",
        },
    }
    assert rt.read_raw(0x6605C753, 2) == bytes.fromhex("ff11")
    assert rt.read_raw(0x6605C767, 3) == bytes.fromhex("ff5114")
    assert rt.read_raw(0x6605C78B, 3) == bytes.fromhex("ff5118")
    assert rt.read_raw(0x6605C7A2, 6) == bytes.fromhex("ff15e8190066")

    hash_payload_entry_xrefs = base.raw_call_xrefs(rt, [0x6605AA98]).get(
        base.hx(0x6605AA98), []
    )
    hash_payload_entry_callsite_contexts = []
    for site_text in hash_payload_entry_xrefs:
        site = int(site_text, 16)
        hash_payload_entry_callsite_contexts.append({
            "callsite": site_text,
            "call_bytes": rt.read_raw(site, 5).hex(),
            "window": linear_listing(rt, max(0x66000000, site - 0x20), site + 0x10),
        })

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
        "resolved_iat_imports": {
            "66001998": {
                "dll": misc_status_import[0],
                "symbol": misc_status_import[1],
                "callsite": "6605C403",
                "resolution": "PE FirstThunk/OriginalFirstThunk mapping via validate_v36.import_at",
                "scope": "import identity only; call argument meaning and resulting COM registry status remain separate questions",
            },
            "660019F0": {
                "dll": sys_alloc_string_import[0],
                "ordinal": sys_alloc_string_import[1],
                "resolved_export": "SysAllocString",
                "callsite": "inside bounded helper 6605C433",
                "resolution": "PE IAT ordinal #2 plus OLEAUT32.DLL export ordinal table (ordinal base 1)",
                "scope": "import identity only; BSTR content/ownership and caller-visible semantics remain unresolved",
            },
        },
        "arg5_source_evidence": {
            "scope": "argument slices recovered by the v36 structural CFG; arg5 is the fifth logical x86 argument, not a semantic object identity",
            "callsites": arg5_source_evidence,
        },
        "hash_payload_producer_audit": {
            "caller_entry": "6605AA98",
            "caller_direct_call_xrefs": hash_payload_entry_xrefs,
            "caller_direct_callsite_contexts": hash_payload_entry_callsite_contexts,
            "callsite": "6605AC87",
            "bounded_cfg": hash_payload_caller_cfg,
            "helper_targets": [base.hx(x) for x in hash_payload_helper_targets],
            "helper_direct_call_xrefs": hash_payload_helper_call_xrefs,
            "helper_call_contexts": hash_payload_helper_call_contexts,
            "alternate_helper_cfgs": hash_payload_alternate_helper_cfgs,
            "alternate_helper_linear_listings": hash_payload_alternate_helper_linear,
            "nested_helper_6605C433": {
                "bounded_cfg": hash_payload_nested_helper_cfg,
                "direct_call_xrefs": hash_payload_nested_helper_call_xrefs,
                "scope": "bounded static follow-up to a direct call from 6605C3AC; no semantic type or equivalence inferred",
            },
            "alternate_helper_byte_contracts": [
                {
                    "helper": "6605C240",
                    "observed": [
                        "6605C248 MOV ESI,[EBP+8]",
                        "6605C24C MOV EDI,[EBP+14h]",
                        "6605C255 AND DWORD PTR [EDI],0",
                        "6605C29C CALL 66062D15",
                        "6605C2A3 MOV [EDI],EAX",
                    ],
                    "scope": "argument/field/lookup sequence only; no semantic name assigned to ESI, EDI or output payload",
                },
                {
                    "helper": "6605C3AC",
                    "observed": [
                        "6605C3B3 MOV EBX,[EBP+10h]",
                        "6605C3BA AND DWORD PTR [EBX],0",
                        "6605C403 CALL DWORD PTR [0x66001998]",
                        "6605C420 CALL 6605C433",
                    ],
                    "scope": "argument/indirect-call sequence; IAT target resolved separately as ole32!OleRegGetMiscStatus; argument/object semantics remain unresolved",
                },
            ],
            "payload_load_slices": hash_payload_load_slices,
            "lookup_and_out_parameter_flow": [
                {
                    "va": "6605ABB9",
                    "bytes": "e857810000",
                    "operation": "CALL 66062D15",
                    "result_capture": "6605ABC0 MOV [EBP-0Ch],EAX",
                    "found_path": "6605ABC5 MOV EBX,[EAX+0Ch]",
                    "miss_or_alternate_path": "6605ABDC LEA EAX,[EBP-0Ch] before helper 6605C240",
                },
                {
                    "va": "6605ABE8",
                    "bytes": "e853160000",
                    "operation": "CALL 6605C240",
                    "out_pointer": "address of local [EBP-0Ch] is pushed at 6605ABDC/6605ABDF",
                    "scope": "callsite argument shape only; helper contract and output semantics unresolved",
                },
                {
                    "va": "6605AC06",
                    "bytes": "e8a1170000",
                    "operation": "CALL 6605C3AC",
                    "out_pointer": "address of local [EBP-0Ch] is pushed at 6605ABFC/6605ABFF",
                    "scope": "callsite argument shape only; helper contract and output semantics unresolved",
                },
            ],
            "scope": "intraprocedural bounded CFG and byte-backed immediate loads; helper internals are not followed and payload type/equivalence are not inferred",
        },
        "third_arg5_esi_audit": third_arg5_esi_audit,
        "object_helper_audits": object_helper_audits,
        "object_helper_iat_imports": object_helper_iat_imports,
        "class_object_callsite": class_object_callsite,
        "class_factory2_license_flow": class_factory2_license_flow,
        "arg5_provenance_chains": {
            "scope": "byte-asserted immediate producer slices; no interprocedural helper semantics or object alias is inferred",
            "chains": arg5_provenance_chains,
        },
        "arg5_helper_details": arg5_helper_details,
        "serialized_reader_cfg": serialized_reader_cfg,
        "serialized_reader_direct_call_xrefs": serialized_reader_call_xrefs,
        "serialized_stream_helper": {
            "entry_candidate": "660549E8",
            "direct_call_xrefs": serialized_stream_helper_call_xrefs,
            "callsite_contexts": serialized_stream_helper_callsite_contexts,
            "bounded_cfg": serialized_stream_helper_cfg,
            "linear_listing": serialized_stream_helper_listing,
            "scope": "bounded static view of the helper and direct callsites; at 66032624/6603271B EBX is passed to this helper and later forwarded as reader arg2; EBX preservation is byte-checked; this does not establish construction provenance or aliasing in other callers",
        },
        "serialized_reader_selector_guard": {
            "read_byte": "66032822 MOV CL,[ECX+EAX]",
            "advance_cursor": "66032825 INC EAX",
            "sentinel_compare": "66032826 CMP CL,0xFF",
            "sentinel_branch": "6603282C JE 6603284D",
            "non_sentinel_conversion": "6603282E MOVZX EAX,CL",
            "non_sentinel_address": "66032831 LEA EAX,[EAX*2+0x66031F20]",
            "upper_bound_check_in_helper_cfg": "no comparison against 0x2B or equivalent upper bound is present in the bounded helper CFG; upstream selector-domain validation remains unresolved",
        },
        "serialized_reader_callsite_contexts": serialized_reader_callsite_contexts,
        "stream_advance_helper_listing": stream_advance_helper_listing,
        "stream_advance_helper_direct_call_xrefs": stream_advance_helper_call_xrefs,
        "serialized_selector_table": selector_table_summary,
        "serialized_selector_table_base_xrefs": {
            "scope": "absolute references to the table base; inventory only, not a proof of selector-domain validation",
            "reference_count": len(selector_table_base_refs),
            "operand_sites": selector_table_base_refs,
            "contexts": selector_table_base_ref_contexts,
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
