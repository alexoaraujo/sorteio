#!/usr/bin/env python3
"""Read-only string triage for the legacy VB6 installer binaries.

This does not execute the binaries or interpret SETUP.LST actions. It extracts
printable ASCII and UTF-16LE runs and reports matches relevant to registry
provisioning of META.INI/BINGO/Cliente.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
TARGETS = (
    ROOT / "decompiler/sorteio_original/SETUP1.EXE",
    ROOT / "decompiler/sorteio_original/ST6UNST.EXE",
)
PATTERN = re.compile(
    r"META|BINGO|Cliente|SaveSetting|GetSetting|Registry|Software|"
    r"CurrentVersion|\.INI|LOTO|LOTOMANIA|RegWrite|Profile|"
    r"HKCU|HKEY_CURRENT_USER",
    re.IGNORECASE,
)


def runs(data: bytes, width: int, minimum: int = 4):
    found = []
    start = 0
    chars = []

    def flush():
        if len(chars) >= minimum:
            found.append({
                "offset": f"0x{start:x}",
                "encoding": "ascii" if width == 1 else "utf-16le-ascii",
                "text": "".join(chars),
            })

    i = 0
    while i + width <= len(data):
        value = data[i] if width == 1 else data[i] | (data[i + 1] << 8)
        if 32 <= value <= 126:
            if not chars:
                start = i
            chars.append(chr(value))
        else:
            flush()
            chars = []
        i += width
    flush()
    return found


def inspect(path: Path):
    data = path.read_bytes()
    all_strings = runs(data, 1) + runs(data, 2)
    matches = [item for item in all_strings if PATTERN.search(item["text"])]
    return {
        "path": path.relative_to(ROOT).as_posix(),
        "size_bytes": len(data),
        "sha256": hashlib.sha256(data).hexdigest(),
        "strings_scanned": len(all_strings),
        "target_matches": matches,
        "contains_meta_ini": any("META.INI" in x["text"].upper() for x in all_strings),
        "contains_bingo": any("BINGO" in x["text"].upper() for x in all_strings),
        "contains_cliente": any("CLIENTE" in x["text"].upper() for x in all_strings),
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=Path)
    args = parser.parse_args()
    result = {
        "method": "static printable ASCII and UTF-16LE string extraction",
        "executed_binaries": False,
        "interpreted_setup_lst": False,
        "binaries": [inspect(path) for path in TARGETS],
        "limitations": [
            "does not recover external SETUP.LST or custom installation scripts",
            "does not detect compressed/encrypted resources or dynamically assembled strings",
            "absence of a string is not proof that no registry write occurs",
        ],
    }
    rendered = json.dumps(result, indent=2, ensure_ascii=False) + "\n"
    if args.out:
        args.out.parent.mkdir(parents=True, exist_ok=True)
        args.out.write_text(rendered, encoding="utf-8")
    else:
        print(rendered, end="")


if __name__ == "__main__":
    main()
