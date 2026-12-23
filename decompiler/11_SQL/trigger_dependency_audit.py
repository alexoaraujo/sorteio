#!/usr/bin/env python3
"""Build a names-only dependency and literal-safety inventory from extracted trigger DDL."""
import argparse
import collections
import hashlib
import json
import math
import pathlib
import re

DRAW_OBJECTS = {
    "rodadas", "cartelas", "bolasrodada", "rodada_jogadas",
    "ganhadoresrodada", "rodada_config", "cartelasaux", "indicebolas",
    "programacao", "premiosganhos", "logcontapremiacao",
}
IGNORE_OBJECTS = {"as", "set", "top", "with", "inserted", "deleted"}
CREDENTIAL_PATTERN = re.compile(
    r"password|senha|token|secret|pwd|authorization|ultimo", re.IGNORECASE
)
CONNECTION_PATTERN = re.compile(
    r"password|pwd\s*=|user\s*id\s*=|uid\s*=|data\s*source\s*=|"
    r"server\s*=|initial\s*catalog\s*=|trusted_connection|integrated\s+security",
    re.IGNORECASE,
)
EXTERNAL_DB_PATTERN = re.compile(r"\b([A-Za-z_][\w$#]*)\s*\.\s*dbo\s*\.", re.IGNORECASE)
OBJECT_PATTERN = re.compile(
    r"\b(FROM|JOIN|INTO|UPDATE|DELETE\s+FROM)\s+"
    r"((?:\[[^\]]+\]|[A-Za-z_][\w$#]*)(?:\s*\.\s*(?:\[[^\]]+\]|[A-Za-z_][\w$#]*))?)",
    re.IGNORECASE,
)
EXEC_PATTERN = re.compile(
    r"\bEXEC(?:UTE)?\s+((?:\[[^\]]+\]|[A-Za-z_][\w$#]*)(?:\s*\.\s*(?:\[[^\]]+\]|[A-Za-z_][\w$#]*))?)",
    re.IGNORECASE,
)


def clean_sql(text: str) -> str:
    text = re.sub(r"/\*.*?\*/", " ", text, flags=re.DOTALL)
    return re.sub(r"--[^\r\n]*", " ", text)


def norm_object(value: str) -> str:
    return re.sub(r"[\[\]\s]", "", value).lower()


def entropy(value: str) -> float:
    counts = collections.Counter(value)
    size = len(value)
    return -sum((count / size) * math.log2(count / size) for count in counts.values())


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--source-dir", required=True, type=pathlib.Path)
    ap.add_argument("--manifest", required=True, type=pathlib.Path)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()
    manifest = json.loads(args.manifest.read_text(encoding="utf-8"))
    records = []
    for item in manifest["triggers"]:
        source = args.source_dir / f"{item['schema']}_{item['name']}.sql"
        raw = source.read_bytes()
        actual_sha = hashlib.sha256(raw).hexdigest()
        assert actual_sha.lower() == item["sha256"].lower(), f"source hash mismatch: {item['name']}"
        sql = clean_sql(raw.decode("utf-8-sig"))
        refs = {}
        for operation, obj in OBJECT_PATTERN.findall(sql):
            key = re.sub(r"\s+", " ", operation.upper())
            value = norm_object(obj)
            if value not in IGNORE_OBJECTS:
                refs.setdefault(key, set()).add(value)
        execs = sorted({norm_object(x) for x in EXEC_PATTERN.findall(sql)})
        external = sorted({x.lower() for x in EXTERNAL_DB_PATTERN.findall(sql)})
        objects = sorted({obj for group in refs.values() for obj in group})
        parent = item["parent_table"].lower()
        draw_hits = sorted(
            {x.split(".")[-1] for x in objects if x.split(".")[-1] in DRAW_OBJECTS}
            | ({parent} if parent in DRAW_OBJECTS else set())
        )
        literals = [x[1:-1].replace("''", "'") for x in re.findall(r"'(?:''|[^'])*'", sql, flags=re.DOTALL)]
        credential_literal = any(CREDENTIAL_PATTERN.search(x) for x in literals)
        connection_literal = any(CONNECTION_PATTERN.search(x) for x in literals)
        long_entropy = any(
            len(x) >= 32 and not any(ch.isspace() for ch in x) and entropy(x) >= 4.0
            for x in literals
        )
        credential_identifier = bool(CREDENTIAL_PATTERN.search(sql)) and not credential_literal
        records.append({
            "name": item["name"],
            "schema": item["schema"],
            "parent_table": item["parent_table"],
            "source_sha256": item["sha256"],
            "source_hash_validated": True,
            "read_or_join_objects": sorted(refs.get("FROM", set()) | refs.get("JOIN", set())),
            "insert_targets": sorted(refs.get("INTO", set())),
            "update_targets": sorted(refs.get("UPDATE", set())),
            "delete_targets": sorted(refs.get("DELETE FROM", set())),
            "procedure_calls": execs,
            "external_database_names": external,
            "credential_keyword_present_in_sql": bool(CREDENTIAL_PATTERN.search(sql)),
            "credential_keyword_in_string_literal": credential_literal,
            "credential_keyword_identifier_only": credential_identifier,
            "connection_string_literal_present": connection_literal,
            "long_high_entropy_literal_candidate": long_entropy,
            "dynamic_sql_present": bool(re.search(r"sp_executesql|EXEC\s*\(", sql, re.IGNORECASE)),
            "draw_relevant_objects": draw_hits,
            "draw_relevant": bool(draw_hits),
        })
    args.out.parent.mkdir(parents=True, exist_ok=True)
    report = {
        "status": "PASS_TRIGGER_DEPENDENCY_INVENTORY",
        "source_database": manifest["source_database"],
        "trigger_count": len(records),
        "credential_keyword_identifiers": sum(x["credential_keyword_identifier_only"] for x in records),
        "credential_keyword_string_literals": sum(x["credential_keyword_in_string_literal"] for x in records),
        "connection_string_literals": sum(x["connection_string_literal_present"] for x in records),
        "long_high_entropy_literal_candidates": sum(x["long_high_entropy_literal_candidate"] for x in records),
        "dynamic_sql_trigger_definitions": sum(x["dynamic_sql_present"] for x in records),
        "external_database_references": sum(bool(x["external_database_names"]) for x in records),
        "draw_relevant_triggers": sum(x["draw_relevant"] for x in records),
        "scope": "Names-only regex inventory from read-only extracted DDL; not a SQL parser and does not expose string literal values.",
        "triggers": records,
    }
    args.out.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(json.dumps({k: v for k, v in report.items() if k != "triggers"}, indent=2))


if __name__ == "__main__":
    main()
