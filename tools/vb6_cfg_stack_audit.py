#!/usr/bin/env python3
"""Static CFG and conservative ESP-state audit for VB6 x86 objdump listings."""
from __future__ import annotations

import argparse
import csv
import json
import re
import sys
from collections import Counter, deque
from dataclasses import dataclass
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from vb6_stack_trace_audit import KNOWN_CLEANUP  # noqa: E402

CONT_RE = re.compile(r"^\\s*([0-9a-fA-F]+):\\s+((?:[0-9a-fA-F]{2}\\s*)+)$")
INSN_RE = re.compile(
    r"^\s*([0-9a-fA-F]+):\s+((?:[0-9a-fA-F]{2}\s+)+)\s*"
    r"([a-zA-Z][a-zA-Z0-9.]*)\s*(.*?)\s*$"
)
IMM_RE = re.compile(r"(?:0x)?([0-9a-fA-F]+)$")
IAT_RE = re.compile(r"(?:ds:)?(0x[0-9a-fA-F]+)")
DIRECT_TARGET_RE = re.compile(r"^(?:short\s+)?(0x[0-9a-fA-F]+)")
ESP_MEM_RE = re.compile(r"\[esp(?:\s*([+-])\s*(0x[0-9a-fA-F]+|[0-9]+))?\]", re.I)
EBP_MEM_RE = re.compile(r"\[ebp\s*([+-])\s*(0x[0-9a-fA-F]+|[0-9]+)\]", re.I)

CONDITIONAL_BRANCHES = {
    "ja", "jae", "jb", "jbe", "jc", "jcxz", "jecxz", "je", "jg", "jge",
    "jl", "jle", "jna", "jnae", "jnb", "jnbe", "jnc", "jne", "jng",
    "jnge", "jnl", "jnle", "jno", "jnp", "jns", "jnz", "jo", "jp",
    "jpe", "jpo", "js", "jz", "loop", "loope", "loopne",
}
UNCONDITIONAL_BRANCHES = {"jmp"}
TERMINATORS = {"ret", "retn", "retf", "iret", "iretd", "ud2", "hlt"}
CHKSTK_THUNK_VA = 0x0040C690
VTABLE_RE = re.compile(r"\[(?:e[a-z]{2})\s*\+\s*0x(?:37c|38c)\]", re.I)
AUDITED_HELPERS = {
    "__vbaChkstk", "__vbaVarCat", "__vbaLateIdCallLd", "__vbaObjSet",
    "__vbaCastObjVar", "__vbaLateIdStAd", "__vbaLateIdSt", "__vbaFreeObj",
}
VTABLE_TARGETS = {
    "00493E1A", "00493E50", "00493EC8", "00493EFC",
    "00493FE1", "0049440A", "0049501E", "004964CF",
    "0049714A", "0049A4B9", "0049DD40", "0049E8A5", "0049E90B",
}


@dataclass(frozen=True)
class Insn:
    address: int
    size: int
    mnemonic: str
    operands: str
    raw: str


@dataclass(frozen=True)
class State:
    delta: int | None = 0
    ebp_delta: int | None = None
    eax_imm: int | None = None
    unknown_calls: frozenset[str] = frozenset()
    conflict: bool = False


def parse_int(value: str) -> int | None:
    value = value.strip()
    if value.lower().startswith("0x"):
        try:
            return int(value, 16)
        except ValueError:
            return None
    try:
        return int(value, 10)
    except ValueError:
        return None


def parse_listing(path: str) -> list[Insn]:
    result = []
    for line in Path(path).read_text(encoding="utf-8", errors="replace").splitlines():
        match = INSN_RE.match(line)
        if match:
            address = int(match.group(1), 16)
            byte_text = match.group(2)
            raw_bytes = bytes.fromhex(byte_text)
            result.append(Insn(address, len(raw_bytes), match.group(3).lower(), match.group(4).strip(), line.strip()))
            continue
        continuation = CONT_RE.match(line)
        if continuation and result:
            address = int(continuation.group(1), 16)
            raw_bytes = bytes.fromhex(continuation.group(2))
            previous = result[-1]
            if address == previous.address + previous.size:
                result[-1] = Insn(previous.address, previous.size + len(raw_bytes), previous.mnemonic, previous.operands, previous.raw + " " + line.strip())
    result.sort(key=lambda item: item.address)
    if not result:
        raise ValueError(f"no x86 instructions parsed from {path}")
    return result


