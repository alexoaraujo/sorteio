#!/usr/bin/env python3
"""Offline PE32 disassembly and published-map validation. Never runs the PE."""
import argparse
import csv
import hashlib
import json
import pathlib
import re
import shutil
import struct
import subprocess

EXPECTED = "73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3"


def text_section(data):
    pe = struct.unpack_from("<I", data, 0x3c)[0]
    if data[:2] != b"MZ" or data[pe:pe+4] != b"PE\0\0":
        raise ValueError("not PE")
    machine, count = struct.unpack_from("<HH", data, pe + 4)
    opt_size = struct.unpack_from("<H", data, pe + 20)[0]
    opt = pe + 24
    if machine != 0x14c or struct.unpack_from("<H", data, opt)[0] != 0x10b:
        raise ValueError("expected PE32 x86")
    base = struct.unpack_from("<I", data, opt + 28)[0]
    for i in range(count):
        pos = opt + opt_size + 40 * i
        name = data[pos:pos+8].rstrip(b"\0")
        if name == b".text":
            _, rva, raw_size, raw = struct.unpack_from("<IIII", data, pos+8)
            if raw + raw_size > len(data):
                raise ValueError("truncated section")
            return base + rva, raw, raw_size
    raise ValueError("no .text")


def run_objdump(tool, args, output):
    with output.open("wb") as stream:
        subprocess.run([tool, *args], stdout=stream, check=True)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exe", type=pathlib.Path, default=pathlib.Path("decompiler/sorteio_original/Sorteio.exe"))
    ap.add_argument("--output", type=pathlib.Path, required=True)
    ap.add_argument("--objdump", default="objdump")
    args = ap.parse_args()
    data = args.exe.read_bytes()
    sha = hashlib.sha256(data).hexdigest()
    if sha != EXPECTED:
        raise SystemExit("SHA-256 differs: " + sha)
    start, raw, size = text_section(data)
    root = pathlib.Path(__file__).resolve().parents[1]
    args.output.mkdir(parents=True, exist_ok=True)
    tool = shutil.which(args.objdump)
    if not tool:
        raise SystemExit("GNU objdump required")
    run_objdump(tool, ["-x", str(args.exe)], args.output / "PE_HEADERS.txt")
    run_objdump(tool, ["-D", "-Mintel", "-j", ".text", "--insn-width=16", str(args.exe)],
                args.output / "TEXT_LINEAR.asm")
    procedures = []
    for path in sorted((root / "00_INVENTARIO").glob("PROCEDIMENTOS_*.csv")):
        with path.open(newline="", encoding="utf-8") as stream:
            procedures.extend(csv.DictReader(stream))
    out = args.output / "procedures"
    out.mkdir(exist_ok=True)
    for p in procedures:
        a = int(p["entry_va"], 16)
        z = int(p["next_known_entry_exclusive"], 16)
        # Bound is the next known symbol, not proof of the function's exact end.
        run_objdump(tool, ["-D", "-Mintel", "-j", ".text", "--insn-width=16",
                          f"--start-address={a:#x}", f"--stop-address={z:#x}",
                          str(args.exe)], out / f"{a:08X}.asm")
    mapped = matched = 0
    mismatches = []
    for path in sorted((root / "01_DESMONTAGEM").glob("PE_MAP_*.txt")):
        for line in path.read_text(encoding="utf-8").splitlines():
            if not line or line.startswith("#"):
                continue
            fields = line.split()
            va, expected = int(fields[0], 16), bytes.fromhex(fields[1])
            offset = raw + va - start
            mapped += 1
            if start <= va and va + len(expected) <= start + size and data[offset:offset+len(expected)] == expected:
                matched += 1
            else:
                mismatches.append(f"{path.name}:{fields[0]}")
    result = {"sha256": sha, "procedures": len(procedures), "map_rows": mapped,
              "byte_matches": matched, "mismatches": mismatches,
              "warning": "Linear sweep includes data; map spans are not independent instruction lengths."}
    (args.output / "validation.json").write_text(json.dumps(result, indent=2), encoding="utf-8")
    print(json.dumps(result, indent=2))
    if mismatches:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
