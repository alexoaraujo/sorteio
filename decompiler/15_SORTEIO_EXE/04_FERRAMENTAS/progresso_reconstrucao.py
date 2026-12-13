#!/usr/bin/env python3
"""Read-only progress summary and structural check; no binary execution."""
import csv
import collections
import pathlib
import re
import json
root = pathlib.Path(__file__).resolve().parents[1]
with (root / "00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv").open(encoding="utf-8", newline="") as f:
    rows = list(csv.DictReader(f))
seen = set()
counts = collections.Counter()
modules = collections.defaultdict(collections.Counter)
for row in rows:
    va = row["entry_va"]
    assert re.fullmatch(r"[0-9A-F]{8}", va) and va not in seen, va
    seen.add(va)
    report = (root / row["evidence"]).read_text(encoding="utf-8")
    assert re.search(r"(?<![0-9A-F])" + va + r"(?![0-9A-F])", report, re.I), va
    for source in filter(None, row["source"].split(";")):
        assert (root / source).is_file(), source
    counts[row["status"]] += 1
    modules[row["module"]][row["status"]] += 1
print(json.dumps({"total": len(rows), "status": counts, "modules": modules,
                  "warning": "Index coverage is not body translation or functional equivalence."},
                 indent=2, ensure_ascii=False))