def read_iat(path: str) -> dict[int, str]:
    mapping = {}
    with Path(path).open(newline="", encoding="utf-8-sig") as stream:
        for row in csv.DictReader(stream):
            slot = int(row["iat_va"], 16)
            mapping[slot] = row["import_name"]
    return mapping


def branch_target(insn: Insn) -> int | None:
    match = DIRECT_TARGET_RE.match(insn.operands)
    return int(match.group(1), 16) if match else None


def build_cfg(instructions: list[Insn]) -> tuple[list[dict], dict[int, int]]:
    by_address = {item.address: item for item in instructions}
    addresses = [item.address for item in instructions]
    next_address = {
        item.address: (addresses[i + 1] if i + 1 < len(addresses) else None)
        for i, item in enumerate(instructions)
    }
    boundaries = {addresses[0]}
    for insn in instructions:
        next_addr = next_address[insn.address]
        if insn.mnemonic in CONDITIONAL_BRANCHES | UNCONDITIONAL_BRANCHES | TERMINATORS:
            target = branch_target(insn)
            if target in by_address:
                boundaries.add(target)
            if next_addr is not None:
                boundaries.add(next_addr)
        elif next_addr is not None and insn.address + insn.size != next_addr:
            boundaries.add(next_addr)

    blocks = []
    current = []
    for insn in instructions:
        if current and insn.address in boundaries:
            blocks.append(current)
            current = []
        current.append(insn)
    if current:
        blocks.append(current)

    address_to_block = {}
    for index, items in enumerate(blocks):
        for insn in items:
            address_to_block[insn.address] = index

    block_rows = []
    for index, items in enumerate(blocks):
        last = items[-1]
        successors = []
        external_targets = []
        next_addr = next_address[last.address]
        fallthrough_addr = next_addr if next_addr == last.address + last.size else None
        if last.mnemonic in CONDITIONAL_BRANCHES:
            target = branch_target(last)
            if target in address_to_block:
                successors.append(address_to_block[target])
            elif target is not None:
                external_targets.append(f"{target:08X}")
            if fallthrough_addr in address_to_block:
                successors.append(address_to_block[fallthrough_addr])
        elif last.mnemonic in UNCONDITIONAL_BRANCHES:
            target = branch_target(last)
            if target in address_to_block:
                successors.append(address_to_block[target])
            elif target is not None:
                external_targets.append(f"{target:08X}")
        elif last.mnemonic not in TERMINATORS and fallthrough_addr in address_to_block:
            successors.append(address_to_block[fallthrough_addr])
        successors = sorted(set(successors))
        block_rows.append({
            "block_id": index,
            "start": items[0].address,
            "end": last.address + last.size,
            "instructions": items,
            "successors": successors,
            "external_branch_targets": external_targets,
            "predecessors": [],
            "terminator": last.mnemonic,
            "conditional_branch": last.mnemonic in CONDITIONAL_BRANCHES,
            "unconditional_branch": last.mnemonic in UNCONDITIONAL_BRANCHES,
        })

    for block in block_rows:
        for successor in block["successors"]:
            block_rows[successor]["predecessors"].append(block["block_id"])
    return block_rows, address_to_block


def merge_states(old: State | None, new: State) -> State:
    if old is None:
        return new
    delta_same = old.delta == new.delta
    ebp_same = old.ebp_delta == new.ebp_delta
    eax_same = old.eax_imm == new.eax_imm
    return State(
        delta=old.delta if delta_same else None,
        ebp_delta=old.ebp_delta if ebp_same else None,
        eax_imm=old.eax_imm if eax_same else None,
        unknown_calls=old.unknown_calls | new.unknown_calls,
        conflict=old.conflict or new.conflict or not delta_same or not ebp_same,
    )


