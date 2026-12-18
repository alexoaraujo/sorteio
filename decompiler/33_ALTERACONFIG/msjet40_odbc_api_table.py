#!/usr/bin/env python3
"""Static decoder for the ODBC GetProcAddress tables in MSJET40.DLL."""
import hashlib, json, pathlib, re, struct, sys
import pefile

EXPECTED_SHA256 = "35b753fc7fd07db2337dc2e2f4e8e2e29d647e1d172a533358b2395aff580d07"
IMAGE_BASE = 0x1B000000
GROUPS = [
    ("table_a", 0x1B072B80, 0x1B072C20),
]

def cstring(mapped, rva, max_len=256):
    if rva < 0 or rva >= len(mapped):
        return None
    end = mapped.find(b"\0", rva, min(len(mapped), rva + max_len))
    if end < 0:
        return None
    raw = mapped[rva:end]
    if not raw or any(x < 0x20 or x > 0x7e for x in raw):
        return None
    return raw.decode("ascii", "replace")

def read_u32(mapped, va):
    rva = va - IMAGE_BASE
    if rva < 0 or rva + 4 > len(mapped):
        return None
    return struct.unpack_from("<I", mapped, rva)[0]

def main():
    if len(sys.argv) != 3:
        raise SystemExit("usage: msjet40_odbc_api_table.py MSJET40.DLL OUT_DIR")
    binary = pathlib.Path(sys.argv[1])
    out = pathlib.Path(sys.argv[2])
    out.mkdir(parents=True, exist_ok=True)
    raw = binary.read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    if digest != EXPECTED_SHA256:
        raise SystemExit(f"source SHA-256 mismatch: {digest}")
    pe = pefile.PE(data=raw, fast_load=False)
    if pe.OPTIONAL_HEADER.ImageBase != IMAGE_BASE:
        raise SystemExit(f"unexpected image base: {hex(pe.OPTIONAL_HEADER.ImageBase)}")
    mapped = pe.get_memory_mapped_image()
    end_string_rva = mapped.find(b"odbcapi.txt\0", 0x70000)
    if end_string_rva < 0:
        raise SystemExit("odbcapi.txt sentinel not found in mapped image")
    sentinel_va = IMAGE_BASE + end_string_rva
    groups = list(GROUPS) + [("table_b", 0x1B072C20, sentinel_va)]
    rows = []
    for group, start, end in groups:
        if (end - start) % 8:
            raise SystemExit(f"{group} byte span is not pointer-pair aligned: {hex(start)}..{hex(end)}")
        for i, slot_va in enumerate(range(start, end, 8)):
            slot_ptr = read_u32(mapped, slot_va)
            name_ptr = read_u32(mapped, slot_va + 4)
            if slot_ptr is None or name_ptr is None:
                raise SystemExit(f"unreadable pointer pair at {hex(slot_va)}")
            name = cstring(mapped, name_ptr - IMAGE_BASE)
            if name is None:
                raise SystemExit(f"invalid export-name pointer {hex(name_ptr)} at {hex(slot_va)}")
            current_value = read_u32(mapped, slot_ptr)
            rows.append({
                "group": group,
                "index": i,
                "pair_va": hex(slot_va),
                "function_pointer_slot_va": hex(slot_ptr),
                "function_pointer_slot_rva": hex(slot_ptr - IMAGE_BASE),
                "export_name_va": hex(name_ptr),
                "export_name": name,
                "initial_slot_value": hex(current_value or 0),
                "initial_slot_is_null": current_value == 0
            })
    result = {
        "source": str(binary),
        "source_sha256": digest,
        "image_base": hex(IMAGE_BASE),
        "odbc32_loader_function_rva": "0x0dc0cd",
        "table_a": {"start": hex(GROUPS[0][1]), "end": hex(GROUPS[0][2])},
        "table_b": {"start": hex(0x1B072C20), "end_sentinel_va": hex(sentinel_va),
                    "sentinel": "odbcapi.txt"},
        "entry_count": len(rows),
        "entries": rows
    }
    (out / "odbc-api-pointer-table.json").write_text(json.dumps(result, indent=2) + "\n")
    with (out / "odbc-api-pointer-table.tsv").open("w") as f:
        f.write("group\tindex\tpair_va\tfunction_pointer_slot_va\texport_name_va\texport_name\tinitial_slot_value\n")
        for r in rows:
            f.write("\t".join(str(r[k]) for k in ["group","index","pair_va","function_pointer_slot_va","export_name_va","export_name","initial_slot_value"]) + "\n")
    print(json.dumps({"sha256":digest,"table_a_entries":sum(x["group"]=="table_a" for x in rows),
                      "table_b_entries":sum(x["group"]=="table_b" for x in rows),
                      "total_entries":len(rows),"names":[x["export_name"] for x in rows]},indent=2))

if __name__ == "__main__":
    main()
