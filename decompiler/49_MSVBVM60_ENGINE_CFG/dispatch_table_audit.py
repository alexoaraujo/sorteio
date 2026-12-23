#!/usr/bin/env python3
"""Byte-locked inventory of all six indexed dispatch tables in MSVBVM60 ENGINE."""
import argparse
import csv
import hashlib
import json
import pathlib
import struct

SOURCE_SIZE = 1_386_496
SOURCE_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
SOURCE_BLOB = "794c35890febf980e4d86402a72bb58d83139110"
BASE = 0x66000000
# Each entry is tied to an actual FF 24 85 absolute indexed-jump instruction.
# Setup bytes establish the index domain immediately before the dispatch.
SPECS = [
    {"table": 0x660FD530, "site": 0x660FD472, "count": 256,
     "setup": bytes.fromhex("33c08a460283c603"),
     "index_contract": "AL loaded from byte [ESI+2] after EAX zeroing; byte domain 0..255"},
    {"table": 0x660FD930, "site": 0x660FD4E0, "count": 256,
     "setup": bytes.fromhex("33c08a0646"),
     "index_contract": "AL loaded from byte [ESI] after EAX zeroing; byte domain 0..255"},
    {"table": 0x660FDD30, "site": 0x660FD4EC, "count": 256,
     "setup": bytes.fromhex("33c08a0646"),
     "index_contract": "AL loaded from byte [ESI] after EAX zeroing; byte domain 0..255"},
    {"table": 0x660FE130, "site": 0x660FD4F8, "count": 256,
     "setup": bytes.fromhex("33c08a0646"),
     "index_contract": "AL loaded from byte [ESI] after EAX zeroing; byte domain 0..255"},
    {"table": 0x660FE530, "site": 0x660FD504, "count": 256,
     "setup": bytes.fromhex("33c08a0646"),
     "index_contract": "AL loaded from byte [ESI] after EAX zeroing; byte domain 0..255"},
    {"table": 0x660FE930, "site": 0x6610394C, "count": 71,
     "setup": bytes.fromhex("33c08a064683f84677ef"),
     "index_contract": "AL loaded from byte [ESI]; CMP EAX,46h / JA default; accepted indices 0..70"},
]


def parse_sections(data):
    pe = struct.unpack_from("<I", data, 0x3C)[0]
    if data[pe:pe + 4] != b"PE\0\0":
        raise ValueError("invalid PE signature")
    count = struct.unpack_from("<H", data, pe + 6)[0]
    opt_size = struct.unpack_from("<H", data, pe + 20)[0]
    start = pe + 24 + opt_size
    sections = []
    for i in range(count):
        off = start + i * 40
        name = data[off:off + 8].split(b"\0", 1)[0].decode("ascii", "replace")
        virtual_size, rva, raw_size, raw_off = struct.unpack_from("<IIII", data, off + 8)
        flags = struct.unpack_from("<I", data, off + 36)[0]
        sections.append({"name": name, "rva": rva, "virtual_size": virtual_size,
                         "raw_size": raw_size, "raw_offset": raw_off,
                         "executable": bool(flags & 0x20000000)})
    return sections


def mapped_offset(va, size, sections):
    rva = va - BASE
    for sec in sections:
        if sec["rva"] <= rva and rva + size <= sec["rva"] + sec["raw_size"]:
            return sec["raw_offset"] + rva - sec["rva"], sec
    raise ValueError(f"unmapped VA range {va:08X}+{size:X}")


def executable_va(va, sections):
    rva = va - BASE
    return any(s["executable"] and s["rva"] <= rva < s["rva"] + s["raw_size"] for s in sections)


def run(dll, out):
    data = pathlib.Path(dll).read_bytes()
    sha = hashlib.sha256(data).hexdigest()
    blob = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    assert len(data) == SOURCE_SIZE, f"DLL size mismatch: {len(data)}"
    assert sha == SOURCE_SHA256, f"DLL SHA-256 mismatch: {sha}"
    assert blob == SOURCE_BLOB, f"DLL Git blob mismatch: {blob}"
    sections = parse_sections(data)
    rows, summaries = [], []
    for spec in SPECS:
        site = spec["site"]
        insn = b"\xff\x24\x85" + struct.pack("<I", spec["table"])
        site_off, site_sec = mapped_offset(site, len(insn), sections)
        assert site_sec["executable"], f"dispatch site not executable: {site:08X}"
        assert data[site_off:site_off + len(insn)] == insn, f"dispatch instruction mismatch at {site:08X}"
        setup = spec["setup"]
        setup_off, _ = mapped_offset(site - len(setup), len(setup), sections)
        assert data[setup_off:setup_off + len(setup)] == setup, f"index setup mismatch at {site:08X}"
        table_size = spec["count"] * 4
        table_off, table_sec = mapped_offset(spec["table"], table_size, sections)
        assert table_sec["executable"], f"table bytes not in executable section: {spec['table']:08X}"
        targets = list(struct.unpack_from(f"<{spec['count']}I", data, table_off))
        invalid = [v for v in targets if not executable_va(v, sections)]
        assert not invalid, f"non-executable dispatch targets at {spec['table']:08X}: {invalid[:5]}"
        unique = len(set(targets))
        assert spec["table"] + table_size <= spec["table"] + 0x400, "table exceeds 0x400-byte slot"
        summaries.append({
            "table_va": f"{spec['table']:08X}", "dispatch_site": f"{site:08X}",
            "dispatch_instruction_hex": insn.hex(), "index_setup_hex": setup.hex(),
            "entry_count": spec["count"], "table_bytes": table_size,
            "index_contract": spec["index_contract"], "section": table_sec["name"],
            "unique_target_count": unique, "duplicate_entry_count": spec["count"] - unique,
            "all_targets_executable": True,
            "targets": [f"{v:08X}" for v in targets],
        })
        for index, target in enumerate(targets):
            rows.append({"table_va": f"{spec['table']:08X}", "dispatch_site": f"{site:08X}",
                         "index": index, "target": f"{target:08X}"})
    assert len({s["table_va"] for s in summaries}) == 6
    assert summaries[0]["entry_count"] == 256 and summaries[0]["unique_target_count"] == 252
    assert summaries[-1]["entry_count"] == 71
    out = pathlib.Path(out)
    out.mkdir(parents=True, exist_ok=True)
    report = {"status": "PASS_STATIC_SIX_DISPATCH_TABLES", "source": {
        "size": len(data), "sha256": sha, "git_blob_sha1": blob, "image_base": f"{BASE:08X}"},
        "table_count": len(summaries), "total_entries": len(rows), "tables": summaries}
    (out / "dispatch-table-audit.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    with (out / "dispatch-table-entries.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=["table_va", "dispatch_site", "index", "target"])
        w.writeheader(); w.writerows(rows)
    print(json.dumps({"status": report["status"], "table_count": len(summaries),
                      "total_entries": len(rows), "tables": [
        {k: s[k] for k in ("table_va", "dispatch_site", "entry_count", "unique_target_count", "duplicate_entry_count", "all_targets_executable")}
        for s in summaries]}, indent=2))


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--dll", default="decompiler/sorteio_original/MSVBVM60.DLL")
    ap.add_argument("--out", required=True)
    args = ap.parse_args()
    run(args.dll, args.out)