def iat_helper(operands: str, iat_map: dict[int, str]) -> str | None:
    match = IAT_RE.search(operands)
    if not match:
        return None
    return iat_map.get(int(match.group(1), 16))


def apply_instruction(state: State, insn: Insn, iat_map: dict[int, str]) -> tuple[State, str | None, int | None]:
    delta, ebp_delta, eax_imm = state.delta, state.ebp_delta, state.eax_imm
    unknown = set(state.unknown_calls)
    effect = 0
    confidence = "known"
    helper = None
    mnemonic, operands = insn.mnemonic, insn.operands.lower()

    if mnemonic == "push" or mnemonic in {"pushf", "pushfd"}:
        effect = -4
    elif mnemonic == "pushad":
        effect = -32
    elif mnemonic == "pop" or mnemonic in {"popf", "popfd"}:
        effect = 4
    elif mnemonic == "popad":
        effect = 32
    elif mnemonic == "sub" and operands.startswith("esp,"):
        amount = parse_int(operands.split(",", 1)[1])
        effect = -amount if amount is not None else None
    elif mnemonic == "add" and operands.startswith("esp,"):
        amount = parse_int(operands.split(",", 1)[1])
        effect = amount if amount is not None else None
    elif mnemonic == "lea" and operands.startswith("esp,"):
        match = ESP_MEM_RE.search(operands)
        if match:
            amount = int(match.group(2), 0) if match.group(2) else 0
            effect = amount if match.group(1) == "+" else -amount if match.group(1) == "-" else 0
        else:
            match = EBP_MEM_RE.search(operands)
            if match and ebp_delta is not None:
                amount = int(match.group(2), 0)
                delta = ebp_delta + (amount if match.group(1) == "+" else -amount)
                effect = 0
            else:
                effect = None
    elif mnemonic == "mov" and operands == "ebp,esp":
        ebp_delta = delta
    elif mnemonic == "mov" and operands == "esp,ebp":
        delta = ebp_delta
        effect = 0
    elif mnemonic == "leave":
        delta = ebp_delta + 4 if ebp_delta is not None else None
        effect = 0
    elif mnemonic == "call":
        helper = iat_helper(insn.operands, iat_map)
        direct = branch_target(insn)
        if direct == CHKSTK_THUNK_VA or helper == "__vbaChkstk":
            if eax_imm is None:
                confidence = "unknown"
                unknown.add(f"{insn.address:08X}:__vbaChkstk-size")
                effect = None
            else:
                effect = -eax_imm
        elif helper in KNOWN_CLEANUP:
            effect = KNOWN_CLEANUP[helper][0]
        else:
            confidence = "unknown"
            kind = "vtable" if VTABLE_RE.search(insn.operands) else (helper or "direct-or-indirect")
            unknown.add(f"{insn.address:08X}:{kind}")
            effect = None
        eax_imm = None
    elif mnemonic == "mov" and operands.startswith("eax,"):
        eax_imm = parse_int(operands.split(",", 1)[1])
    elif mnemonic in {"xor", "add", "sub", "lea", "pop"} and operands.startswith("eax,"):
        eax_imm = None

    if effect is not None and delta is not None:
        delta += effect
    elif effect is None:
        confidence = "unknown"
    return State(delta, ebp_delta, eax_imm, frozenset(unknown), state.conflict), helper, effect


def find_backedges(blocks: list[dict]) -> set[tuple[int, int]]:
    color = [0] * len(blocks)
    backedges = set()

    def visit(node: int):
        color[node] = 1
        for successor in blocks[node]["successors"]:
            if color[successor] == 1:
                backedges.add((node, successor))
            elif color[successor] == 0:
                visit(successor)
        color[node] = 2

    if blocks:
        visit(0)
    return backedges


