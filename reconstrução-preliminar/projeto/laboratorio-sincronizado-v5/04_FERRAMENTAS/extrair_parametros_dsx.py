#!/usr/bin/env python3
"""Read-only DSX parameter-record candidate extractor for the recovered designer.

No COM/provider, connection-string printing or binary execution. Requires the
command-offset CSV from the previous static pass; schema is specific to this DSX.
"""
import argparse
import collections
import csv
import hashlib
import pathlib
import re
import struct

def read_u32(data, off):
    return struct.unpack_from("<I", data, off)[0]

def extract(data, commands):
    rows = []
    marker = bytes.fromhex("54 71 5c 01")
    pos = 0
    while True:
        i = data.find(marker, pos)
        if i < 0:
            break
        pos = i + 1
        start = i - 20
        name_at = start + 48
        if start < 0 or name_at > len(data):
            continue
        direction = read_u32(data, start)
        size = read_u32(data, start + 8)
        typ = read_u32(data, start + 12)
        length = read_u32(data, name_at - 8)
        if (direction not in (1, 2, 3, 4) or length < 2 or length > 256
                or length % 2 or name_at + length > len(data)
                or any(data[i+4:i+20])):
            continue
        try:
            name = data[name_at:name_at+length].decode("utf-16le")
        except UnicodeDecodeError:
            continue
        if not re.fullmatch(r"[!@A-Za-z_][A-Za-z_0-9]*", name):
            continue
        enclosing = [c for c in commands if c[0] < start]
        if not enclosing:
            continue
        rows.append((enclosing[-1][1], name, direction, size, typ,
                     read_u32(data, start+4), read_u32(data, start+16),
                     start, name_at, length))
    return rows

def main():
    root = pathlib.Path(__file__).resolve().parents[1]
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dsx", type=pathlib.Path,
                        default=root.parent / "02_CODIGO_RECUPERADO/envJogoBingo.dsx")
    parser.add_argument("--commands", type=pathlib.Path,
                        default=root / "03_CONTRATOS/DSX_COMANDOS_XREF_CANDIDATOS.csv")
    parser.add_argument("--output", type=pathlib.Path, required=True)
    args = parser.parse_args()
    data = args.dsx.read_bytes()
    blob = hashlib.sha1(f"blob {len(data)}\0".encode() + data).hexdigest()
    with args.commands.open(encoding="utf-8", newline="") as f:
        commands = sorted((int(r["dsx_name_utf16_raw_offsets"].split(";")[0], 16),
                           r["command_name"]) for r in csv.DictReader(f))
    rows = extract(data, commands)
    with args.output.open("w", encoding="utf-8", newline="") as f:
        out = csv.writer(f, quoting=csv.QUOTE_ALL)
        out.writerow(["command", "name", "direction_candidate", "raw_size",
                      "type_candidate", "raw_word_at_4", "raw_word_at_16",
                      "record_offset", "name_offset", "name_bytes", "blob"])
        out.writerows((*r, blob) for r in rows)
    print(f"commands={len(commands)} candidate_records={len(rows)} blob={blob}")
    print(dict(collections.Counter(r[0] for r in rows)))

if __name__ == "__main__":
    main()
