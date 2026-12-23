#!/usr/bin/env python3
"""Read-only cross-module scan for MSVBVM60 receiver/table addresses."""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import pathlib
import struct
import sys

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "_deps"))
import capstone

RUNTIME_BASE = 0x66000000
RUNTIME_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
RUNTIME_BLOB = "794c35890febf980e4d86402a72bb58d83139110"
SORTEIO_SHA256 = "73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3"
SORTEIO_BLOB = "5019e05de395fb5f3878bb2cc6ec959b7fc03f49"

FUNCTION_TARGETS = {
    "receiver_653AB": 0x660653AB,
    "receiver_68595": 0x66068595,
    "owner_68653": 0x66068653,
    "companion_68685": 0x66068685,
    "adjustor_6873C": 0x6606873C,
    "adjustor_68770": 0x66068770,
    "adjustor_687A4": 0x660687A4,
    "related_68854": 0x66068854,
}


def git_blob_sha(data: bytes) -> str:
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()


def load_pointer_records(csv_path: pathlib.Path):
    with csv_path.open(encoding="utf-8", newline="") as stream:
        rows = list(csv.DictReader(stream))
    bases = {int(row["record_start_va"], 16) for row in rows}
    slots = set()
    for row in rows:
        for i in range(9):
            slots.add(int(row[f"slot_{i}"], 16))
    return rows, bases, slots


