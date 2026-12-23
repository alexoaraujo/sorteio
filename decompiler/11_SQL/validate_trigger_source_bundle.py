#!/usr/bin/env python3
"""Validate the versioned 31-trigger source and behavioral-coverage bundle without executing SQL."""
import argparse
import collections
import hashlib
import json
import math
import pathlib
import re

CREDENTIAL_LITERAL = re.compile(r"password|senha|token|secret|pwd|authorization|ultimo", re.IGNORECASE)
CONNECTION_LITERAL = re.compile(
    r"password|pwd\s*=|user\s*id\s*=|uid\s*=|data\s*source\s*=|"
    r"server\s*=|initial\s*catalog\s*=|trusted_connection|integrated\s+security",
    re.IGNORECASE,
)
DRAW_TRIGGERS = {
    "tr_AtualizaVendidas", "tr_CartelasAUX", "tr_CompraMeta",
    "tr_NovaRodada", "tr_Premiacao", "tr_Qt_BolasTotal", "tr_SacaPremiacao",
}
CORE_SUBSET = {
    "tr_CartelasAUX", "tr_CompraMeta", "tr_NovaRodada", "tr_Qt_BolasTotal",
}
DOWNSTREAM_SUBSET = {"tr_AtualizaVendidas", "tr_Premiacao", "tr_SacaPremiacao"}


def entropy(value: str) -> float:
    counts = collections.Counter(value)
    size = len(value)
    return -sum((count / size) * math.log2(count / size) for count in counts.values())


