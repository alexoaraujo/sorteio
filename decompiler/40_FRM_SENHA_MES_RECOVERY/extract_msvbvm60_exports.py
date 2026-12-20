#!/usr/bin/env python3
"""Read the PE export directory of the pinned VB6 runtime without loading it."""
from __future__ import annotations
import argparse
import csv
import hashlib
import struct
from pathlib import Path

EXPECTED_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
TARGET_ORDINALS = [519, 527, 528, 534, 545, 546, 553, 560, 581, 595, 601, 605, 607, 608, 617, 619, 632, 648, 681, 685, 689, 711]

def u16(b, o): return struct.unpack_from("<H", b, o)[0]
def u32(b, o): return struct.unpack_from("<I", b, o)[0]

def parse_exports(data: bytes):
    if data[:2] != b"MZ":
        raise ValueError("DOS MZ signature missing")
    pe = u32(data, 0x3C)
    if data[pe:pe+4] != b"PE\0\0":
        raise ValueError("PE signature missing")
    coff = pe + 4
    section_count = u16(data, coff + 2)
    opt_size = u16(data, coff + 16)
    opt = coff + 20
    magic = u16(data, opt)
    if magic != 0x10B:
        raise ValueError(f"expected PE32 optional header, got 0x{magic:04X}")
    image_base = u32(data, opt + 28)
    dd = opt + 96
    export_rva, export_size = u32(data, dd), u32(data, dd + 4)
    if not export_rva or not export_size:
        raise ValueError("PE export directory missing")
    sec_off = opt + opt_size
    sections = []
    for i in range(section_count):
        s = sec_off + i * 40
        vsize, va, raw_size, raw_ptr = u32(data, s+8), u32(data, s+12), u32(data, s+16), u32(data, s+20)
        sections.append((va, max(vsize, raw_size), raw_ptr, raw_size))
    def off(rva):
        for va, span, raw, raw_size in sections:
            if va <= rva < va + span:
                delta = rva - va
                if delta >= raw_size:
                    raise ValueError(f"RVA 0x{rva:X} has no raw bytes")
                return raw + delta
        raise ValueError(f"unmapped RVA 0x{rva:X}")
    def cstr(rva):
        p = off(rva)
        end = data.find(b"\0", p)
        if end < 0: raise ValueError("unterminated export name")
        return data[p:end].decode("ascii", "replace")
    e = off(export_rva)
    base = u32(data, e+16)
    nfunc, nname = u32(data, e+20), u32(data, e+24)
    funcs, names, ords = u32(data, e+28), u32(data, e+32), u32(data, e+36)
    name_by_index = {}
    for j in range(nname):
        nrva = u32(data, off(names) + j*4)
        idx = u16(data, off(ords) + j*2)
        name_by_index.setdefault(idx, []).append(cstr(nrva))
    rows = []
    for i in range(nfunc):
        frva = u32(data, off(funcs) + i*4)
        if not frva:
            continue
        ordinal = base + i
        names_for = name_by_index.get(i, [])
        rows.append((ordinal, ";".join(names_for), frva, "named" if names_for else "ordinal-only"))
    return image_base, rows

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("dll", type=Path)
    ap.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    data = args.dll.read_bytes()
    digest = hashlib.sha256(data).hexdigest()
    if digest != EXPECTED_SHA256:
        raise SystemExit(f"FAIL: DLL SHA-256 mismatch: {digest}")
    image_base, rows = parse_exports(data)
    by_ord = {r[0]: r for r in rows}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, delimiter="\t")
        w.writerow(["ordinal", "export_name", "function_rva", "kind"])
        w.writerows(rows)
    print(f"PE SHA-256: {digest}")
    print(f"ImageBase: 0x{image_base:08X}; export entries: {len(rows)}")
    missing = []
    for ordinal in TARGET_ORDINALS:
        row = by_ord.get(ordinal)
        if row:
            print(f"{ordinal}\t{row[1] or '[ordinal-only]'}\t0x{row[2]:08X}\t{row[3]}")
        else:
            print(f"{ordinal}\t[NOT PRESENT]")
            missing.append(ordinal)
    if missing:
        raise SystemExit(f"FAIL: target ordinals absent from DLL export table: {missing}")
    print(f"PASS: all {len(TARGET_ORDINALS)} target ordinals are present")
if __name__ == "__main__":
    main()
