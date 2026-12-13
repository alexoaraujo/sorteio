#!/usr/bin/env python3
"""Validate recovered Meta control x86 instruction boundaries, without executing OCX."""
import argparse
import hashlib
import pathlib
import re
import struct
import subprocess
import tempfile

CASES = (
    ("ctrlPainel", "Bola", 0x1100B230, 0x1100B622, 0x1100B61F),
    ("ctrlPainel", "ZeraPainel", 0x1100B630, 0x1100B7C3, 0x1100B7B9),
    ("ctrlCartela15", "NumerosCartela", 0x1100C730, 0x1100CB30, 0x1100CB27),
    ("ctrlCartela15", "Sorteado", 0x1100CB30, 0x1100D3C0, 0x1100D3B6),
)

def slice_pe(data, start, stop):
    pe = struct.unpack_from("<I", data, 0x3c)[0]
    if data[pe:pe+4] != b"PE\0\0":
        raise ValueError("invalid PE")
    count = struct.unpack_from("<H", data, pe+6)[0]
    opt_size = struct.unpack_from("<H", data, pe+20)[0]
    opt = pe+24
    if struct.unpack_from("<H", data, opt)[0] != 0x10b:
        raise ValueError("not PE32")
    image_base = struct.unpack_from("<I", data, opt+28)[0]
    for i in range(count):
        sec = opt+opt_size+40*i
        _, rva, raw_size, raw = struct.unpack_from("<4I", data, sec+8)
        if image_base+rva <= start < stop <= image_base+rva+raw_size:
            offset = raw + start-image_base-rva
            chunk = data[offset:offset+stop-start]
            if len(chunk) != stop-start:
                raise ValueError("truncated section")
            return chunk
    raise ValueError("range not mapped to raw PE section")

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo", type=pathlib.Path,
                        default=pathlib.Path(__file__).resolve().parents[2])
    parser.add_argument("--output", type=pathlib.Path, required=True)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    failed = False
    for control, method, start, stop, ret in CASES:
        data = (args.repo/"Sorteio"/(control+".ocx")).read_bytes()
        chunk = slice_pe(data, start, stop)
        stem = control+"."+method
        with tempfile.TemporaryDirectory() as td:
            raw = pathlib.Path(td)/"slice.bin"
            raw.write_bytes(chunk)
            result = subprocess.check_output(
                ["objdump", "-D", "-b", "binary", "-m", "i386", "-Mintel",
                 "--insn-width=16", f"--adjust-vma={start:#x}", str(raw)],
                text=True)
        (args.output/(stem+".objdump.txt")).write_text(result, encoding="utf-8")
        actual = [int(x, 16) for x in re.findall(r"^\s*([0-9a-f]+):", result, re.M)
                  if int(x, 16) <= ret]
        dump = (args.repo/"decompiler"/"08_DESASSEMBLY"/(stem+".asm.dump.txt")).read_text(encoding="utf-8")
        expected = [int(x,16) for x in re.findall(r"loc_([0-9a-f]{8}):", dump, re.I)]
        ok = actual == expected
        print(stem, len(actual), "BOUNDARIES_MATCH" if ok else "MISMATCH",
              hashlib.sha256(chunk).hexdigest())
        failed |= not ok
    return int(failed)

if __name__ == "__main__":
    raise SystemExit(main())
