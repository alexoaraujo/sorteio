#!/usr/bin/env python3
"""Structural-only CFG audit for a locally held VB6 disassembly; emits no value payloads."""
import argparse
import hashlib
import json
import pathlib
import re

SOURCE_SIZE = 353_773
SOURCE_SHA256 = "92caed55e8045fa91b78a396617c31eb873f6d4ca52839caf03d56f2942a12be"
FUNCTION_START = 0x00489B40
FUNCTION_END = 0x0048D1E0
COLLECT_GROUPS = {
    "update_B406": [0x0048AA91, 0x0048ACF2, 0x0048AFDC, 0x0048B2DF],
    "update_C233": [0x0048B8BE, 0x0048BB1F, 0x0048BE09, 0x0048C10C],
    "update_CE64": [0x0048C4EF, 0x0048C750, 0x0048CA3A, 0x0048CD3D],
}
UPDATE_CALLS = {
    "update_B406": 0x0048B406,
    "update_C233": 0x0048C233,
    "update_CE64": 0x0048CE64,
}
GATES = {
    0x0048A9C8: {"target": 0x0048B45F, "fallthrough": 0x0048A9CE},
    0x0048B7F5: {"target": 0x0048C28C, "fallthrough": 0x0048B7FB},
    0x0048C426: {"target": 0x0048CEBA, "fallthrough": 0x0048C42C},
}
EXPECTED_OUTCOMES = {
    "update_B406": {"0048A9C8": "fallthrough"},
    "update_C233": {"0048A9C8": "taken", "0048B7F5": "fallthrough"},
    "update_CE64": {"0048A9C8": "taken", "0048B7F5": "taken", "0048C426": "fallthrough"},
}
INSTRUCTION_RE = re.compile(r"^\s*loc_([0-9A-F]{8}):\s+([0-9A-F]+)\s+(.+?)\s*$", re.I)
TARGET_RE = re.compile(r"(?:loc_)?([0-9A-F]{6,8})h?(?:\b|$)", re.I)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def parse_instructions(lines):
    rows = []
    for line_number, line in enumerate(lines, 1):
        match = INSTRUCTION_RE.match(line)
        if not match:
            continue
        rest = match.group(3).strip()
        main, *comment_parts = rest.split(";", 1)
        mnemonic = main.split(None, 1)[0].lower()
        operands = main[len(mnemonic):].strip()
        comment = comment_parts[0].strip() if comment_parts else ""
        rows.append({
            "line": line_number,
            "address": int(match.group(1), 16),
            "size": len(match.group(2)) // 2,
            "mnemonic": mnemonic,
            "operands": operands,
            "comment": comment,
        })
    rows.sort(key=lambda row: row["address"])
    return rows


def build_cfg(rows):
    by_address = {row["address"]: row for row in rows}
    edges = {}
    for row in rows:
        address = row["address"]
        next_address = address + row["size"]
        mnemonic = row["mnemonic"]
        successors = []
        if mnemonic.startswith("ret"):
            pass
        elif mnemonic in ("jmp", "ljmp") or (mnemonic.startswith("j") and len(mnemonic) > 1):
            match = TARGET_RE.search(row["operands"])
            target = int(match.group(1), 16) if match else None
            if target in by_address:
                successors.append(target)
            if mnemonic not in ("jmp", "ljmp") and next_address in by_address:
                successors.append(next_address)
        elif next_address in by_address:
            successors.append(next_address)
        edges[address] = successors
    return by_address, edges


def find_path(edges, start, goal):
    queue = [start]
    previous = {start: None}
    for address in queue:
        if address == goal:
            break
        for successor in edges.get(address, []):
            if successor not in previous:
                previous[successor] = address
                queue.append(successor)
    if goal not in previous:
        return []
    path = []
    address = goal
    while address is not None:
        path.append(address)
        address = previous[address]
    return list(reversed(path))