def analyze_listing(path: str, iat_map: dict[int, str]) -> tuple[dict, list[dict]]:
    instructions = parse_listing(path)
    blocks, _ = build_cfg(instructions)
    backedges = find_backedges(blocks)
    incoming: dict[int, State] = {0: State()}
    outgoing: dict[int, State] = {}
    block_effects = {}
    block_unknown = {}
    queue = deque([0])
    queued = {0}
    iterations = 0

    while queue:
        block_id = queue.popleft()
        queued.discard(block_id)
        iterations += 1
        if iterations > max(10000, len(blocks) * 100):
            raise RuntimeError(f"CFG dataflow did not converge for {path}")
        state = incoming[block_id]
        start_delta = state.delta
        unknown_in_block = set()
        effect_sum = 0
        effect_known = True
        for insn in blocks[block_id]["instructions"]:
            next_state, helper, effect = apply_instruction(state, insn, iat_map)
            if insn.mnemonic == "call" and next_state.unknown_calls != state.unknown_calls:
                unknown_in_block.update(next_state.unknown_calls - state.unknown_calls)
            if effect is None:
                effect_known = False
            else:
                effect_sum += effect
            state = next_state
        old_out = outgoing.get(block_id)
        outgoing[block_id] = state
        block_effects[block_id] = effect_sum if effect_known else None
        block_unknown[block_id] = sorted(unknown_in_block)
        if old_out == state:
            continue
        for successor in blocks[block_id]["successors"]:
            merged = merge_states(incoming.get(successor), state)
            if incoming.get(successor) != merged:
                incoming[successor] = merged
                if successor not in queued:
                    queue.append(successor)
                    queued.add(successor)

    reachable = set(incoming)
    vtable_calls = []
    helper_counts = Counter()
    unknown_callsites = set()
    for insn in instructions:
        if insn.mnemonic != "call":
            continue
        helper = iat_helper(insn.operands, iat_map)
        if helper:
            helper_counts[helper] += 1
        if VTABLE_RE.search(insn.operands):
            vtable_calls.append(f"{insn.address:08X}")
        if helper not in KNOWN_CLEANUP and helper != "__vbaChkstk" and branch_target(insn) != CHKSTK_THUNK_VA:
            unknown_callsites.add(f"{insn.address:08X}")

    block_output = []
    csv_rows = []
    for block in blocks:
        block_id = block["block_id"]
        in_state = incoming.get(block_id)
        out_state = outgoing.get(block_id)
        backedge_targets = [blocks[target]["start"] for source, target in backedges if source == block_id]
        item = {
            "block_id": block_id,
            "start": f'{block["start"]:08X}',
            "end_exclusive": f'{block["end"]:08X}',
            "instruction_count": len(block["instructions"]),
            "predecessors": block["predecessors"],
            "reachable_predecessor_count": sum(pred in reachable for pred in block["predecessors"]),
            "successors": block["successors"],
            "terminator": block["terminator"],
            "conditional_branch": block["conditional_branch"],
            "unconditional_branch": block["unconditional_branch"],
            "external_branch_targets": block["external_branch_targets"],
            "reachable": block_id in reachable,
            "in_known_delta_bytes": in_state.delta if in_state else None,
            "out_known_delta_bytes": out_state.delta if out_state else None,
            "in_ebp_delta_bytes": in_state.ebp_delta if in_state else None,
            "out_ebp_delta_bytes": out_state.ebp_delta if out_state else None,
            "state_conflict": bool((in_state and in_state.conflict) or (out_state and out_state.conflict)),
            "unknown_calls_on_path": sorted(out_state.unknown_calls) if out_state else [],
            "known_block_effect_bytes": block_effects.get(block_id),
            "unknown_calls_in_block": block_unknown.get(block_id, []),
            "backedge_targets": [f"{x:08X}" for x in backedge_targets],
        }
        block_output.append(item)
        csv_rows.append({
            "procedure_file": Path(path).name,
            "block_id": block_id,
            "start": item["start"],
            "end_exclusive": item["end_exclusive"],
            "instruction_count": item["instruction_count"],
            "predecessor_count": len(item["predecessors"]),
            "successor_count": len(item["successors"]),
            "terminator": item["terminator"],
            "reachable": item["reachable"],
            "in_known_delta_bytes": item["in_known_delta_bytes"],
            "out_known_delta_bytes": item["out_known_delta_bytes"],
            "state_conflict": item["state_conflict"],
            "known_block_effect_bytes": item["known_block_effect_bytes"],
            "unknown_calls_in_block": ";".join(item["unknown_calls_in_block"]),
            "backedge_targets": ";".join(item["backedge_targets"]),
        })

    summary = {
        "procedure_file": Path(path).name,
        "instruction_count": len(instructions),
        "basic_block_count": len(blocks),
        "edge_count": sum(len(x["successors"]) for x in blocks),
        "conditional_branch_blocks": sum(x["conditional_branch"] for x in blocks),
        "unconditional_branch_blocks": sum(x["unconditional_branch"] for x in blocks),
        "join_block_count": sum(sum(pred in reachable for pred in x["predecessors"]) > 1 for x in blocks),
        "loop_backedge_count": len(backedges),
        "reachable_block_count": len(reachable),
        "unreachable_block_count": len(blocks) - len(reachable),
        "stack_state_conflict_block_count": sum(x["state_conflict"] for x in block_output),
        "unknown_callsite_count": len(unknown_callsites),
        "vtable_callsites": vtable_calls,
        "known_helper_call_counts": dict(sorted(helper_counts.items())),
        "blocks": block_output,
    }
    return summary, csv_rows


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--listing", action="append", required=True)
    parser.add_argument("--iat-csv", required=True)
    parser.add_argument("--out-dir", required=True)
    args = parser.parse_args()

    iat_map = read_iat(args.iat_csv)
    procedures = []
    csv_rows = []
    for listing in args.listing:
        summary, rows = analyze_listing(listing, iat_map)
        procedures.append(summary)
        csv_rows.extend(rows)

    found_vtable = {address for procedure in procedures for address in procedure["vtable_callsites"]}
    missing_vtable = sorted(VTABLE_TARGETS - found_vtable)
    if missing_vtable:
        raise SystemExit(f"required AUD-831 vtable callsites missing from CFG inputs: {missing_vtable}")

    output_dir = Path(args.out_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    report = {
        "format": "vb6-cfg-stack-audit-v1",
        "procedure_count": len(procedures),
        "known_helper_cleanup_bytes": {**{name: value[0] for name, value in KNOWN_CLEANUP.items()}, "__vbaChkstk": "EAX-sized"},
        "audited_helper_names": sorted(AUDITED_HELPERS),
        "vtable_callsites_found": sorted(found_vtable),
        "vtable_callsites_missing": missing_vtable,
        "summary": {
            "basic_blocks": sum(x["basic_block_count"] for x in procedures),
            "edges": sum(x["edge_count"] for x in procedures),
            "join_blocks": sum(x["join_block_count"] for x in procedures),
            "loop_backedges": sum(x["loop_backedge_count"] for x in procedures),
            "stack_state_conflict_blocks": sum(x["stack_state_conflict_block_count"] for x in procedures),
            "unknown_callsites": sum(x["unknown_callsite_count"] for x in procedures),
            "unreachable_blocks": sum(x["unreachable_block_count"] for x in procedures),
        },
        "limitations": [
            "ESP values are known-component dataflow only; unknown callee cleanup remains symbolic.",
            "Exception/SEH edges are not inferred from FS:[0] registrations.",
            "Indirect jump targets are not resolved.",
            "A join with differing known deltas is widened to unknown rather than choosing a path.",
            "Loops are analyzed by finite dataflow with conservative widening; this is not dynamic execution.",
        ],
        "procedures": procedures,
    }
    (output_dir / "AUD-835-CFG-STACK-20261231.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    fields = [
        "procedure_file", "block_id", "start", "end_exclusive", "instruction_count",
        "predecessor_count", "successor_count", "terminator", "reachable",
        "in_known_delta_bytes", "out_known_delta_bytes", "state_conflict",
        "known_block_effect_bytes", "unknown_calls_in_block", "backedge_targets",
    ]
    with (output_dir / "AUD-835-CFG-STACK-20261231.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=fields)
        writer.writeheader()
        writer.writerows(csv_rows)
    print(json.dumps(report["summary"], sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
