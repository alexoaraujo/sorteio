#!/usr/bin/env python3
"""Read-only recovery inventory. SQLite/JSON are derived, never source evidence."""
import argparse
import collections
import csv
import hashlib
import json
import pathlib
import re
import sqlite3
import struct
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
STATUS = {"parcial", "adaptador_caminho_normal", "contrato_slot",
          "caminho_normal_sem_corpo", "rastreado_sem_traducao"}

def require(condition, message):
    if not condition:
        raise ValueError(message)

def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()

def rows(path):
    with path.open(encoding="utf-8-sig", newline="") as f:
        reader = csv.DictReader(f, strict=True)
        require(reader.fieldnames and len(set(reader.fieldnames)) == len(reader.fieldnames),
                f"invalid header: {path}")
        result = list(reader)
    require(all(None not in r and None not in r.values() for r in result),
            f"invalid row: {path}")
    return result

def keyed(data, field):
    result = {}
    for row in data:
        k = row[field]
        require(k and k not in result, f"duplicate/empty {field}: {k}")
        result[k] = row
    return result

def pe_identity(path):
    with path.open("rb") as f:
        require(f.read(2) == b"MZ", f"not MZ: {path}")
        f.seek(0x3c)
        offset = struct.unpack("<I", f.read(4))[0]
        f.seek(offset)
        require(f.read(4) == b"PE\0\0", "not PE")
        machine = struct.unpack("<H", f.read(2))[0]
        f.seek(offset + 24)
        require(machine == 0x14c and f.read(2) == b"\x0b\x01", "not x86 PE32")
        f.seek(offset + 24 + 28)
        image_base = struct.unpack("<I", f.read(4))[0]
        f.seek(offset + 24 + 56)
        image_size = struct.unpack("<I", f.read(4))[0]
    return image_base, image_size

def safe_source(root, name):
    p = (root / name).resolve()
    require(p.is_relative_to(root.resolve()) and p.is_file(), f"invalid reference {name}")
    return p

def utility_inventory(root):
    """Verify the relocated utility against the historical archive manifest."""
    historical = "Utilitarios/AlteraConfig.exe"
    current = "decompiler/utilitários/AlteraConfig.exe"
    manifest = root / "decompiler/00_INVENTARIO/MANIFESTO_SHA256.txt"
    matches = [line.split(maxsplit=1)[0] for line in manifest.read_text(encoding="utf-8-sig").splitlines()
               if len(line.split(maxsplit=1)) == 2 and line.split(maxsplit=1)[1] == historical]
    require(len(matches) == 1 and re.fullmatch(r"[0-9a-f]{64}", matches[0]), "utility manifest entry invalid")
    path = safe_source(root, current)
    actual = digest(path)
    require(actual == matches[0], "AlteraConfig SHA-256 mismatch")
    base, image_size = pe_identity(path)
    with path.open("rb") as f:
        f.seek(0x3c)
        offset = struct.unpack("<I", f.read(4))[0]
        f.seek(offset + 24 + 16)
        entry = struct.unpack("<I", f.read(4))[0]
    require(0 <= entry < image_size, "utility entry outside image")
    return [{"path": current, "historical_path": historical, "sha256": actual,
             "size": path.stat().st_size, "image_base": base, "image_size": image_size,
             "entry_rva": entry, "component_id": f"{actual}:AlteraConfig.exe:{entry:08X}",
             "custody": "verified", "semantic_status": "partial"}]