def scan_pe(path: pathlib.Path, targets: dict[str, int], record_bases: set[int]):
    data = path.read_bytes()
    if len(data) < 0x40 or data[:2] != b"MZ":
        return {"file": path.name, "is_pe": False, "size": len(data),
                "sha256": hashlib.sha256(data).hexdigest()}
    peoff = struct.unpack_from("<I", data, 0x3C)[0]
    if peoff + 24 > len(data) or data[peoff:peoff + 4] != b"PE\0\0":
        return {"file": path.name, "is_pe": False, "size": len(data),
                "sha256": hashlib.sha256(data).hexdigest()}
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    sections = []
    section_count = struct.unpack_from("<H", data, peoff + 6)[0]
    opt_size = struct.unpack_from("<H", data, peoff + 20)[0]
    image_base = struct.unpack_from("<I", data, peoff + 24 + 28)[0]
    section_start = peoff + 24 + opt_size
    raw_hits = []
    rel_hits = []
    for n in range(section_count):
        off = section_start + n * 40
        name = data[off:off + 8].split(b"\0", 1)[0].decode("ascii", "replace")
        virtual_size, rva, raw_size, raw_off = struct.unpack_from("<IIII", data, off + 8)
        characteristics = struct.unpack_from("<I", data, off + 36)[0]
        if raw_off + raw_size > len(data):
            continue
        raw = data[raw_off:raw_off + raw_size]
        executable = bool(characteristics & 0x20000000)
        sections.append({"name": name, "rva": rva, "raw_size": raw_size,
                         "executable": executable})
        # Exact absolute DWORD references in every PE section.
        wanted = {}
        for label, value in targets.items():
            wanted.setdefault(value, []).append(label)
        for value in record_bases:
            wanted.setdefault(value, []).append(f"record_base_{value:08X}")
        for value, labels in sorted(wanted.items()):
            needle = struct.pack("<I", value)
            pos = 0
            while True:
                hit = raw.find(needle, pos)
                if hit < 0:
                    break
                raw_hits.append({"labels": sorted(labels), "value": f"{value:08X}",
                                 "section": name, "section_va": f"{image_base+rva:08X}",
                                 "site_va": f"{image_base+rva+hit:08X}",
                                 "executable_section": executable})
                pos = hit + 1
        # Validate direct CALL/JMP rel32 references in executable sections.
        if executable:
            for i in range(max(0, len(raw) - 4)):
                if raw[i] not in (0xE8, 0xE9):
                    continue
                site = image_base + rva + i
                dest = (site + 5 + struct.unpack_from("<i", raw, i + 1)[0]) & 0xFFFFFFFF
                labels = sorted(k for k, v in targets.items() if v == dest)
                if not labels:
                    continue
                ins = next(md.disasm(raw[i:i + 5], site, count=1), None)
                valid = bool(ins and ins.size == 5 and ins.mnemonic in ("call", "jmp")
                             and ins.operands and ins.operands[0].type == capstone.x86.X86_OP_IMM
                             and (ins.operands[0].imm & 0xFFFFFFFF) == dest)
                if valid:
                    rel_hits.append({"labels": labels, "site_va": f"{site:08X}",
                                     "target_va": f"{dest:08X}",
                                     "mnemonic": ins.mnemonic.upper(),
                                     "bytes": raw[i:i+5].hex(), "section": name})
    return {
        "file": path.name, "is_pe": True, "size": len(data),
        "sha256": hashlib.sha256(data).hexdigest(), "git_blob_sha1": git_blob_sha(data),
        "image_base": f"{image_base:08X}", "sections": sections,
        "absolute_pointer_hits": raw_hits, "validated_rel32_hits": rel_hits,
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--originals", type=pathlib.Path, default=ROOT / "decompiler/sorteio_original")
    ap.add_argument("--pointer-records", type=pathlib.Path, default=HERE / "receiver-pointer-records.csv")
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()
    if args.out.exists():
        raise SystemExit(f"output directory already exists: {args.out}")
    rows, record_bases, slots = load_pointer_records(args.pointer_records)
    targets = dict(FUNCTION_TARGETS)
    targets.update({f"table_slot_{value:08X}": value for value in slots})
    modules = []
    for path in sorted(args.originals.iterdir()):
        if path.is_file() and path.suffix.lower() in (".exe", ".dll", ".ocx", ".tlb"):
            modules.append(scan_pe(path, targets, record_bases))
    by_name = {m["file"].lower(): m for m in modules}
    runtime = by_name.get("msvbvm60.dll")
    sorteio = by_name.get("sorteio.exe")
    if runtime is None or sorteio is None:
        raise SystemExit("required original MSVBVM60.DLL/Sorteio.exe missing from inventory")
    if runtime["size"] != 1_386_496 or runtime["sha256"] != RUNTIME_SHA256 or runtime["git_blob_sha1"] != RUNTIME_BLOB:
        raise SystemExit("MSVBVM60.DLL custody mismatch")
    if sorteio["size"] != 909_312 or sorteio["sha256"] != SORTEIO_SHA256 or sorteio["git_blob_sha1"] != SORTEIO_BLOB:
        raise SystemExit("Sorteio.exe custody mismatch")
    all_hits = [
        {"module": m["file"], "kind": "absolute_pointer", **hit}
        for m in modules if m.get("is_pe") for hit in m["absolute_pointer_hits"]
    ] + [
        {"module": m["file"], "kind": "validated_rel32", **hit}
        for m in modules if m.get("is_pe") for hit in m["validated_rel32_hits"]
    ]
    args.out.mkdir(parents=True)
    result = {
        "status": "PASS_ALL_ARCHIVED_PE_MODULES_SCANNED",
        "semantic_status": "BOUNDED_STATIC_XREF_SCAN_ONLY_NO_RUNTIME_INSTANCE_IDENTITY",
        "source_runtime": {"size": runtime["size"], "sha256": runtime["sha256"], "git_blob_sha1": runtime["git_blob_sha1"]},
        "source_sorteio": {"size": sorteio["size"], "sha256": sorteio["sha256"], "git_blob_sha1": sorteio["git_blob_sha1"]},
        "pointer_record_count": len(rows), "unique_record_bases": len(record_bases),
        "unique_table_slots": len(slots), "module_count": len(modules),
        "pe_module_count": sum(1 for m in modules if m.get("is_pe")),
        "non_pe_count": sum(1 for m in modules if not m.get("is_pe")),
        "modules": modules, "matches": all_hits,
        "limits": [
            "Searches exact absolute DWORD values across all raw PE sections and validated E8/E9 rel32 targets in executable sections.",
            "Does not resolve computed addresses, relocations applied only at load time, indirect dispatch, or runtime-generated pointers.",
            "Zero matches do not prove absence of cross-module use or disprove receiver identity.",
            "No original EXE, DLL, OCX, or TLB was executed or modified."
        ],
        "receiver_identity_confirmed": False,
    }
    (args.out / "all-module-xref-audit.json").write_text(json.dumps(result, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    with (args.out / "all-module-xref-matches.csv").open("w", newline="", encoding="utf-8") as f:
        fields = ["module", "kind", "labels", "value", "site_va", "target_va", "mnemonic", "bytes", "section", "executable_section"]
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        for hit in all_hits:
            row = {k: hit.get(k, "") for k in fields}
            row["labels"] = ";".join(hit.get("labels", []))
            w.writerow(row)
    print(json.dumps({
        "status": result["status"], "module_count": result["module_count"],
        "pe_module_count": result["pe_module_count"], "non_pe_count": result["non_pe_count"],
        "pointer_record_count": len(rows), "unique_table_slots": len(slots),
        "match_count": len(all_hits),
        "matches_by_module": {m["file"]: len(m.get("absolute_pointer_hits", [])) + len(m.get("validated_rel32_hits", [])) for m in modules if m.get("is_pe")},
        "receiver_identity_confirmed": False,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
