#!/usr/bin/env python3
"""Install the versioned dbBingo schema into a disposable SQL Server and inventory it."""
import hashlib
import json
import os
import pathlib
import re
import pyodbc

ROOT = pathlib.Path(__file__).resolve().parents[4]
SCHEMA = ROOT / "decompiler/SQL/scripts/schema_dbBingo_2004.sql"


def connect(database):
    return pyodbc.connect(
        "DRIVER={ODBC Driver 18 for SQL Server};"
        "SERVER=localhost,1433;"
        f"DATABASE={database};UID=sa;PWD={os.environ['MSSQL_SA_PASSWORD']};"
        "Encrypt=no;TrustServerCertificate=yes;",
        autocommit=True,
        timeout=30,
    )


def split_batches(source):
    source = source.lstrip("\ufeff")
    return [
        batch.strip()
        for batch in re.split(r"(?im)^\s*GO\s*(?:--.*)?$", source)
        if batch.strip()
    ]


def main():
    raw = SCHEMA.read_bytes()
    git_blob_sha = hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\\x00" + raw).hexdigest()
    schema_sha256 = hashlib.sha256(raw).hexdigest()
    if raw.startswith((bytes.fromhex("fffe"), bytes.fromhex("feff"))):
        source = raw.decode("utf-16")
    else:
        source = raw.decode("utf-8-sig")
    batches = split_batches(source)
    master = connect("master")
    cur = master.cursor()
    cur.execute("IF DB_ID(N'dbBingo') IS NULL CREATE DATABASE [dbBingo];")
    master.close()

    conn = connect("dbBingo")
    cur = conn.cursor()
    executed = 0
    skipped_views = []
    executed_views = []
    for index, batch in enumerate(batches, 1):
        view_match = re.search(
            r"\b(?:CREATE|ALTER)\s+(?:OR\s+ALTER\s+)?VIEW\s+\[?([^\s\].]+)\]?\.\[?([^\s\]]+)\]?",
            batch,
            re.I,
        )
        if view_match and re.search(r"\bdbVideoBingo\b", batch, re.I):
            skipped_views.append({"batch": index, "view": view_match.group(2)})
            continue
        try:
            cur.execute(batch)
            executed += 1
            if view_match:
                executed_views.append(view_match.group(2))
        except pyodbc.Error as exc:
            first = next((line.strip() for line in batch.splitlines() if line.strip()), "")
            raise RuntimeError(
                f"schema batch {index} failed; first_line={first!r}; error={exc}"
            ) from exc

    cur.execute("""
        SELECT
          (SELECT COUNT(*) FROM sys.tables) AS tables_count,
          (SELECT COUNT(*) FROM sys.procedures) AS procedures_count,
          (SELECT COUNT(*) FROM sys.views) AS views_count,
          (SELECT COUNT(*) FROM sys.types WHERE is_user_defined=1) AS user_types_count,
          (SELECT COUNT(*) FROM sys.objects WHERE type='R') AS rules_count
    """)
    counts = cur.fetchone()
    objects = {}
    for name, typ in [
        ("Cartelas", "U"), ("BolasRodada", "U"), ("Programacao", "U"),
        ("sp_SORTEIO", "P"), ("sp_SORTEIO_Ganhadores", "P"),
        ("sp_FinalizaRodada", "P"),
    ]:
        cur.execute("SELECT OBJECT_ID(?, ?)", f"dbo.{name}", typ)
        objects[name] = cur.fetchone()[0] is not None

    columns = {}
    for table in ("Cartelas", "BolasRodada", "Programacao"):
        cur.execute("""
            SELECT c.name
            FROM sys.columns c
            JOIN sys.objects o ON o.object_id=c.object_id
            WHERE o.schema_id=SCHEMA_ID('dbo') AND o.name=?
            ORDER BY c.column_id
        """, table)
        columns[table] = [row[0] for row in cur.fetchall()]

    report = {
        "database": "dbBingo",
        "schema_source": "decompiler/SQL/scripts/schema_dbBingo_2004.sql",
        "schema_git_blob_sha": git_blob_sha,
        "schema_sha256": schema_sha256,
        "batches_total": len(batches),
        "batches_executed": executed,
        "view_batches_skipped": skipped_views,
        "views_executed": executed_views,
        "counts": {
            "tables": counts[0],
            "procedures": counts[1],
            "views": counts[2],
            "user_types": counts[3],
            "rules": counts[4],
        },
        "required_objects": objects,
        "core_columns": columns,
        "scope": (
            "Disposable SQL Server 2022 only. View batches referencing the companion "
            "dbVideoBingo database are skipped; other local views are installed. "
            "No production database is accessed."
        ),
    }
    out = pathlib.Path(os.environ.get("GITHUB_WORKSPACE", ".")) / "schema-smoke.json"
    out.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print("SORTEIO_FULL_SCHEMA_SMOKE " + json.dumps(report, sort_keys=True))
    conn.close()


if __name__ == "__main__":
    main()