def build(root, out):
    root = root.resolve()
    d = root / "decompiler/15_SORTEIO_EXE"
    inv, contracts = d / "00_INVENTARIO", d / "03_CONTRATOS"
    original = root / "decompiler/sorteio_original/Sorteio.exe"
    image_base, image_size = pe_identity(original)
    exe_hash = digest(original)
    binaries = [{"path": p.relative_to(root).as_posix(), "sha256": digest(p), "size": p.stat().st_size}
                for p in sorted((root / "decompiler/sorteio_original").rglob("*"))
                if p.is_file() and p.suffix.lower() in {".exe", ".dll", ".ocx", ".tlb"}]
    utilities = utility_inventory(root)
    procedures = keyed(rows(inv / "PROGRESSO_RECONSTRUCAO.csv"), "entry_va")
    index = keyed(rows(inv / "PROCEDIMENTOS_A.csv") + rows(inv / "PROCEDIMENTOS_B.csv"), "entry_va")
    require(procedures.keys() == index.keys(), "procedure inventory mismatch")
    records = []
    for va, row in sorted(procedures.items()):
        require(re.fullmatch(r"[0-9A-F]{8}", va), f"invalid VA {va}")
        rva = int(va, 16) - image_base
        require(0 <= rva < image_size, f"VA outside image: {va}")
        require(row["status"] in STATUS, f"unknown status {row['status']}")
        report = safe_source(d, row["evidence"]).read_text(encoding="utf-8-sig")
        require(re.search(r"(?<![0-9A-F])" + va + r"(?![0-9A-F])", report, re.I),
                f"VA absent from evidence: {va}")
        for source in filter(None, row["source"].split(";")):
            safe_source(d, source)
        records.append({**row, "binary_sha256": exe_hash, "rva": rva,
                        "component_id": f"{exe_hash}:Sorteio.exe:{rva:08X}"})
    commands = keyed(rows(contracts / "DSX_COMANDOS_COMPLETO.csv"), "command_dispid")
    coverage = keyed(rows(contracts / "DSX_CALL_COVERAGE.csv"), "command_dispid")
    require(commands.keys() == coverage.keys(), "DSX coverage mismatch")
    params = rows(contracts / "DSX_PARAMETROS_COMPLETO.csv")
    param_keys = set()
    for p in params:
        k = p["command_dispid"]
        require(k in commands and p["command"] == commands[k]["command"], f"orphan parameter {k}")
        pk = (k, p["position"])
        require(pk not in param_keys, f"duplicate parameter {pk}")
        param_keys.add(pk)
    dsx = []
    for k, row in sorted(commands.items()):
        c = coverage[k]
        require(all(row[f] == c[f] for f in ("command", "recordset_dispid")), f"DSX mismatch {k}")
        n = int(c["corroborated_calls"])
        sites = [v for v in c["call_sites"].split(";") if v]
        require(n >= 0 and (n > 0) == (c["status"] == "corroborated_static"),
                f"invalid coverage status {k}")
        require(c["status"] in {"corroborated_static", "no_corroborated_site_in_current_scan"},
                f"unknown DSX status {k}")
        require(bool(sites) == bool(n), f"missing or unexpected sites {k}")
        dsx.append({**row, **c, "classification": "corroborated_static" if n else "inconclusive"})
    pending = [{"id": "dsx:" + r["command_dispid"], "name": r["command"], "priority": "P0",
                "reason": "receiver/call flow not corroborated", "recordset": r["recordset_dispid"],
                "status": "inconclusive"} for r in dsx if r["classification"] == "inconclusive"]
    pending += [{"id": r["component_id"], "name": r["name"], "priority": "P1",
                 "reason": r["status"], "status": "open"} for r in records
                if r["status"] not in {"parcial", "adaptador_caminho_normal"}]
    manifest = json.loads((d / "06_EQUIVALENCIA/MANIFESTO_TESTES.json").read_text(encoding="utf-8-sig"))
    expected = sum(x["expected"] for x in manifest["suites"])
    require(expected == manifest["expected_evaluations"], "test manifest expected total mismatch")
    require(sum(x["count"] for x in manifest["suites"]) == manifest["assertion_sites"],
            "test manifest assertion total mismatch")
    counts = collections.Counter(r["status"] for r in records)
    summary = {
        "procedures": len(records), "statuses": dict(counts),
        "structural_coverage": len(records) - counts["rastreado_sem_traducao"],
        "partial_or_adapter": counts["parcial"] + counts["adaptador_caminho_normal"],
        "dsx_commands": len(dsx), "dsx_parameters": len(params),
        "dsx_corroborated_static": sum(r["classification"] == "corroborated_static" for r in dsx),
        "dsx_inconclusive": sum(r["classification"] == "inconclusive" for r in dsx),
        "assertion_sites": manifest["assertion_sites"], "expected_evaluations": expected,
        "compiled_reported": manifest["compiled"], "executed_reported": manifest["executed"],
        "equivalence_certified_reported": manifest["original_equivalence_certified"],
        "binary_count": len(binaries), "utility_binary_count": len(utilities),
        "combined_binary_count": len(binaries) + len(utilities), "original_sha256": exe_hash,
        "warning": "Historical status is not a certified maturity level or new execution."
    }
    try:
        summary["checkout_commit"] = subprocess.check_output(
            ["git", "-C", str(root), "rev-parse", "HEAD"], text=True).strip()
        summary["checkout_dirty"] = bool(subprocess.check_output(
            ["git", "-C", str(root), "status", "--porcelain", "--untracked-files=no"], text=True).strip())
    except (OSError, subprocess.CalledProcessError):
        summary["checkout_commit"] = None
        summary["checkout_dirty"] = None
    out = out.resolve()
    require(not out.is_relative_to(d.resolve()) and not out.is_relative_to((root / "decompiler/sorteio_original").resolve()),
            "output cannot overwrite original/canonical evidence")
    require(out != root and (not out.is_relative_to(root) or
            out.is_relative_to((root / "decompiler/17_BASE_CONHECIMENTO/generated").resolve())),
            "use external output or the dedicated generated directory")
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as tmp:
        stage = pathlib.Path(tmp)
        db = sqlite3.connect(stage / "recovery.sqlite")
        try:
            db.executescript("""
                PRAGMA foreign_keys=ON;
                CREATE TABLE binaries(path TEXT PRIMARY KEY, sha256 TEXT NOT NULL, size INTEGER NOT NULL);
                CREATE TABLE utility_binaries(path TEXT PRIMARY KEY, sha256 TEXT NOT NULL, size INTEGER NOT NULL, data TEXT NOT NULL);
                CREATE TABLE procedures(component_id TEXT PRIMARY KEY, binary_sha256 TEXT NOT NULL,
                    rva INTEGER NOT NULL, va TEXT NOT NULL, module TEXT NOT NULL, status TEXT NOT NULL, data TEXT NOT NULL);
                CREATE TABLE dsx(dispid TEXT PRIMARY KEY, classification TEXT NOT NULL, data TEXT NOT NULL);
                CREATE TABLE dsx_parameters(dispid TEXT REFERENCES dsx(dispid), position TEXT, data TEXT,
                    PRIMARY KEY(dispid,position));
                CREATE TABLE evidence_files(path TEXT PRIMARY KEY, sha256 TEXT NOT NULL, size INTEGER NOT NULL);
                CREATE TABLE evidence_rows(path TEXT REFERENCES evidence_files(path), row_number INTEGER, data TEXT,
                    PRIMARY KEY(path,row_number));
                CREATE INDEX procedure_status ON procedures(status);
                CREATE INDEX dsx_classification ON dsx(classification);
            """)
            pack = lambda x: json.dumps(x, ensure_ascii=False, sort_keys=True)
            db.executemany("INSERT INTO binaries VALUES(?,?,?)", ((r["path"],r["sha256"],r["size"]) for r in binaries))
            db.executemany("INSERT INTO utility_binaries VALUES(?,?,?,?)", ((r["path"],r["sha256"],r["size"],pack(r)) for r in utilities))
            db.executemany("INSERT INTO procedures VALUES(?,?,?,?,?,?,?)", ((r["component_id"],exe_hash,r["rva"],r["entry_va"],r["module"],r["status"],pack(r)) for r in records))
            db.executemany("INSERT INTO dsx VALUES(?,?,?)", ((r["command_dispid"],r["classification"],pack(r)) for r in dsx))
            db.executemany("INSERT INTO dsx_parameters VALUES(?,?,?)", ((r["command_dispid"],r["position"],pack(r)) for r in params))
            evidence = sorted(set(inv.glob("*.csv")) | set(contracts.rglob("*.csv")) |
                              set((d / "06_EQUIVALENCIA").glob("*.json")) |
                              {d / "ULTIMO_PONTO.md"} |
                              {safe_source(d, r["evidence"]) for r in records})
            for p in evidence:
                name = p.relative_to(root).as_posix()
                db.execute("INSERT INTO evidence_files VALUES(?,?,?)", (name,digest(p),p.stat().st_size))
                if p.suffix == ".csv":
                    # Generic archival records: preserve raw cells; never infer call semantics.
                    db.executemany("INSERT INTO evidence_rows VALUES(?,?,?)",
                                   ((name,i,pack(r)) for i,r in enumerate(rows(p),1)))
            summary["indexed_evidence_files"] = len(evidence)
            summary["indexed_csv_records"] = db.execute("SELECT count(*) FROM evidence_rows").fetchone()[0]
            db.commit()
            require(db.execute("PRAGMA integrity_check").fetchone()[0] == "ok", "SQLite integrity failure")
        finally:
            db.close()
        for name, obj in {"summary.json":summary, "components.json":records, "binaries.json":binaries,
                          "dsx.json":dsx, "utilities.json":utilities, "pending_tasks.json":pending}.items():
            (stage / name).write_text(json.dumps(obj, ensure_ascii=False, indent=2, sort_keys=True)+"\n",encoding="utf-8")
        for p in sorted(stage.iterdir()):
            p.replace(out / p.name)
    return summary

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=pathlib.Path, default=ROOT)
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()
    print(json.dumps(build(args.root, args.out), ensure_ascii=False, indent=2, sort_keys=True))

if __name__ == "__main__":
    main()
