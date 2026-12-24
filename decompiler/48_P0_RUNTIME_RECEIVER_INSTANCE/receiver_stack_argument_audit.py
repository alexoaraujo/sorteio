#!/usr/bin/env python3
"""Verify stack-argument provenance for MSVBVM60 internal entry 6605B67C."""
import argparse
import hashlib
import json
import pathlib
import struct

SIZE = 1_386_496
SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
BLOB = "794c35890febf980e4d86402a72bb58d83139110"
BASE = 0x66000000


def parse_sections(data):
    pe = struct.unpack_from("<I", data, 0x3C)[0]
    assert data[pe:pe + 4] == b"PE\0\0"
    count = struct.unpack_from("<H", data, pe + 6)[0]
    opt_size = struct.unpack_from("<H", data, pe + 20)[0]
    start = pe + 24 + opt_size
    sections = []
    for i in range(count):
        off = start + i * 40
        name = data[off:off + 8].split(b"\0", 1)[0].decode("ascii", "replace")
        _, rva, raw_size, raw_off = struct.unpack_from("<IIII", data, off + 8)
        flags = struct.unpack_from("<I", data, off + 36)[0]
        sections.append({"name": name, "rva": rva, "raw_size": raw_size,
                         "raw_off": raw_off, "executable": bool(flags & 0x20000000)})
    return sections


def offset(va, size, sections):
    rva = va - BASE
    for s in sections:
        if s["rva"] <= rva and rva + size <= s["rva"] + s["raw_size"]:
            return s["raw_off"] + rva - s["rva"], s
    raise AssertionError(f"unmapped VA {va:08X}+{size:X}")


def require_bytes(data, sections, va, expected_hex):
    expected = bytes.fromhex(expected_hex)
    off, sec = offset(va, len(expected), sections)
    actual = data[off:off + len(expected)]
    assert actual == expected, f"byte mismatch at {va:08X}: {actual.hex()} != {expected.hex()}"
    return {"va": f"{va:08X}", "bytes": actual.hex(), "section": sec["name"]}


def call_target(data, sections, site):
    off, sec = offset(site, 5, sections)
    raw = data[off:off + 5]
    assert raw[0] == 0xE8, f"not a relative CALL at {site:08X}"
    return (site + 5 + struct.unpack_from("<i", raw, 1)[0]) & 0xFFFFFFFF


def scan_e8_targets(data, sections, target):
    hits = []
    for s in sections:
        if not s["executable"]:
            continue
        raw = data[s["raw_off"]:s["raw_off"] + s["raw_size"]]
        for i in range(max(0, len(raw) - 4)):
            if raw[i] == 0xE8:
                site = BASE + s["rva"] + i
                dest = (site + 5 + struct.unpack_from("<i", raw, i + 1)[0]) & 0xFFFFFFFF
                if dest == target:
                    hits.append(f"{site:08X}")
    return sorted(hits)


