#!/usr/bin/env python3
"""Bounded CFG audit for external E8 references to descriptor initializer routines."""
import argparse
import collections
import hashlib
import json
import pathlib
import struct

import capstone
import pefile

SOURCE_SIZE = 1_386_496
SOURCE_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
IMAGE_BASE = 0x66000000


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dll", required=True, type=pathlib.Path)
    ap.add_argument("--constructor-audit", required=True, type=pathlib.Path)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()

    data = args.dll.read_bytes()
    sha = hashlib.sha256(data).hexdigest()
    assert len(data) == SOURCE_SIZE and sha == SOURCE_SHA256
    pe = pefile.PE(data=data, fast_load=False)
    assert pe.OPTIONAL_HEADER.ImageBase == IMAGE_BASE
    text = next(sec for sec in pe.sections if sec.Name.rstrip(bytes([0])) == b".text")
    raw_start = text.PointerToRawData
    raw_end = raw_start + text.SizeOfRawData
    text_va = IMAGE_BASE + text.VirtualAddress
    text_end_va = text_va + text.SizeOfRawData

    imports_by_iat = {}
    for import_entry in getattr(pe, "DIRECTORY_ENTRY_IMPORT", []):
        dll_name = import_entry.dll.decode("ascii", "replace")
        for imported in import_entry.imports:
            import_name = imported.name.decode("ascii", "replace") if imported.name else f"ordinal_{imported.ordinal}"
            imports_by_iat[imported.address] = {"dll": dll_name, "name": import_name}

    evidence = json.loads(args.constructor_audit.read_text(encoding="utf-8"))
    assert evidence["status"] == "PASS_33_CONSTRUCTOR_SHAPED_ROUTINE_CANDIDATES"
    constructor_rows = evidence["routine_candidates"]
    constructor_by_start = {int(row["start"]): row for row in constructor_rows}
    constructor_starts = set(constructor_by_start)
    constructor_ranges = [(int(row["start"]), int(row["end"])) for row in constructor_rows]
    external_refs = [
        row for row in evidence["direct_call_reference_scan"]["references"]
        if not row["inside_bounded_routine_candidate"]
    ]
    assert len(external_refs) == 31

    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    caller_rows = []

    for reference in external_refs:
        call_va = int(reference["site"], 16)
        target_va = int(reference["target"], 16)
        constructor_entry = constructor_by_start[target_va]
        call_offset = raw_start + (call_va - text_va)

        preceding_ret_candidates = []
        for pos in range(max(raw_start, call_offset - 512), call_offset):
            if data[pos] not in (0xC2, 0xC3):
                continue
            ret_va = text_va + (pos - raw_start)
            decoded_ret = list(md.disasm(data[pos:pos + 4], ret_va, count=1))
            if len(decoded_ret) != 1 or not decoded_ret[0].mnemonic.startswith("ret"):
                continue
            start_va = ret_va + decoded_ret[0].size
            if start_va >= call_va:
                continue
            start_offset = raw_start + (start_va - text_va)
            linear = list(md.disasm(data[start_offset:call_offset + 15], start_va))
            call_index = next(
                (i for i, insn in enumerate(linear) if insn.address == call_va),
                None,
            )
            if call_index is None:
                continue
            if call_index and linear[call_index - 1].address + linear[call_index - 1].size != call_va:
                continue
            if any(insn.mnemonic.startswith("ret") for insn in linear[:call_index]):
                continue
            call_insn = linear[call_index]
            if call_insn.mnemonic != "call" or (call_insn.operands[0].imm & 0xFFFFFFFF) != target_va:
                continue
            preceding_ret_candidates.append({
                "previous_ret_va": ret_va,
                "previous_ret_size": decoded_ret[0].size,
                "start_va": start_va,
            })

        assert len(preceding_ret_candidates) == 1, (
            f"expected one preceding RET boundary for callsite {call_va:08X}, "
            f"found {len(preceding_ret_candidates)}"
        )
        boundary = preceding_ret_candidates[0]
        start_va = boundary["start_va"]

        # Follow direct control flow only. Calls are treated as fallthrough;
        # conditional branches enqueue both target and fallthrough.
        queue = [start_va]
        visited = set()
        instruction_map = {}
        terminal_rets = []
        branch_edges = []
        unresolved = []
        while queue:
            address = queue.pop(0)
            if address in visited:
                continue
            visited.add(address)
            if not (text_va <= address < text_end_va) or address - start_va >= 256:
                unresolved.append({"kind": "out_of_bounds", "address": f"{address:08X}"})
                continue
            file_offset = raw_start + (address - text_va)
            decoded = list(md.disasm(data[file_offset:file_offset + 15], address, count=1))
            if not decoded:
                unresolved.append({"kind": "decode_failure", "address": f"{address:08X}"})
                continue
            insn = decoded[0]
            instruction_map[address] = insn
            next_address = address + insn.size

            if insn.mnemonic.startswith("ret"):
                terminal_rets.append(insn)
                continue
            if insn.mnemonic == "jmp":
                if insn.operands and insn.operands[0].type == capstone.x86.X86_OP_IMM:
                    destination = insn.operands[0].imm & 0xFFFFFFFF
                    branch_edges.append({
                        "site": f"{address:08X}",
                        "target": f"{destination:08X}",
                        "kind": "unconditional",
                    })
                    queue.append(destination)
                else:
                    unresolved.append({"kind": "indirect_jump", "address": f"{address:08X}"})
                continue
            if insn.group(capstone.CS_GRP_JUMP):
                if insn.operands and insn.operands[0].type == capstone.x86.X86_OP_IMM:
                    destination = insn.operands[0].imm & 0xFFFFFFFF
                    branch_edges.append({
                        "site": f"{address:08X}",
                        "target": f"{destination:08X}",
                        "kind": "conditional",
                    })
                    queue.append(destination)
                else:
                    unresolved.append({"kind": "indirect_conditional", "address": f"{address:08X}"})
                queue.append(next_address)
            else:
                queue.append(next_address)

        call_insn = instruction_map.get(call_va)
        assert call_insn is not None and call_insn.mnemonic == "call"
        assert (call_insn.operands[0].imm & 0xFFFFFFFF) == target_va
        assert len(terminal_rets) == 1
        assert terminal_rets[0].mnemonic == "ret" and terminal_rets[0].op_str == "0xc"
        assert not unresolved, f"unresolved CFG edges for caller {start_va:08X}: {unresolved}"

        max_end = max(address + insn.size for address, insn in instruction_map.items())
        assert max_end - start_va <= 256
        direct_calls = []
        for insn in instruction_map.values():
            if insn.mnemonic == "call" and insn.operands and insn.operands[0].type == capstone.x86.X86_OP_IMM:
                direct_calls.append({
                    "site": f"{insn.address:08X}",
                    "target": f"{insn.operands[0].imm & 0xFFFFFFFF:08X}",
                })
        ordered_instructions = [instruction_map[address] for address in sorted(instruction_map)]
        indirect_iat_calls = []
        heap_allocation = None
        for instruction_index, insn in enumerate(ordered_instructions):
            if not (
                insn.mnemonic == "call"
                and insn.operands
                and insn.operands[0].type == capstone.x86.X86_OP_MEM
                and insn.operands[0].mem.base == 0
                and insn.operands[0].mem.index == 0
            ):
                continue
            iat_va = insn.operands[0].mem.disp & 0xFFFFFFFF
            imported = imports_by_iat.get(iat_va)
            if not imported:
                continue
            iat_row = {
                "site": f"{insn.address:08X}",
                "iat_va": f"{iat_va:08X}",
                "dll": imported["dll"],
                "name": imported["name"],
            }
            indirect_iat_calls.append(iat_row)

            if imported["dll"].lower() == "kernel32.dll" and imported["name"] == "HeapAlloc":
                assert heap_allocation is None
                assert instruction_index >= 3
                pushes = ordered_instructions[instruction_index - 3:instruction_index]
                assert len(pushes) == 3 and all(item.mnemonic == "push" for item in pushes)
                assert pushes[0].operands[0].type == capstone.x86.X86_OP_IMM
                assert pushes[1].operands[0].type == capstone.x86.X86_OP_IMM
                assert pushes[2].operands[0].type == capstone.x86.X86_OP_REG
                allocation_size = pushes[0].operands[0].imm & 0xFFFFFFFF
                allocation_flags = pushes[1].operands[0].imm & 0xFFFFFFFF
                heap_register = pushes[2].operands[0].reg
                assert allocation_flags == 8
                assert heap_register == capstone.x86.X86_REG_ESI

                heap_source = next((
                    item for item in reversed(ordered_instructions[:instruction_index - 3])
                    if item.mnemonic == "mov"
                    and item.operands[0].type == capstone.x86.X86_OP_REG
                    and item.operands[0].reg == heap_register
                    and item.operands[1].type == capstone.x86.X86_OP_MEM
                    and item.operands[1].mem.base == 0
                    and item.operands[1].mem.index == 0
                ), None)
                assert heap_source is not None
                heap_global_va = heap_source.operands[1].mem.disp & 0xFFFFFFFF
                assert heap_global_va == 0x6610E6C8

                after = ordered_instructions[instruction_index + 1:]
                store_index = next((i for i, item in enumerate(after)
                    if item.mnemonic == "mov"
                    and item.operands[0].type == capstone.x86.X86_OP_MEM
                    and item.operands[0].mem.base == capstone.x86.X86_REG_EAX
                    and item.operands[0].mem.disp == 0
                    and item.operands[1].type == capstone.x86.X86_OP_REG
                    and item.operands[1].reg == capstone.x86.X86_REG_ESI), None)
                adjust_index = next((i for i, item in enumerate(after)
                    if item.mnemonic == "add" and item.op_str == "eax, 4"), None)
                receiver_index = next((i for i, item in enumerate(after)
                    if item.mnemonic == "mov" and item.op_str == "ecx, eax"), None)
                constructor_index = next((i for i, item in enumerate(after)
                    if item.mnemonic == "call"
                    and item.operands[0].type == capstone.x86.X86_OP_IMM
                    and (item.operands[0].imm & 0xFFFFFFFF) == target_va), None)
                assert None not in (store_index, adjust_index, receiver_index, constructor_index)
                assert store_index < adjust_index < receiver_index < constructor_index
                assert after[constructor_index].address == call_va

                heap_allocation = {
                    "heapalloc_callsite": f"{insn.address:08X}",
                    "iat_va": f"{iat_va:08X}",
                    "allocation_size": f"{allocation_size:08X}",
                    "object_body_size_after_4_byte_header": f"{allocation_size - 4:08X}",
                    "allocation_flags": allocation_flags,
                    "allocation_flags_name": "HEAP_ZERO_MEMORY" if allocation_flags == 8 else None,
                    "heap_handle_register": "ESI",
                    "heap_handle_global_va": f"{heap_global_va:08X}",
                    "heap_handle_load_instruction": f"{heap_source.address:08X}",
                    "header_store_instruction": f"{after[store_index].address:08X}",
                    "body_pointer_add_4_instruction": f"{after[adjust_index].address:08X}",
                    "constructor_receiver_setup_instruction": f"{after[receiver_index].address:08X}",
                    "constructor_callsite": f"{after[constructor_index].address:08X}",
                    "constructor_target": f"{target_va:08X}",
                }

        assert heap_allocation is not None, f"missing HeapAlloc in caller {start_va:08X}"
        caller_rows.append({
            "caller_start": f"{start_va:08X}",
            "caller_end_exclusive": f"{max_end:08X}",
            "previous_ret_boundary": f"{boundary['previous_ret_va']:08X}",
            "callsite": f"{call_va:08X}",
            "constructor_target": f"{target_va:08X}",
            "constructor_template_id": constructor_entry["template_id"],
            "constructor_descriptor_site": constructor_entry["descriptor_site"],
            "instruction_count": len(instruction_map),
            "branch_edge_count": len(branch_edges),
            "branch_edges": branch_edges,
            "terminal_return_count": len(terminal_rets),
            "terminal_return": {
                "address": f"{terminal_rets[0].address:08X}",
                "operand": terminal_rets[0].op_str,
            },
            "direct_calls": direct_calls,
            "indirect_iat_calls": indirect_iat_calls,
            "heap_allocation": heap_allocation,
            "cfg_instruction_addresses": [f"{address:08X}" for address in sorted(instruction_map)],
        })

    caller_starts = {int(row["caller_start"], 16) for row in caller_rows}
    assert len(caller_rows) == 31 and len(caller_starts) == 31
    assert caller_starts.isdisjoint(constructor_starts)
    caller_ranges = sorted(
        (int(row["caller_start"], 16), int(row["caller_end_exclusive"], 16))
        for row in caller_rows
    )
    assert all(left[1] <= right[0] for left, right in zip(caller_ranges, caller_ranges[1:]))
    assert all(
        caller_end <= constructor_start or constructor_end <= caller_start
        for caller_start, caller_end in caller_ranges
        for constructor_start, constructor_end in constructor_ranges
    )

    heap_sizes = collections.Counter(int(row["heap_allocation"]["allocation_size"], 16) for row in caller_rows)
    factory_counts_by_template = collections.Counter(row["constructor_template_id"] for row in caller_rows)
    factory_targets = {int(row["constructor_target"], 16) for row in caller_rows}
    assert len(factory_targets) == 31
    assert factory_counts_by_template == collections.Counter({"T1": 27, "T2": 2, "T3": 1, "T4": 1})
    base_only_constructors = [
        row for row in constructor_rows if int(row["start"]) not in factory_targets
    ]
    assert {(int(row["start"]), row["template_id"]) for row in base_only_constructors} == {
        (0x66033014, "T1"),
        (0x660693AC, "T3"),
    }
    template_size_counts = collections.defaultdict(collections.Counter)
    for row in caller_rows:
        template_size_counts[row["constructor_template_id"]][
            int(row["heap_allocation"]["allocation_size"], 16)
        ] += 1
    heap_flags = collections.Counter(row["heap_allocation"]["allocation_flags"] for row in caller_rows)
    heap_globals = collections.Counter(row["heap_allocation"]["heap_handle_global_va"] for row in caller_rows)
    iat_call_rows = [
        {"caller_start": row["caller_start"], **call}
        for row in caller_rows for call in row["indirect_iat_calls"]
    ]
    iat_call_counts = collections.Counter((row["dll"], row["name"]) for row in iat_call_rows)
    assert len(iat_call_rows) == 33
    assert heap_flags == collections.Counter({8: 31})
    assert heap_globals == collections.Counter({"6610E6C8": 31})
    assert iat_call_counts == collections.Counter({
        ("KERNEL32.dll", "HeapAlloc"): 31,
        ("KERNEL32.dll", "GetCurrentThreadId"): 1,
        ("USER32.dll", "SetWindowsHookExA"): 1,
    })

    report = {
        "status": "PASS_31_EXTERNAL_CALLER_CFG_CANDIDATES",
        "semantic_status": "31_NONOVERLAPPING_BOUNDED_CALLER_CFGS_REACH_31_CONSTRUCTOR_ENTRIES_AND_TERMINATE_RET_0C; CALLER_NAMES_AND_HIGHER_LEVEL_SEMANTICS_UNPROVEN",
        "source": {"size": len(data), "sha256": sha, "image_base": f"{IMAGE_BASE:08X}"},
        "caller_candidate_count": len(caller_rows),
        "unique_caller_start_count": len(caller_starts),
        "all_cfgs_reach_expected_constructor_call": True,
        "all_cfgs_have_one_terminal_ret_0c": True,
        "all_cfg_edges_resolved_within_text_bound": True,
        "all_caller_ranges_nonoverlapping": True,
        "all_caller_ranges_disjoint_from_constructor_candidates": True,
        "instruction_count_distribution": [
            {"instructions": count, "callers": n}
            for count, n in sorted(collections.Counter(row["instruction_count"] for row in caller_rows).items())
        ],
        "branch_edge_count_distribution": [
            {"branch_edges": count, "callers": n}
            for count, n in sorted(collections.Counter(row["branch_edge_count"] for row in caller_rows).items())
        ],
        "heap_allocation_count": len(caller_rows),
        "factory_count_by_template": [
            {"template_id": template, "count": count}
            for template, count in sorted(factory_counts_by_template.items())
        ],
        "base_only_constructor_entries": [
            {
                "entry": f"{int(row['start']):08X}",
                "template_id": row["template_id"],
                "descriptor_site": row["descriptor_site"],
            }
            for row in base_only_constructors
        ],
        "allocation_size_distribution_by_template": [
            {
                "template_id": template,
                "sizes": [
                    {"allocation_bytes": f"{size:08X}", "count": count}
                    for size, count in sorted(counts.items())
                ],
            }
            for template, counts in sorted(template_size_counts.items())
        ],
        "heap_allocation_flags": [
            {"value": flag, "count": count, "name": "HEAP_ZERO_MEMORY" if flag == 8 else None}
            for flag, count in sorted(heap_flags.items())
        ],
        "heap_handle_global_values": [
            {"va": va, "count": count} for va, count in sorted(heap_globals.items())
        ],
        "heap_allocation_size_distribution": [
            {"allocation_bytes": f"{size:08X}", "object_body_bytes_after_header": f"{size - 4:08X}", "count": count}
            for size, count in sorted(heap_sizes.items())
        ],
        "indirect_iat_call_counts": [
            {"dll": dll, "name": name, "count": count}
            for (dll, name), count in sorted(iat_call_counts.items())
        ],
        "indirect_iat_calls": iat_call_rows,
        "caller_candidates": sorted(caller_rows, key=lambda row: int(row["caller_start"], 16)),
        "interpretation": [
            "Each caller candidate starts immediately after one uniquely identified preceding RET instruction.",
            "A bounded CFG walk from that start reaches the expected direct CALL to one of the 33 constructor-shaped routine candidates.",
            "All reachable branch edges remain within the bounded .text range and resolve; the only terminal is ret 0xC.",
            "The caller candidates are non-overlapping and disjoint from the 33 constructor-shaped routine candidates.",
            "All 31 callers allocate through KERNEL32!HeapAlloc with flags 8, using the same heap-handle global 6610E6C8.",
            "Each caller stores the heap handle at allocation offset zero, advances the returned pointer by four bytes, and passes the adjusted pointer in ECX to its constructor target.",
            "One caller also invokes GetCurrentThreadId and SetWindowsHookExA; its purpose is not inferred.",
            "The 31 allocation wrappers target 31 distinct constructor entries: 27 T1, 2 T2, 1 T3, and 1 T4.",
            "Two additional constructor candidates (66033014/T1 and 660693AC/T3) are only called internally and act as shared initializer-chain targets; inheritance is not asserted.",
            "These are strong caller-routine candidates, but names, class relationships, and business semantics remain unassigned.",
        ],
    }
    args.out.write_text(json.dumps(report, indent=2) + chr(10), encoding="utf-8")
    print(json.dumps({
        "status": report["status"],
        "callers": len(caller_rows),
        "unique_starts": len(caller_starts),
        "instruction_count_distribution": report["instruction_count_distribution"],
        "branch_edge_count_distribution": report["branch_edge_count_distribution"],
        "heap_allocation_count": report["heap_allocation_count"],
        "factory_count_by_template": report["factory_count_by_template"],
        "base_only_constructor_entries": report["base_only_constructor_entries"],
        "allocation_size_distribution_by_template": report["allocation_size_distribution_by_template"],
        "heap_allocation_flags": report["heap_allocation_flags"],
        "heap_handle_global_values": report["heap_handle_global_values"],
        "heap_allocation_size_distribution": report["heap_allocation_size_distribution"],
        "indirect_iat_call_counts": report["indirect_iat_call_counts"],
        "terminal_return": "ret 0xC for all 31",
    }, indent=2))


if __name__ == "__main__":
    main()
