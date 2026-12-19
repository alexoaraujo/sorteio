#!/usr/bin/env python3
"""Reproduce AC-R40's bounded vtable-base audit from verified Actions ZIPs."""
import argparse, collections, csv, hashlib, json, pathlib, re, sqlite3, zipfile

SOURCE_SHA = "1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1"
INDEX_ZIP_SHA = "1f7586b434fb06099adb48d95bf7296a228792b376036ec8ed877ca0f48d862a"
DISASM_ZIP_SHA = "3bc84f0b6513352adedffb1b9d722694b16acf09b7a9e29eb45fe0359b92dd2b"
REG = r"e(?:ax|bx|cx|dx|si|di|bp|sp)"
MEM = re.compile(r"dword ptr \\[" + "(" + REG + r")(?: \\+ (0x[0-9a-f]+|\\d+))?\\]")
ADDR = re.compile(r"^\\s*([0-9a-fA-F]+):")
WRITE = re.compile(r"^(?:mov|lea|pop|xor|and|or|add|sub|imul|xchg)\\s+(e(?:ax|bx|cx|dx|si|di|bp|sp))\\b", re.I)
LOAD = re.compile(r"^mov\\s+(e(?:ax|bx|cx|dx|si|di|bp|sp)),DWORD PTR \\[(e(?:ax|bx|cx|dx|si|di|bp|sp))\\]$", re.I)

def need(ok, message):
    if not ok:
        raise ValueError(message)

def verified_member(path, expected_sha, member):
    raw = path.read_bytes()
    need(hashlib.sha256(raw).hexdigest() == expected_sha, f"{path.name}: ZIP hash mismatch")
    with zipfile.ZipFile(path) as z:
        need(member in z.namelist(), f"{path.name}: missing {member}")
        return z.read(member)

def payload_rows(db, kind):
    return [json.loads(row[0]) for row in db.execute(
        "SELECT payload FROM records WHERE binary_sha256=? AND kind=? ORDER BY seq",
        (SOURCE_SHA, kind)
    )]

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--index-zip", required=True, type=pathlib.Path)
    ap.add_argument("--disassembly-zip", required=True, type=pathlib.Path)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()

    sqlite_bytes = verified_member(args.index_zip, INDEX_ZIP_SHA, "alteraconfig.sqlite")
    summary = json.loads(verified_member(args.index_zip, INDEX_ZIP_SHA, "summary.json"))
    asm_bytes = verified_member(args.disassembly_zip, DISASM_ZIP_SHA, "objdump.asm")
    need(summary["source_sha256"] == SOURCE_SHA and summary["record_total"] == 3588,
         "source identity/record count mismatch")

    db = sqlite3.connect(":memory:")
    db.deserialize(sqlite_bytes)
    need(db.execute("PRAGMA integrity_check").fetchone()[0] == "ok", "SQLite integrity")
    flows = payload_rows(db, "flow")
    edges = payload_rows(db, "linear_edge")
    functions = payload_rows(db, "function")
    by_site = collections.defaultdict(set)
    for row in flows:
        by_site[int(row["source_rva"], 16)].add(int(row["function_rva"], 16))
    names = {int(row["entry_rva"], 16): row["name"] for row in functions}

    candidates = []
    for row in edges:
        if row["classification"] != "indirect_unresolved" or row["kind"] != "call":
            continue
        if row["objdump_same_boundary"] != "1":
            continue
        m = MEM.fullmatch(row["operand"])
        site = int(row["source_rva"])
        owners = by_site[site]
        if not m or len(owners) != 1:
            continue
        owner = next(iter(owners))
        candidates.append({
            "source_rva": f"{site:08X}",
            "source_va": f"{0x400000 + site:08X}",
            "owner_rva": f"{owner:08X}",
            "owner_name": names.get(owner, ""),
            "kind": row["kind"],
            "operand": row["operand"],
            "base_register": m.group(1),
            "slot_offset": int(m.group(2) or "0", 0),
            "bytes": row["bytes"]
        })
    need(len(candidates) == 110, f"candidate regression: {len(candidates)}")

    asm = asm_bytes.decode("utf-8", errors="replace").splitlines()
    address_lines = {}
    for i, line in enumerate(asm):
        m = ADDR.match(line)
        if m:
            address_lines[int(m.group(1), 16)] = i

    base_loads = collections.Counter()
    slot_counts = collections.Counter()
    owner_counts = collections.Counter()
    for row in candidates:
        va = int(row["source_va"], 16)
        i = address_lines.get(va)
        need(i is not None, f"missing objdump site {row['source_va']}")
        reg = row["base_register"]
        prior_def = None
        for line in reversed(asm[max(0, i - 8):i]):
            parts = line.split("\\t")
            if len(parts) < 2:
                continue
            ins = parts[-1].strip()
            w = WRITE.match(ins)
            if w and w.group(1).lower() == reg:
                prior_def = ins
                break
        need(prior_def is not None, f"no bounded prior definition at {row['source_va']}")
        load = LOAD.match(prior_def)
        need(load is not None and load.group(1).lower() == reg,
             f"base is not a vtable load at {row['source_va']}: {prior_def}")
        base_loads[prior_def] += 1
        slot_counts[row["slot_offset"]] += 1
        owner_counts[row["owner_name"] or row["owner_rva"]] += 1

    need(sum(slot_counts.values()) == 110 and sum(base_loads.values()) == 110,
         "aggregate mismatch")
    args.out.mkdir(parents=True, exist_ok=False)
    with (args.out / "candidates.csv").open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(candidates[0]))
        w.writeheader()
        w.writerows(candidates)
    result = {
        "source_sha256": SOURCE_SHA,
        "index_zip_sha256": INDEX_ZIP_SHA,
        "disassembly_zip_sha256": DISASM_ZIP_SHA,
        "sqlite_integrity": "ok",
        "candidate_count": len(candidates),
        "vtable_base_loads_confirmed": sum(base_loads.values()),
        "slot_counts": {f"0x{k:03X}": v for k, v in sorted(slot_counts.items())},
        "owner_counts": dict(sorted(owner_counts.items())),
        "base_load_forms": dict(sorted(base_loads.items())),
        "semantic_equivalence": False
    }
    (args.out / "summary.json").write_text(
        json.dumps(result, indent=2, sort_keys=True) + "\\n", encoding="utf-8"
    )
    print(json.dumps(result, sort_keys=True))

if __name__ == "__main__":
    main()