def run(dll, out):
    data = pathlib.Path(dll).read_bytes()
    blob = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    sha = hashlib.sha256(data).hexdigest()
    assert len(data) == SIZE and sha == SHA256 and blob == BLOB
    sections = parse_sections(data)

    target_entry = 0x6605B67C
    target_load = 0x6605B680
    middle_entry = 0x66059C7D
    middle_arg_load = 0x66059C80
    middle_push = 0x66059D0F
    middle_call = 0x66059D10

    target_evidence = [
        require_bytes(data, sections, target_entry, "53 55 56 57"),
        require_bytes(data, sections, target_load, "8B 7C 24 14"),
    ]
    middle_evidence = [
        require_bytes(data, sections, middle_entry, "53 55 56 8B 74 24 10 57"),
        require_bytes(data, sections, middle_push, "56"),
        require_bytes(data, sections, middle_call, "E8 67 19 00 00"),
    ]
    assert call_target(data, sections, middle_call) == target_entry

    # Three confirmed direct incoming callsites to 66059C7D.
    incoming = [
        {"site": 0x66034B6A, "owner_entry": 0x66034B3A,
         "owner_arg1_source": "[EBP+8] loaded into EAX at 66034B3D; EAX pushed at 66034B69",
         "second_argument": "EDI pushed at 66034B68"},
        {"site": 0x6605B4CC, "owner_entry": 0x6605B37D,
         "owner_arg1_source": "[EBP+8] loaded into ESI at 6605B384; ESI pushed at 6605B4CB",
         "second_argument": "[EBP+0Ch] pushed at 6605B4C8"},
        {"site": 0x660653D3, "owner_entry": 0x660653AB,
         "owner_arg1_source": "ECX receiver value pushed at 660653D2",
         "second_argument": "immediate zero pushed at 660653D0"},
    ]
    checks = [
        (0x66034B3A, "55 8B EC"), (0x66034B3D, "8B 45 08"),
        (0x66034B68, "57 50 E8 0E 51 02 00"),
        (0x6605B37D, "55 8B EC"), (0x6605B384, "8B 75 08"),
        (0x6605B4C8, "FF 75 0C 56 E8 AC E7 FF FF"),
        (0x660653AB, "FF 49 08 56 8B 71 08"),
        (0x660653D0, "6A 00 51 E8 A5 48 FF FF"),
    ]
    incoming_evidence = []
    for site, hx in checks:
        incoming_evidence.append(require_bytes(data, sections, site, hx))
    for item in incoming:
        assert call_target(data, sections, item["site"]) == middle_entry
        item["site"] = f"{item['site']:08X}"
        item["owner_entry"] = f"{item['owner_entry']:08X}"

    refs_middle = scan_e8_targets(data, sections, middle_entry)
    refs_target = scan_e8_targets(data, sections, target_entry)
    assert refs_middle == ["66034B6A", "6605B4CC", "660653D3"], refs_middle
    assert refs_target == ["66059D10"], refs_target

    report = {
        "status": "PASS_STATIC_6605B680_STACK_ARGUMENT_PROVENANCE",
        "source": {"size": len(data), "sha256": sha, "git_blob_sha1": blob},
        "target": {
            "function_entry": f"{target_entry:08X}",
            "interior_instruction": f"{target_load:08X}",
            "entry_prologue": target_evidence[0],
            "argument_load": target_evidence[1],
            "stack_mapping": "Four 32-bit pushes move ESP by 10h. Therefore [ESP+14h] at 6605B680 equals [ESP+4] at entry 6605B67C: the first stack argument, not the fifth argument.",
            "direct_call_xrefs": refs_target,
        },
        "immediate_caller": {
            "function_entry": f"{middle_entry:08X}",
            "argument_load": "At 66059C80, after three pushes, ESI=[ESP+10h]=the caller's first stack argument [entry ESP+4].",
            "callsite_push_and_call": [middle_evidence[1], middle_evidence[2]],
            "direct_call_xrefs": refs_middle,
            "incoming_callers": incoming,
        },
        "incoming_callsite_byte_evidence": incoming_evidence,
        "conclusion": "6605B680 is not a function entry. The entry is 6605B67C; its [ESP+14h] load reads argument 1. The sole direct caller at 66059D10 pushes ESI, and ESI is the first argument received by 66059C7D. That argument is supplied through three observed caller paths: [EBP+8] from 66034B3A, [EBP+8] via ESI from 6605B37D, or ECX from 660653AB.",
        "limits": [
            "This is static stack and direct-call provenance; it does not name the internal helper or assign COM class/vtable semantics.",
            "The third incoming path is an ECX-based receiver path; tracing that ECX to its external roots remains subject to the separate 660653AB caller audit.",
            "Raw E8 scans are bounded byte-pattern xrefs; verified callsite instructions are separately byte-locked above.",
        ],
    }
    out = pathlib.Path(out); out.mkdir(parents=True, exist_ok=True)
    (out / "stack-argument-provenance.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"status": report["status"], "target_entry": report["target"]["function_entry"],
                      "load": report["target"]["interior_instruction"],
                      "target_direct_call_xrefs": refs_target,
                      "middle_direct_call_xrefs": refs_middle,
                      "incoming_caller_count": len(incoming)}, indent=2))


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--dll", default="decompiler/sorteio_original/MSVBVM60.DLL")
    ap.add_argument("--out", required=True)
    args = ap.parse_args()
    run(args.dll, args.out)