def normalized_body(text: str) -> str:
    match = re.search(r"(?im)^\s*CREATE\s+TRIGGER\b", text)
    if not match:
        raise AssertionError("CREATE TRIGGER body missing")
    body = text[match.start():]
    body = re.sub(r"(?im)^\s*GO\s*$", "", body)
    return "\n".join(line.rstrip(" \t") for line in body.splitlines()).rstrip()


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo-root", required=True, type=pathlib.Path)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()
    root = args.repo_root.resolve()
    sql_root = root / "decompiler/SQL/scripts"
    manifest = json.loads((sql_root / "trigger_inventory_dbBingo_2004.json").read_text(encoding="utf-8"))
    dependency = json.loads((root / "decompiler/11_SQL/trigger_dependency_inventory.json").read_text(encoding="utf-8"))
    coverage = json.loads((root / "decompiler/11_SQL/trigger_test_coverage.json").read_text(encoding="utf-8"))
    assert manifest["source_database"] == "dbBingo_Origem_2004"
    assert manifest["trigger_count"] == 31
    assert len(manifest["triggers"]) == 31
    assert dependency["trigger_count"] == 31
    assert dependency["draw_relevant_triggers"] == 7
    assert dependency["credential_keyword_string_literals"] == 0
    assert dependency["connection_string_literals"] == 0
    assert dependency["long_high_entropy_literal_candidates"] == 0
    assert dependency["dynamic_sql_trigger_definitions"] == 0
    dependency_by_name = {x["name"]: x for x in dependency["triggers"]}
    original_dir = sql_root / "triggers_original"
    subset_dir = sql_root / "triggers_draw_subset"
    original_names = set()
    checks = []
    for item in manifest["triggers"]:
        name = item["name"]
        original_names.add(name)
        path = original_dir / f"{name}.sql"
        raw = path.read_bytes()
        text = raw.decode("utf-8-sig").replace("\r\n", "\n").replace("\r", "\n")
        digest = hashlib.sha256(text.encode("utf-8")).hexdigest()
        assert digest == item["normalized_sha256"], f"normalized hash mismatch: {name}"
        assert "USE dbBingo;" in text
        assert f"Original definition SHA256: {item['sha256']}" in text
        assert f"SET ANSI_NULLS {'ON' if item['uses_ansi_nulls'] else 'OFF'}" in text
        assert f"SET QUOTED_IDENTIFIER {'ON' if item['uses_quoted_identifier'] else 'OFF'}" in text
        assert re.search(r"(?im)^\s*CREATE\s+TRIGGER\b", text)
        assert item["definition_published"] is True
        sql = re.sub(r"/\*.*?\*/", " ", text, flags=re.DOTALL)
        sql = re.sub(r"--[^\r\n]*", " ", sql)
        literals = [x[1:-1].replace("''", "'") for x in re.findall(r"'(?:''|[^'])*'", sql, flags=re.DOTALL)]
        assert not any(CREDENTIAL_LITERAL.search(x) for x in literals), f"credential-like literal in {name}"
        assert not any(CONNECTION_LITERAL.search(x) for x in literals), f"connection string literal in {name}"
        assert not any(len(x) >= 32 and not any(ch.isspace() for ch in x) and entropy(x) >= 4.0 for x in literals), f"high entropy literal candidate in {name}"
        assert not re.search(r"sp_executesql|EXEC\s*\(", sql, re.IGNORECASE), f"dynamic SQL in {name}"
        dep = dependency_by_name[name]
        assert dep["source_sha256"].lower() == item["sha256"].lower()
        assert dep["source_hash_validated"] is True
        checks.append({"name": name, "sha256": digest, "external_database_names": dep["external_database_names"]})
    assert len(list(original_dir.glob("tr_*.sql"))) == 31
    assert {x["name"] for x in dependency["triggers"] if x["draw_relevant"]} == DRAW_TRIGGERS
    assert set(manifest["published_draw_relevant_definitions"]) == CORE_SUBSET

    core_combined = (sql_root / "triggers_draw_subset_dbBingo.sql").read_text(encoding="utf-8")
    assert "USE dbBingo;" in core_combined
    for name in CORE_SUBSET:
        source = (original_dir / f"{name}.sql").read_text(encoding="utf-8")
        subset = (subset_dir / f"{name}.sql").read_text(encoding="utf-8")
        assert normalized_body(source) == normalized_body(subset), f"core subset differs from original source: {name}"
        assert re.search(rf"(?i)CREATE\s+TRIGGER\s+(?:\[dbo\]\.\[|dbo\.)?{re.escape(name)}", core_combined)

    downstream_combined = (sql_root / "triggers_downstream_subset_dbBingo.sql").read_text(encoding="utf-8")
    assert downstream_combined.count("USE dbBingo;") == 3
    for name in DOWNSTREAM_SUBSET:
        assert re.search(rf"(?i)CREATE\s+TRIGGER\s+(?:\[dbo\]\.\[|dbo\.)?{re.escape(name)}", downstream_combined)

    coverage_names = {x["name"] for x in coverage["draw_related_trigger_coverage"]}
    assert coverage_names == DRAW_TRIGGERS
    assert all(x["behavioral_tested"] for x in coverage["draw_related_trigger_coverage"])
    assert coverage["total_original_triggers"] == 31
    assert coverage["draw_related_triggers"] == 7
    assert coverage["original_database_modified"] is False
    assert coverage["original_database_triggers_executed"] is False
    assert "TipoOperacao=1" in " ".join(coverage["known_untested_paths"])
    assert any("24 original triggers" in x for x in coverage["known_untested_paths"])
    assert coverage["cleanup"]["post_test_user_trigger_count"] == 0

    args.out.mkdir(parents=True, exist_ok=False)
    report = {
        "status": "PASS_TRIGGER_SOURCE_AND_COVERAGE_BUNDLE_INTEGRITY",
        "source_database": manifest["source_database"],
        "trigger_definitions": len(checks),
        "core_draw_subset": sorted(CORE_SUBSET),
        "downstream_draw_subset": sorted(DOWNSTREAM_SUBSET),
        "draw_related_triggers": sorted(DRAW_TRIGGERS),
        "external_database_referencing_triggers": dependency["external_database_references"],
        "credential_keyword_string_literals": dependency["credential_keyword_string_literals"],
        "connection_string_literals": dependency["connection_string_literals"],
        "long_high_entropy_literal_candidates": dependency["long_high_entropy_literal_candidates"],
        "dynamic_sql_trigger_definitions": dependency["dynamic_sql_trigger_definitions"],
        "behaviorally_tested_draw_related_triggers": len(coverage_names),
        "sql_execution_performed": False,
        "details": checks,
    }
    (args.out / "validation.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({k: v for k, v in report.items() if k != "details"}, indent=2))


if __name__ == "__main__":
    main()
