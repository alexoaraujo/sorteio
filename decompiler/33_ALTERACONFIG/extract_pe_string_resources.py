#!/usr/bin/env python3
"""Extract RT_STRING resources from the application EXEs and VB6 runtime."""
from __future__ import annotations
import hashlib, json, pathlib, struct, sys
import pefile

TARGET_ID = 13000 + 0x10D

def strings_from(path: pathlib.Path):
    raw = path.read_bytes()
    sha = hashlib.sha256(raw).hexdigest()
    pe = pefile.PE(data=raw, fast_load=False)
    rows = []
    for typ in getattr(pe, "DIRECTORY_ENTRY_RESOURCE", ()).entries:
        if typ.id != 6:
            continue
        for block in typ.directory.entries:
            if block.id is None:
                continue
            for lang in block.directory.entries:
                ent = lang.data.struct
                blob = pe.get_data(ent.OffsetToData, ent.Size)
                pos = 0
                for idx in range(16):
                    if pos + 2 > len(blob): break
                    n = struct.unpack_from("<H", blob, pos)[0]; pos += 2
                    end = pos + n * 2
                    if end > len(blob): break
                    value = blob[pos:end].decode("utf-16le", errors="replace"); pos = end
                    rid = (block.id - 1) * 16 + idx
                    if value:
                        rows.append({"file": path.name, "sha256": sha, "id": rid,
                                     "block": block.id, "language": lang.id, "value": value})
    return sha, rows

def main():
    if len(sys.argv) < 3:
        raise SystemExit("usage: extract_pe_string_resources.py OUTPUT_DIR FILE [FILE ...]")
    out = pathlib.Path(sys.argv[1]); out.mkdir(parents=True, exist_ok=True)
    all_rows = []; identities = []
    for name in sys.argv[2:]:
        path = pathlib.Path(name)
        sha, rows = strings_from(path)
        identities.append({"file": path.name, "sha256": sha, "size": path.stat().st_size})
        all_rows.extend(rows)
    (out / "application-resource-strings.json").write_text(json.dumps(all_rows, indent=2, ensure_ascii=False))
    with (out / "application-resource-strings.tsv").open("w", encoding="utf-8") as f:
        f.write("file\tsha256\tid\tblock\tlanguage\tvalue\n")
        for r in all_rows:
            f.write(f"{r['file']}\t{r['sha256']}\t{r['id']}\t{r['block']}\t{r['language']}\t{r['value']}\n")
    targets = [r for r in all_rows if r["id"] == TARGET_ID]
    (out / "provider-resource-target.json").write_text(json.dumps(
        {"resource_id": TARGET_ID, "matches": targets, "identities": identities},
        indent=2, ensure_ascii=False))
    with (out / "provider-resource-candidates.tsv").open("w", encoding="utf-8") as f:
        f.write("file\tid\tvalue\n")
        for r in all_rows:
            v = r["value"].lower()
            if any(x in v for x in ("odbc", "provider", "data1ws", "admin", "sql", "jet", "oledb")):
                f.write(f"{r['file']}\t{r['id']}\t{r['value']}\n")
    print(json.dumps({"target_resource_id": TARGET_ID, "target_matches": targets,
                      "identities": identities}, ensure_ascii=False))

if __name__ == "__main__":
    main()
