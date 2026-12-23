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
readme = (ROOT / "README.md").read_text(encoding="utf-8")
tests = (ROOT / "TEST_MATRIX.md").read_text(encoding="utf-8")
state_metadata = (ROOT / "FORM_STATE_METADATA.md").read_text(encoding="utf-8")
original_form = (ROOT.parent / "02_CODIGO_RECUPERADO" / "frmSenhaMes.frm").read_text(encoding="cp1252")
procedure_xref = (ROOT / "PROCEDURE_CROSS_REFERENCE.md").read_text(encoding="utf-8")
input_provenance = (ROOT / "PASSWORD_INPUT_PROVENANCE.md").read_text(encoding="utf-8")
catalog_dependencies = (ROOT / "CATALOG_DATA_DEPENDENCIES.md").read_text(encoding="utf-8")
format_helper_audit = (ROOT / "RUNTIME_FORMAT_HELPER_AUDIT_2026-12-22.md").read_text(encoding="utf-8")

checks = {
    "form name and controls": all(x in form for x in (
        "Begin VB.Form frmSenhaMes", "Begin VB.TextBox txtSenha",
        "Begin VB.CommandButton cmdOK", 'Caption = "Senha do Mês"'
    )),
    "original form geometry and display properties": all(x in form for x in (
        "ScaleMode = 1", "AutoRedraw = 0", "FontTransparent = -1",
        "BorderStyle = 3", 'LinkTopic = "Form1"', "ClientLeft = 45",
        "ClientTop = 330", "ClientWidth = 3255", "ClientHeight = 1050",
        "ShowInTaskbar = 0", "StartUpPosition = 2"
    )),
    "original control geometry and tab order": all(x in form for x in (
        "Left = 2400", "Top = 600", "Width = 735", "Height = 375",
        "TabIndex = 1", "Default = -1", "Left = 120", "Top = 120",
        "Width = 3015", "TabIndex = 0"
    )),
    "public attempt field": "Public Tentativa As Integer" in form,
    "Form_Load restores conditional title": all(x in form for x in (
        "If Tentativa > 1 Then", 'Me.Caption = "Senha do Mês ("',
        'CStr(Tentativa)', "ª tentativa)"
    )),
    "Form_Load does not reset attempt counter": "Tentativa = 0" not in form,
    "form uses mock adapter only": "SenhaMes_SubmitMock" in form,
    "input cleared after mock call": "txtSenha.Text = vbNullString" in form,
    "mock always not configured": "SenhaMes_SubmitMock = smNotConfigured" in module,
    "mock ignores candidate and has no acceptance branch": (
        "Public Function SenhaMes_SubmitMock" in module
        and "End Function" in module
        and "candidate" not in module.split("Public Function SenhaMes_SubmitMock", 1)[1].split(")", 1)[1].split("End Function", 1)[0].lower()
        and "SenhaMes_SubmitMock = smNotConfigured" in module.split("Public Function SenhaMes_SubmitMock", 1)[1].split(")", 1)[1].split("End Function", 1)[0]
    ),
    "form clears local and visible candidate after mock submission": all(
        x in form for x in ("submittedText = vbNullString", "txtSenha.Text = vbNullString")
    ),
    "no database provider in scaffold": not any(
        token.lower() in (form + module).lower()
        for token in ("adodb", "connectionstring", "recordset", "createobject")
    ),
    "project includes both VB6 sources": all(
        x in project for x in ("Form=frmSenhaMes.frm", "Module=basSenhaMes; basSenhaMes.bas")
    ),
    "graph labels unproven integration": "não demonstrada" in graph.lower(),
    "COM descriptor CLSID and IID confirmed": all(
        x in com_contract for x in (
            "FCFB3D23-A0FA-1068-A738-08002B3371B5",
            "FCFB3D22-A0FA-1068-A738-08002B3371B5",
            "VB6.VBGlobal::Unload"
        )
    ),
    "graph identifies confirmed VBGlobal lifecycle call": all(
        x in graph for x in ("VB6.VBGlobal::Unload", "Unload(Me)", "ciclo de vida do formulário")
    ),
    "schema caveat preserves uncertainty": "não prova" in schema.lower(),
    "schema evidence records exact _TabCod DDL": all(
        x in schema.lower() for x in ("varchar(50) not null", "varchar(50) null", "sys.tables")
    ),
    "metadata-only SQL scope documented": "somente metadados" in schema.lower(),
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
    "UI test matrix covers attempt title": all(x in tests for x in ("UI-05", "UI-06", "UI-07")),
    "README documents source UI properties": all(
        x in readme for x in ("ClientWidth=3255", "StartUpPosition=2", "Tentativa")
    ),
    "Proc_9_2 state metadata names Tentativa": all(
        x in state_metadata for x in ("Proc_9_2_490AB0", "Tentativa", "00490B01")
    ),
    "Proc_9_2 records by-reference field offset": all(
        x in state_metadata for x in ("+0x34", "0x4002", "00490B2B")
    ),
    "Proc_9_2 records Variant array transfer without implementing it": all(
        x in state_metadata.lower() for x in ("rtcarray", "004dc038", "não foi adicionado código executável")
    ),
    "Proc_9_2 is not mislabeled as a persistence event": all(
        x in state_metadata for x in ("não classificar", "ReadProperties", "WriteProperties", "PropertyBag")
    ),
    "Proc_9_2 property-name literal occurs once in original export": original_form.count('; "Tentativa"') == 1,
    "original export confirms field offset and Variant move target": all(
        x in original_form for x in ("add edx, 00000034h", "mov ecx, 004DC038h", "__vbaVarMove")
    ),
    "state metadata distinguishes the three Tentativa roles": all(
        x in state_metadata for x in ("três aparições", "declaração", "string de apresentação", "literal de nome de propriedade")
    ),
    "Proc_9_2 transfer target and helper are Ghidra documented": all(
        x in state_metadata for x in ("00490B6D", "00490B70", "00490B75", "004DC038", "MSVBVM60.DLL!__vbaVarMove")
    ),
    "shared 004DC038 references are inventoried without semantic claims": all(
        x in state_metadata for x in ("nove referências de dados IN", "0047AC90", "004D8957", "semântica")
    ),
    "procedure cross-reference links state metadata": all(
        x in procedure_xref for x in ("FORM_STATE_METADATA.md", "004DC038", "Tentativa")
    ),
    "input provenance identifies GeraSenhaMetaNEW input BSTR": all(
        x in input_provenance for x in ("0048D794", "004DC188", "[ebp-58h]", "entrada textual")
    ),
    "input provenance corrects temporal source and excludes 0107": all(
        x in input_provenance for x in ("004DC284", "DateAdd", "0107", "terceiro argumento")
    ),
    "input provenance distinguishes the two runtime formatting calls and StrZero fallback": all(
        x in input_provenance for x in (
            "rtcStringBstr", "rtcBstrFromFormatVar", '"Modulo11"',
            "StrZero", "recuperação de erro", "RUNTIME_FORMAT_HELPER_AUDIT_2026-12-22.md"
        )
    ),
    "catalog dependency audit links the refined runtime format contract": all(
        x in catalog_dependencies for x in (
            "RUNTIME_FORMAT_HELPER_AUDIT_2026-12-22.md", "rtcStringBstr",
            "rtcBstrFromFormatVar", "não é, diretamente, a máscara final"
        )
    ),
    "input provenance explicitly rejects unvalidated credential generator": all(
        x in input_provenance for x in ("não um gerador", "Não foi implementado", "smNotConfigured")
    ),
    "catalog dependency audit records Cd_Meta and ULTIMO references": all(
        x in catalog_dependencies for x in ("00489E61", "Cd_Meta", "0048A27A", "ULTIMO")
    ),
    "catalog dependency audit traces final Variant operands": all(
        x in catalog_dependencies for x in ("var_8C", "var_7C", "var_CC", "004DC188", "sobrescrito")
    ),
    "catalog dependency audit keeps scaffold non-authenticating": all(
        x in catalog_dependencies for x in ("smNotConfigured", "não consulta o candidato", "Nenhuma consulta foi executada")
    ),
    "runtime format helper documents normal VB6 formatting path": all(
        token in format_helper_audit for token in (
            "rtcStringBstr", "rtcBstrFromFormatVar", "arg_10", "arg_C",
            "0048F532", "0048F56A", "0048F58C", "0041CCE8", "Modulo11"
        )
    ),
    "runtime format helper does not mislabel Modulo11 as final format mask": all(
        token in format_helper_audit for token in (
            '"Modulo11"', "não deve ser rotulado diretamente",
            "BSTR produzido por", "segundo Variant"
        )
    ),
    "runtime format helper separates StrZero error recovery": all(
        token in format_helper_audit for token in (
            "StrZero", "0048F5B3", "recuperação de erro", "não prova"
        )
    ),
    "runtime format helper documents Variant ByRef return": all(
        token in format_helper_audit for token in (
            "arg_8", "var_30", "0048F813", "Variant por referência"
        )
    ),
    "runtime format helper explicitly keeps scaffold non-authenticating": all(
        token in format_helper_audit for token in (
            "smNotConfigured", "Não há composição de credencial validada",
            "não foi observado"
        )
    ),
    "test matrix covers state metadata": all(
        x in tests for x in ("META-01", "META-02", "META-03", "META-04", "META-05", "META-06", "META-07")
    ),
}

failed = [name for name, ok in checks.items() if not ok]
for name, ok in checks.items():
    print(f"{'PASS' if ok else 'FAIL'}: {name}")
if failed:
    print(f"{len(failed)} check(s) failed", file=sys.stderr)
    raise SystemExit(1)
print(f"PASS: {len(checks)} offline scaffold checks")
