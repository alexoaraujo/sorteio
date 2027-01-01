#!/usr/bin/env python3
"""Emit conservative VB6 source candidates only for directly recognizable intrinsic calls."""
from __future__ import annotations
import argparse, json
from pathlib import Path

def normalize_address(value):
    raw=(value or "").strip().upper().removeprefix("0X")
    return raw.zfill(8) if raw else ""

def build(listing):
    rows=[]
    for p in listing.get("procedures", []):
        body=p.get("body","")
        executable=[]
        for raw in body.splitlines():
            s=raw.strip()
            if not s: continue
            import re
            s=re.sub(r"^loc_[0-9A-Fa-f]+:\s*", "", s)
            if not s or s.startswith("Dim ") or s.startswith("GoTo ") or s.startswith("Exit Sub") or s.startswith("End Sub") or (s.startswith("var_") and " = &H" in s):
                continue
            if s.startswith("'"): continue
            executable.append(s)
        # VB6 Form.PrintForm is a known intrinsic method; decompiler-supplied
        # register operands are not source arguments and are intentionally discarded.
        if len(executable)==1 and executable[0].startswith("call Me.PrintForm("):
            sig=p.get("signature","").split(" '",1)[0].strip()
            if sig.lower() != "private sub cmdimprimir_click()":
                continue
            rows.append({
                "object":p.get("object",""),"signature":sig,
                "procedure_address":normalize_address(p.get("address","")),
                "listing_line_start":p.get("line_start"),
                "evidence_statement":executable[0],
                "candidate_source":"Private Sub cmdImprimir_Click()\n    Me.PrintForm\nEnd Sub",
                "confidence":"MEDIUM",
                "status":"CANDIDATE_INTRINSIC_CALL_NOT_NATIVE_SEMANTICS_PROVEN",
                "assumptions":["Object is a VB6 Form-compatible object; inventory naming alone does not prove designer class identity.",
                    "PrintForm is the VB6 Form intrinsic; apparent register operands in the decompiler listing are not treated as source arguments."],
                "not_proven":["Native call target and exact runtime behavior have not been independently disassembled for this procedure.",
                    "No original FRM/VBP designer metadata is available here.",
                    "This candidate is not yet included in the editable reconstruction project."]
            })
    return {"format":"vb6-aud-845-conservative-source-candidates-v1",
        "candidate_count":len(rows),"procedure_count":len(listing.get("procedures",[])),
        "policy":["Only one-statement, explicitly recognized VB6 intrinsic procedures are emitted.",
            "Decompiler register operands are never copied as VB6 parameters.",
            "No types, parameters, event bindings, or COM identities are invented.",
            "Candidate output is not a compilability or semantic-equivalence claim."],"candidates":rows}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--listing-json",required=True,type=Path); ap.add_argument("--out-dir",required=True,type=Path)
    a=ap.parse_args(); report=build(json.loads(a.listing_json.read_text(encoding="utf-8-sig")))
    a.out_dir.mkdir(parents=True,exist_ok=True)
    (a.out_dir/"AUD-845-CONSERVATIVE-SOURCE-CANDIDATES.json").write_text(json.dumps(report,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    md=["# AUD-845 — Candidatos conservadores de fonte VB6","","Apenas padrões intrínsecos reconhecidos e de baixa ambiguidade são convertidos em candidatos. Não é prova de equivalência nem compilabilidade.","",f"Procedimentos examinados: {report['procedure_count']}",f"Candidatos emitidos: {report['candidate_count']}",""]
    for c in report["candidates"]:
        md += [f"## {c['object']}.{c['signature']}",f"- VA: {c['procedure_address']}",f"- Confiança: {c['confidence']} ({c['status']})","", "~~~vb",c["candidate_source"],"~~~","", "### Evidência",f"`{c['evidence_statement']}`","", "### Limites"]+[f"- {x}" for x in c["not_proven"]]+[""]
    (a.out_dir/"AUD-845-CONSERVATIVE-SOURCE-CANDIDATES.md").write_text("\n".join(md),encoding="utf-8")
    print(json.dumps({"procedure_count":report["procedure_count"],"candidate_count":report["candidate_count"],
        "candidates":[{"object":c["object"],"signature":c["signature"],"address":c["procedure_address"]} for c in report["candidates"]]},indent=2))
if __name__=="__main__": main()
