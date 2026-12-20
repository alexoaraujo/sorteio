#!/usr/bin/env python3
"""Static, offline checks for the frmSenhaMes recovery scaffold."""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
form = (ROOT / "frmSenhaMes.frm").read_text(encoding="utf-8")
module = (ROOT / "basSenhaMes.bas").read_text(encoding="utf-8")
project = (ROOT / "frmSenhaMes.vbp").read_text(encoding="utf-8")
graph = (ROOT / "DEPENDENCY_GRAPH.md").read_text(encoding="utf-8")
schema = (ROOT / "SCHEMA_AND_SQL_EVIDENCE.md").read_text(encoding="utf-8")
com_contract = (ROOT / "COM_CALL_CONTRACT.md").read_text(encoding="utf-8")
checkpoint = (ROOT / "CROSS_AUDIT_CHECKPOINT.md").read_text(encoding="utf-8")

checks = {
    "form name and controls": all(x in form for x in (
        "Begin VB.Form frmSenhaMes", "Begin VB.TextBox txtSenha",
        "Begin VB.CommandButton cmdOK", 'Caption = "Senha do Mês"'
    )),
    "public attempt field": "Public Tentativa As Integer" in form,
    "form uses mock adapter": "SenhaMes_SubmitMock" in form,
    "input cleared after mock call": "txtSenha.Text = vbNullString" in form,
    "mock always not configured": "SenhaMes_SubmitMock = smNotConfigured" in module,
    "no database provider in scaffold": not any(
        token.lower() in (form + module).lower()
        for token in ("adodb", "connectionstring", "recordset", "createobject")
    ),
    "project includes both VB6 sources": all(
        x in project for x in ("Form=frmSenhaMes.frm", "Module=basSenhaMes; basSenhaMes.bas")
    ),
    "graph labels unproven integration": "não demonstrada" in graph.lower(),
    "schema caveat preserves uncertainty": "não prova" in schema.lower(),
    "schema evidence records exact _TabCod DDL": all(
        x in schema.lower() for x in ("varchar(50) not null", "varchar(50) null", "sys.tables")
    ),
    "metadata-only SQL scope documented": "somente metadados" in schema.lower(),
    "COM contract resolves VBGlobal and preserves pending Unload signature": all(
        x in com_contract.lower() for x in ("004dc180", "004dcb20", "vb6.vbglobal", "get_app", "unload(object)", "comdef")
    ),
    "graph links COM contract": "COM_CALL_CONTRACT.md" in graph,
    "graph distinguishes VBGlobal Unload candidate": "provável Unload(Me)" in graph,
    "global 004DC180 consumer is statically localized": all(
        x in (graph + com_contract).lower() for x in ("0048d7e2", "0048d9b3", "proc_8_2", "004dc180")
    ),
    "cross-audit records shared VBGuard object": all(
        x in checkpoint for x in ("004DCB20", "frmVBGuard.frm", "modVBGuard.bas")
    ),
    "cross-audit preserves zero translation coverage": all(
        x in checkpoint for x in ("basSenhaMes.bas` | 7 | 7 | 0%", "frmSenhaMes.frm` | 3 | 3 | 0%")
    ),
    "cross-audit preserves MDF subset uncertainty": "_TabCod" in checkpoint and "não se pode concluir" in checkpoint,
}

failed = [name for name, ok in checks.items() if not ok]
for name, ok in checks.items():
    print(f"{'PASS' if ok else 'FAIL'}: {name}")
if failed:
    print(f"{len(failed)} check(s) failed", file=sys.stderr)
    raise SystemExit(1)
print(f"PASS: {len(checks)} offline scaffold checks")
