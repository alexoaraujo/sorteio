#!/usr/bin/env python3
"""Classify observed pseudocode statements into conservative VB6 reconstruction evidence."""
from __future__ import annotations
import argparse,csv,json,re
from pathlib import Path
IF_GOTO=re.compile(r"^\s*If\s+(.*?)\s+Then\s+(?:GoTo|Go\s+To)\s+(loc_[0-9A-Fa-f]+)\s*$",re.I)
GOTO=re.compile(r"^\s*(?:GoTo|Go\s+To)\s+(loc_[0-9A-Fa-f]+)\s*$",re.I)
ASSIGN=re.compile(r"^\s*(?:Set\s+)?([A-Za-z_%][\w.%]*)\s*=\s*(.*?)\s*$",re.I)
RESUME=re.compile(r"^\s*Resume(?:\s+.*)?$",re.I)
ON_ERROR=re.compile(r"^\s*On\s+Error\b",re.I)
EXIT=re.compile(r"^\s*(?:Exit\s+(?:Sub|Function|Property)|End\s+(?:Sub|Function|Property))\b",re.I)
CALL=re.compile(r"^\s*(?:call\s+)?([A-Za-z_][\w.$]*)\s*\(",re.I)

def classify(line):
    s=line.strip()
    if not s: return {"kind":"EMPTY","confidence":"OBSERVED"}
    if (m:=IF_GOTO.match(s)): return {"kind":"CONDITIONAL_GOTO","condition":m.group(1),"target":m.group(2),"confidence":"LEXICAL"}
    if (m:=GOTO.match(s)): return {"kind":"GOTO","target":m.group(1),"confidence":"LEXICAL"}
    if ON_ERROR.match(s): return {"kind":"ERROR_MODE_DIRECTIVE","confidence":"OBSERVED_SEMANTICS_UNRESOLVED"}
    if RESUME.match(s): return {"kind":"RESUME","confidence":"OBSERVED_DESTINATION_UNRESOLVED"}
    if EXIT.match(s): return {"kind":"PROCEDURE_TERMINATOR","confidence":"LEXICAL"}
    if (m:=ASSIGN.match(s)): return {"kind":"ASSIGNMENT","target":m.group(1),"expression":m.group(2),"confidence":"LEXICAL_EXPRESSION_UNVERIFIED"}
    if (m:=CALL.match(s)): return {"kind":"CALL_EXPRESSION","callee":m.group(1),"confidence":"LEXICAL_TARGET_UNVERIFIED"}
    return {"kind":"OPAQUE_STATEMENT","confidence":"UNCLASSIFIED_PRESERVE_VERBATIM"}

def build(report):
    procedures=[]
    for proc in report.get("rows",[]):
        statements=[]
        for block in proc["decomposition"]["blocks"]:
            for offset,line in enumerate(block["raw_lines"]):
                item={"procedure_name":proc["procedure_name"],"native_start_va":proc["native_start_va"],
                    "block_index":block["block_index"],"block_label":block["label"],
                    "source_line":block["source_line_start"]+offset,"raw_statement":line}
                item.update(classify(line)); statements.append(item)
        procedures.append({"procedure_name":proc["procedure_name"],"native_start_va":proc["native_start_va"],
            "native_end_exclusive_va":proc["native_end_exclusive_va"],"statement_count":len(statements),
            "statements":statements,"status":"EVIDENCE_CLASSIFICATION_NOT_EXECUTABLE_VB6"})
    return {"format":"vb6-aud-841-statement-evidence-map-v1","procedure_count":len(procedures),
        "statement_count":sum(x["statement_count"] for x in procedures),"procedures":procedures,
        "policy":["Raw statement text is always preserved.","No parameter declarations or data types are synthesized.",
        "Calls are not renamed or bound to COM interfaces without independent evidence.",
        "Opaque statements remain opaque; this map is not compilable VB6 source."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__); ap.add_argument("--input-json",required=True,type=Path)
    ap.add_argument("--out-dir",required=True,type=Path); a=ap.parse_args()
    source=json.loads(a.input_json.read_text(encoding="utf-8-sig")); result=build(source)
    a.out_dir.mkdir(parents=True,exist_ok=True)
    (a.out_dir/"AUD-841-VB6-STATEMENT-EVIDENCE-MAP.json").write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    fields=["procedure_name","native_start_va","block_index","block_label","source_line","kind","confidence","target","callee","assignment_target","raw_statement"]
    with (a.out_dir/"AUD-841-VB6-STATEMENT-EVIDENCE-MAP.csv").open("w",newline="",encoding="utf-8-sig") as f:
        w=csv.DictWriter(f,fieldnames=fields); w.writeheader()
        for p in result["procedures"]:
            for s in p["statements"]:
                w.writerow({"procedure_name":s["procedure_name"],"native_start_va":s["native_start_va"],
                    "block_index":s["block_index"],"block_label":s["block_label"],"source_line":s["source_line"],
                    "kind":s["kind"],"confidence":s["confidence"],"target":s.get("target",""),
                    "callee":s.get("callee",""),"assignment_target":s.get("target","") if s["kind"]=="ASSIGNMENT" else "",
                    "raw_statement":s["raw_statement"]})
    md=["# AUD-841 — Mapa de evidências por instrução de pseudocódigo","","Não é código-fonte VB6 compilável. Cada statement conserva o texto de origem.",""]
    for p in result["procedures"]:
        md += ["## "+p["procedure_name"],"",f"Intervalo: {p['native_start_va']}–{p['native_end_exclusive_va']}; statements: {p['statement_count']}",""]
        for s in p["statements"]:
            md.append(f"- Linha {s['source_line']} | {s['kind']} | {s['confidence']} | {s['raw_statement']}")
        md.append("")
    (a.out_dir/"AUD-841-VB6-STATEMENT-EVIDENCE-MAP.md").write_text("\n".join(md),encoding="utf-8")
    print(json.dumps({"procedure_count":result["procedure_count"],"statement_count":result["statement_count"]},indent=2))
if __name__=="__main__": main()
