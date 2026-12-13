#!/usr/bin/env python3
"""Parse the fixed-width, read-only SQL Server metadata report for dbBingo.

No database connection is opened and no SQL is executed. The report is the
only input. Outputs: summary.json, objects.csv, and columns.csv.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import re
from pathlib import Path


def header_index(lines: list[str], required: tuple[str, ...]) -> int:
    for i, line in enumerate(lines):
        tokens = {x.lstrip("\ufeff").lower() for x in re.findall(r"\S+", line)}
        if all(x.lower() in tokens for x in required):
            return i
    raise ValueError(f"Header not found: {required}")


def rows(lines: list[str], header: int):
    for i in range(header + 2, len(lines)):
        line = lines[i]
        if not line.strip():
            break
        if set(line.strip()) == {"-"}:
            continue
        yield i + 1, line


def section_count(lines: list[str], required: tuple[str, ...]) -> int:
    try:
        h = header_index(lines, required)
    except ValueError:
        return 0
    return sum(1 for _ in rows(lines, h))


def database_info(lines: list[str]) -> dict:
    h = header_index(lines, ("DatabaseName", "database_id", "compatibility_level"))
    v = lines[h + 2].split()
    if len(v) < 11:
        raise ValueError("Unexpected database metadata row")
    return {
        "database_name": v[0],
        "database_id": int(v[1]),
        "create_date": f"{v[2]} {v[3]}",
        "compatibility_level": int(v[4]),
        "collation_name": v[5],
        "recovery_model_desc": v[6],
        "state_desc": v[7],
        "user_access_desc": v[8],
        "page_verify_option_desc": v[9],
        "is_read_only": bool(int(v[10])),
    }


def extraction_info(lines: list[str]) -> dict:
    h = header_index(lines, ("AuditedDatabase", "ExtractionDate", "ExtractionStatus"))
    v = lines[h + 2].split()
    if len(v) < 4:
        raise ValueError("Unexpected extraction footer")
    return {
        "database_name": v[0],
        "extraction_date": f"{v[1]} {v[2]}",
        "status": " ".join(v[3:]),
    }


def parse_objects(lines: list[str]) -> list[dict]:
    h = header_index(lines, ("SchemaName", "TableName", "object_id", "create_date", "modify_date"))
    result = []
    for line_no, line in rows(lines, h):
        v = line.split()
        if len(v) >= 7:
            result.append({
                "source_line": line_no,
                "schema_name": v[0],
                "object_name": v[1],
                "object_id": int(v[2]),
                "create_date": f"{v[3]} {v[4]}",
                "modify_date": f"{v[5]} {v[6]}",
            })
    return result


def parse_columns(lines: list[str]) -> list[dict]:
    h = header_index(lines, ("SchemaName", "TableName", "column_id", "ColumnName", "DataType", "is_nullable"))
    header = [(m.group(), m.start()) for m in re.finditer(r"\S+", lines[h])]
    result = []
    for line_no, line in rows(lines, h):
        v = {}
        for i, (name, start) in enumerate(header):
            end = header[i + 1][1] if i + 1 < len(header) else len(line)
            v[name] = line[start:end].strip()
        if not v.get("TableName") or not v.get("ColumnName"):
            continue

        def integer(key):
            value = v.get(key, "")
            try:
                return int(value) if value and value.upper() != "NULL" else None
            except ValueError:
                return None

        result.append({
            "source_line": line_no,
            "schema_name": v.get("SchemaName", ""),
            "object_name": v.get("TableName", ""),
            "column_id": integer("column_id"),
            "column_name": v.get("ColumnName", ""),
            "type_schema": v.get("TypeSchema", ""),
            "data_type": v.get("DataType", ""),
            "max_length": integer("max_length"),
            "precision": integer("precision"),
            "scale": integer("scale"),
            "is_nullable": bool(integer("is_nullable") or 0),
            "is_identity": bool(integer("is_identity") or 0),
            "is_computed": bool(integer("is_computed") or 0),
            "collation_name": v.get("collation_name", ""),
            "default_constraint": v.get("DefaultConstraint", ""),
            "default_definition": v.get("DefaultDefinition", ""),
        })
    return result


def write_csv(path: Path, data: list[dict]) -> None:
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(data[0]))
        writer.writeheader()
        writer.writerows(data)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("report", type=Path)
    ap.add_argument("--out-dir", type=Path, default=Path("audit-output"))
    args = ap.parse_args()

    raw = args.report.read_bytes()
    lines = raw.decode("utf-8-sig", errors="replace").splitlines()
    db = database_info(lines)
    extraction = extraction_info(lines)
    objects = parse_objects(lines)
    columns = parse_columns(lines)

    object_names = {x["object_name"] for x in objects}
    column_names = {x["object_name"] for x in columns}
    system_only = sorted(column_names - object_names)
    if extraction["database_name"] != db["database_name"]:
        raise ValueError("Database name mismatch between header and footer")
    if len(objects) != len(object_names):
        raise ValueError("Duplicate names in object inventory")
    if system_only != ["dtproperties"]:
        raise ValueError(f"Unexpected system-only objects in column inventory: {system_only}")

    object_columns = [x for x in columns if x["object_name"] in object_names]
    system_columns = [x for x in columns if x["object_name"] in system_only]
    metadata = {
        "constraints": section_count(lines, ("ConstraintName", "ConstraintType", "IndexName")),
        "foreign_keys": section_count(lines, ("ParentSchema", "ForeignKeyName", "ReferencedTable")),
        "check_constraints": section_count(lines, ("ConstraintName", "RuleDefinition", "parent_column_id")),
        "default_constraints": section_count(lines, ("DefaultName", "DefaultDefinition", "is_system_named")),
        "rules": section_count(lines, ("RuleName", "RuleDefinition")),
        "index_column_rows": section_count(lines, ("IndexName", "index_id", "index_column_id", "ColumnName")),
        "object_definition_rows": section_count(lines, ("ObjectName", "type_desc", "FullSQLDefinition")),
        "parameters": section_count(lines, ("ParameterName", "parameter_id", "is_output")),
        "triggers": section_count(lines, ("TriggerName", "TriggerDefinition")),
        "dependencies": section_count(lines, ("ReferencingObject", "referenced_entity_name")),
        "synonyms": section_count(lines, ("SynonymName", "BaseObject")),
    }
    summary = {
        "database": db,
        "extraction": extraction,
        "source_report": {
            "file_name": args.report.name,
            "size_bytes": len(raw),
            "sha256": hashlib.sha256(raw).hexdigest(),
            "line_count": len(lines),
        },
        "inventory": {
            "listed_objects": len(objects),
            "columns_in_listed_objects": len(object_columns),
            "system_only_objects": system_only,
            "system_only_columns": len(system_columns),
            "total_column_rows": len(columns),
            "names_with_view_prefix": sum(x["object_name"].lower().startswith("view_") for x in objects),
        },
        "metadata_sections": metadata,
        "interpretation": (
            "READ-ONLY INVENTORY describes the extraction method; is_read_only is a separate database property."
        ),
    }

    args.out_dir.mkdir(parents=True, exist_ok=True)
    write_csv(args.out_dir / "objects.csv", objects)
    write_csv(args.out_dir / "columns.csv", columns)
    (args.out_dir / "summary.json").write_text(
        json.dumps(summary, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    print(json.dumps({
        "database": db["database_name"],
        "objects": len(objects),
        "object_columns": len(object_columns),
        "system_only_columns": len(system_columns),
        "total_column_rows": len(columns),
        "metadata_sections": metadata,
        "sha256": summary["source_report"]["sha256"],
    }, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
