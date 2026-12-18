#!/usr/bin/env python3
"""Static extraction of RT_STRING resources from the pinned VB6 runtime DLL."""
from __future__ import annotations
import hashlib
import json
import pathlib
import struct
import sys
import pefile

EXPECTED = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
TARGET_ID = 0x10D

def main() -> int:
    if len(sys.argv) != 3:
        raise SystemExit("usage: extract_msvbvm60_string_resources.py DLL OUTPUT_DIR")
    dll = pathlib.Path(sys.argv[1])
    out = pathlib.Path(sys.argv[2])
    out.mkdir(parents=True, exist_ok=True)
    raw = dll.read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    if digest != EXPECTED:
        raise SystemExit(f"SHA-256 mismatch: {digest}")
    pe = pefile.PE(data=raw, fast_load=False)
    rows = []
    target = None
    block_id = (TARGET_ID >> 4) + 1
    index = TARGET_ID & 0xF
    for type_entry in getattr(pe, "DIRECTORY_ENTRY_RESOURCE", ()).entries:
        if type_entry.id != 6:
            continue
        for name_entry in type_entry.directory.entries:
            if name_entry.id is None:
                continue
            for lang_entry in name_entry.directory.entries:
                data_entry = lang_entry.data.struct
                blob = pe.get_data(data_entry.OffsetToData, data_entry.Size)
                pos = 0
                for i in range(16):
                    if pos + 2 > len(blob):
                        break
                    n = struct.unpack_from("<H", blob, pos)[0]
                    pos += 2
                    size = n * 2
                    if pos + size > len(blob):
                        break
                    value = blob[pos:pos+size].decode("utf-16le", errors="replace")
                    pos += size
                    rid = (name_entry.id - 1) * 16 + i
                    if value:
                        rows.append({"id": rid, "block_id": name_entry.id,
                                     "language": lang_entry.id, "value": value})
                    if name_entry.id == block_id and i == index:
                        target = {"id": TARGET_ID, "block_id": block_id,
                                  "index": index, "language": lang_entry.id,
                                  "value": value}
    (out / "resource-strings.json").write_text(json.dumps(rows, indent=2, ensure_ascii=False))
    with (out / "resource-strings.tsv").open("w", encoding="utf-8") as f:
        f.write("id\tblock_id\tlanguage\tvalue\n")
        for row in rows:
            f.write(f"{row['id']}\t{row['block_id']}\t{row['language']}\t{row['value']}\n")
    if target is None:
        target = {"id": TARGET_ID, "block_id": block_id, "status": "not-present-in-RT_STRING", "value": None}
        (out / "resource-string-0x10d.txt").write_text("NOT_FOUND_IN_RT_STRING\n", encoding="utf-8")
    else:
        (out / "resource-string-0x10d.txt").write_text(target["value"], encoding="utf-8")
    (out / "resource-string-0x10d.json").write_text(json.dumps(target, indent=2, ensure_ascii=False))
    print(json.dumps({"sha256": digest, "resource_count": len(rows), "target": target}, ensure_ascii=False))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