def reachable(edges, start):
    seen = set()
    pending = [start]
    while pending:
        address = pending.pop()
        if address in seen:
            continue
        seen.add(address)
        pending.extend(edges.get(address, []))
    return seen


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--input", required=True, type=pathlib.Path)
    parser.add_argument("--out", required=True, type=pathlib.Path)
    args = parser.parse_args()
    source = args.input.resolve()
    out = args.out.resolve()
    require(source.is_file(), "local low-level disassembly file exists")
    require(not out.exists(), "fresh output directory")
    raw = source.read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    require(len(raw) == SOURCE_SIZE, "low-level dump byte size")
    require(digest == SOURCE_SHA256, "low-level dump SHA-256")
    lines = raw.decode("utf-8", errors="replace").splitlines()
    instructions = parse_instructions(lines)
    function_rows = [
        row for row in instructions
        if FUNCTION_START <= row["address"] < FUNCTION_END
    ]
    require(function_rows and function_rows[0]["address"] == FUNCTION_START,
            "Proc_8_0_489B40 entry")
    by_address, edges = build_cfg(function_rows)
    reachable_nodes = reachable(edges, FUNCTION_START)

    receiver_handoff = by_address.get(0x00489F65)
    require(receiver_handoff is not None and receiver_handoff["mnemonic"] == "call"
            and "__vbaObjSetAddref" in receiver_handoff["comment"],
            "var_30 to var_19C AddRef handoff")
    handoff_window = [
        by_address[address]
        for address in (0x00489F5A, 0x00489F5D, 0x00489F5E, 0x00489F64, 0x00489F65)
    ]
    require(any("var_30" in row["operands"] for row in handoff_window)
            and any("var_19C" in row["operands"] for row in handoff_window),
            "same COM object reference handoff")

    collect_report = {}
    for group, addresses in COLLECT_GROUPS.items():
        entries = []
        for address in addresses:
            row = by_address.get(address)
            require(row is not None and row["mnemonic"] == "call",
                    f"Collect callsite {address:08X}")
            require(address in reachable_nodes, f"Collect reachable {address:08X}")
            entries.append({"address": f"{address:08X}", "instruction": "CALL", "reachable": True})
        sequence = []
        for first, second in zip(addresses, addresses[1:]):
            next_address = first + by_address[first]["size"]
            sequence.append(bool(find_path(edges, next_address, second)))
        last = addresses[-1]
        update = UPDATE_CALLS[group]
        require(all(sequence), f"sequential Collect chain for {group}")
        require(find_path(edges, last + by_address[last]["size"], update),
                f"last Collect reaches Update {update:08X}")
        update_row = by_address.get(update)
        require(update_row is not None and update_row["mnemonic"] == "call",
                f"Update callsite {update:08X}")
        require(update in reachable_nodes, f"Update reachable {update:08X}")
        collect_report[group] = {
            "collect_calls": entries,
            "sequential_collect_edges": sequence,
            "last_collect_reaches_update": True,
            "update_call": f"{update:08X}",
        }

    cross_group_collect_reachability = {}
    for first_group, first_addresses in COLLECT_GROUPS.items():
        for first_address in first_addresses:
            next_address = first_address + by_address[first_address]["size"]
            for second_group, second_addresses in COLLECT_GROUPS.items():
                if first_group == second_group:
                    continue
                for second_address in second_addresses:
                    cross_group_collect_reachability[
                        f"{first_address:08X}->{second_address:08X}"
                    ] = bool(find_path(edges, next_address, second_address))
    require(not any(cross_group_collect_reachability.values()),
            "Collect paths from different groups are mutually exclusive")

    update_receiver_provenance = []
    for group, update in UPDATE_CALLS.items():
        row = by_address[update]
        require(row["mnemonic"] == "call" and "000000ACh" in row["operands"],
                f"Update vtable slot +AC at {update:08X}")
        prior_rows = [
            by_address[address]
            for address in sorted(by_address)
            if address < update
        ][-4:]
        require(sum(1 for prior in prior_rows if "var_19C" in prior["operands"]) >= 2,
                f"var_19C receiver setup at {update:08X}")
        later_rows = [
            by_address[address]
            for address in sorted(by_address)
            if address > update
        ][:16]
        error_check = next(
            (later for later in later_rows
             if later["mnemonic"] == "call" and "__vbaHresultCheckObj" in later["comment"]),
            None,
        )
        require(error_check is not None, f"HRESULT check after Update {update:08X}")
        update_receiver_provenance.append({
            "path": group,
            "update_call": f"{update:08X}",
            "receiver_variable": "var_19C",
            "vtable_slot": "00AC",
            "hresult_check_call": f"{error_check['address']:08X}",
            "hresult_helper": "__vbaHresultCheckObj",
        })

    update_pair_reachability = {}
    for first_group, first_update in UPDATE_CALLS.items():
        next_address = first_update + by_address[first_update]["size"]
        for second_group, second_update in UPDATE_CALLS.items():
            if first_group == second_group:
                continue
            update_pair_reachability[f"{first_group}->{second_group}"] = bool(
                find_path(edges, next_address, second_update)
            )
    require(not any(update_pair_reachability.values()),
            "three Update calls are mutually exclusive within this function CFG")

    gate_report = {}
    path_report = {}
    for group, update in UPDATE_CALLS.items():
        path = find_path(edges, FUNCTION_START, update)
        require(path, f"entry reaches Update {update:08X}")
        outcomes = {}
        for branch, info in GATES.items():
            if branch in path:
                index = path.index(branch)
                next_node = path[index + 1] if index + 1 < len(path) else None
                outcomes[f"{branch:08X}"] = (
                    "taken" if next_node == info["target"] else
                    "fallthrough" if next_node == info["fallthrough"] else "unclassified"
                )
        require(outcomes == EXPECTED_OUTCOMES[group], f"gate outcomes for {group}")
        path_report[group] = {
            "update_call": f"{update:08X}",
            "shortest_path_instruction_count": len(path),
            "gate_outcomes": outcomes,
        }
    for branch, info in GATES.items():
        row = by_address.get(branch)
        require(row is not None and row["mnemonic"] == "jz", f"gate branch {branch:08X}")
        gate_report[f"{branch:08X}"] = {
            "mnemonic": "JZ",
            "target": f"{info['target']:08X}",
            "fallthrough": f"{info['fallthrough']:08X}",
        }

    report = {
        "status": "PASS_BASSENHAMES_UPDATE_PATH_CFG",
        "semantic_status": "STRUCTURE_ONLY_NO_AUTHORIZATION_VALUES",
        "source": {
            "filename": source.name,
            "size": len(raw),
            "sha256": digest,
            "line_count": len(lines),
            "instruction_line_count": len(instructions),
        },
        "function": {
            "name": "Proc_8_0_489B40",
            "start": f"{FUNCTION_START:08X}",
            "end_exclusive": f"{FUNCTION_END:08X}",
            "instruction_line_count": len(function_rows),
            "reachable_instruction_count": len(reachable_nodes),
            "conditional_and_unconditional_branch_count": sum(
                1 for row in function_rows if row["mnemonic"].startswith("j")
            ),
        },
        "com_receiver_handoff": {
            "source_variable": "var_30",
            "destination_variable": "var_19C",
            "transfer_call": "00489F65",
            "helper": "__vbaObjSetAddref",
            "same_receiver_variable_across_three_update_paths": True,
        },
        "update_receiver_provenance": update_receiver_provenance,
        "collect_and_update_paths": collect_report,
        "collect_call_count": sum(len(group["collect_calls"]) for group in collect_report.values()),
        "update_call_count": len(UPDATE_CALLS),
        "collect_groups_mutually_exclusive": not any(cross_group_collect_reachability.values()),
        "cross_group_collect_reachability": cross_group_collect_reachability,
        "updates_mutually_exclusive": not any(update_pair_reachability.values()),
        "update_call_pair_reachability_after_return": update_pair_reachability,
        "gate_branches": gate_report,
        "entry_to_update_paths": path_report,
        "no_authorization_values_extracted": True,
        "no_variant_payloads_extracted": True,
        "no_credential_generation_or_validation_performed": True,
    }
    out.mkdir(parents=True)
    summary = {
        "status": report["status"],
        "semantic_status": report["semantic_status"],
        "source": report["source"],
        "function": report["function"],
        "collect_call_count": report["collect_call_count"],
        "update_call_count": report["update_call_count"],
        "com_receiver_handoff": report["com_receiver_handoff"],
        "update_receiver_provenance": report["update_receiver_provenance"],
        "collect_groups_mutually_exclusive": report["collect_groups_mutually_exclusive"],
        "updates_mutually_exclusive": report["updates_mutually_exclusive"],
        "gate_branches": report["gate_branches"],
        "entry_to_update_paths": report["entry_to_update_paths"],
        "no_authorization_values_extracted": True,
        "no_variant_payloads_extracted": True,
        "no_credential_generation_or_validation_performed": True,
    }
    (out / "summary.json").write_text(
        json.dumps(summary, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    (out / "bassenhames-update-path-cfg.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print(json.dumps({
        "status": report["status"],
        "function_instruction_line_count": len(function_rows),
        "reachable_instruction_count": len(reachable_nodes),
        "collect_calls": sum(len(item["collect_calls"]) for item in collect_report.values()),
        "update_calls": len(UPDATE_CALLS),
        "updates_mutually_exclusive": True,
        "entry_to_update_paths": path_report,
    }, indent=2))


if __name__ == "__main__":
    main()
