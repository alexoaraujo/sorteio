#!/usr/bin/env python3
"""Parse PE export directories from raw bytes; never loads or executes the image."""
from __future__ import annotations
import argparse
import hashlib
import json
import struct
from pathlib import Path


class PEFormatError(ValueError):
    pass


def parse_exports(data: bytes) -> dict:
    if len(data) < 0x40 or data[:2] != b"MZ":
        raise PEFormatError("missing DOS MZ header")
    pe = struct.unpack_from("<I", data, 0x3C)[0]
    if pe + 24 > len(data) or data[pe:pe + 4] != b"PE\0\0":
        raise PEFormatError("invalid PE signature or truncated COFF header")
    machine, nsec, _, _, _, opt_size, _ = struct.unpack_from("<HHIIIHH", data, pe + 4)
    opt = pe + 24
    if opt + opt_size > len(data):
        raise PEFormatError("truncated optional header")
    magic = struct.unpack_from("<H", data, opt)[0]
    if magic == 0x10B:
        is64 = False
        image_base = struct.unpack_from("<I", data, opt + 28)[0]
        dd_off = opt + 96
    elif magic == 0x20B:
        is64 = True
        image_base = struct.unpack_from("<Q", data, opt + 24)[0]
        dd_off = opt + 112
    else:
        raise PEFormatError(f"unsupported optional-header magic 0x{magic:04X}")
    if dd_off + 8 > opt + opt_size:
        raise PEFormatError("optional header lacks export data directory")
    export_rva, export_size = struct.unpack_from("<II", data, dd_off)
    sec_off = opt + opt_size
    if sec_off + nsec * 40 > len(data):
        raise PEFormatError("truncated section table")
    sections = []
    for i in range(nsec):
        o = sec_off + i * 40
        name = data[o:o + 8].split(b"\0", 1)[0].decode("ascii", "replace")
        virtual_size, va, raw_size, raw = struct.unpack_from("<IIII", data, o + 8)
        sections.append({"name": name, "va": va, "virtual_size": virtual_size,
                         "raw": raw, "raw_size": raw_size})

    def offset(rva: int, size: int = 1) -> int:
        if rva <= 0 or size < 0:
            raise PEFormatError(f"invalid RVA/size: 0x{rva:X}/{size}")
        for sec in sections:
            span = max(sec["virtual_size"], sec["raw_size"])
            if sec["va"] <= rva and rva + size <= sec["va"] + span:
                pos = sec["raw"] + rva - sec["va"]
                if pos < 0 or pos + size > len(data):
                    raise PEFormatError("RVA maps beyond file data")
                if rva - sec["va"] + size > sec["raw_size"]:
                    raise PEFormatError("RVA range is not backed by raw section data")
                return pos
        raise PEFormatError(f"RVA 0x{rva:X} is not backed by file data")

    def cstring(rva: int) -> str:
        pos = offset(rva)
        end = data.find(b"\0", pos)
        if end < 0:
            raise PEFormatError("unterminated export string")
        return data[pos:end].decode("ascii", "replace")

    exports = []
    if export_rva:
        if export_size < 40:
            raise PEFormatError("export directory is smaller than IMAGE_EXPORT_DIRECTORY")
        e = offset(export_rva, 40)
        (characteristics, timestamp, major, minor, module_name_rva, ordinal_base,
         number_functions, number_names, functions_rva, names_rva,
         ordinals_rva) = struct.unpack_from("<IIHHIIIIIII", data, e)
        if number_functions > 1_000_000 or number_names > number_functions:
            raise PEFormatError("implausible export table counts")
        functions_off = offset(functions_rva, number_functions * 4) if number_functions else 0
        names_off = offset(names_rva, number_names * 4) if number_names else 0
        ordinals_off = offset(ordinals_rva, number_names * 2) if number_names else 0
        for i in range(number_names):
            name_rva = struct.unpack_from("<I", data, names_off + i * 4)[0]
            index = struct.unpack_from("<H", data, ordinals_off + i * 2)[0]
            if index >= number_functions:
                raise PEFormatError("export name ordinal index exceeds function table")
            function_rva = struct.unpack_from("<I", data, functions_off + index * 4)[0]
            forwarder = None
            if export_rva <= function_rva < export_rva + export_size:
                forwarder = cstring(function_rva)
            exports.append({
                "name": cstring(name_rva),
                "ordinal": ordinal_base + index,
                "function_index": index,
                "function_rva": function_rva,
                "function_va": image_base + function_rva,
                "forwarder": forwarder,
            })
    return {
        "format": "pe-export-inventory",
        "machine": machine,
        "pe_bits": 64 if is64 else 32,
        "image_base": image_base,
        "section_count": nsec,
        "export_directory_rva": export_rva,
        "export_directory_size": export_size,
        "exports": exports,
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("binary", type=Path)
    ap.add_argument("--out", type=Path)
    ap.add_argument("--lookup", action="append", default=[], help="export name (repeatable)")
    a = ap.parse_args()
    data = a.binary.read_bytes()
    result = parse_exports(data)
    result["input"] = {"path": str(a.binary), "size": len(data),
                       "sha256": hashlib.sha256(data).hexdigest()}
    if a.lookup:
        wanted = set(a.lookup)
        result["lookup"] = [x for x in result["exports"] if x["name"] in wanted]
        found = {x["name"] for x in result["lookup"]}
        result["lookup_missing"] = sorted(wanted - found)
    payload = json.dumps(result, ensure_ascii=False, indent=2) + "\n"
    if a.out:
        a.out.write_text(payload, encoding="utf-8")
    else:
        print(payload, end="")


if __name__ == "__main__":
    main()
