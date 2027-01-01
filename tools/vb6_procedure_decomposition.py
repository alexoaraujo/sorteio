#!/usr/bin/env python3
"""Evidence-only lexical decomposition of selected VB6 decompiler procedures."""
from __future__ import annotations
import argparse, csv, json, re
from pathlib import Path
LABEL_RE=re.compile(r"^\s*loc_([0-9A-Fa-f]{6,16})\s*:\s*(.*)$",re.I)
TARGET_RE=re.compile(r"\b(?:GoTo|Go\s+To)\s+loc_([0-9A-Fa-f]{6,16})",re.I)
COND_RE=re.compile(r"^\s*If\b.*?\bThen\s+(?:GoTo|Go\s+To)\s+loc_([0-9A-Fa-f]{6,16})",re.I)
CALL_RE=re.compile(r"\b(?:call\s+)?([A-Za-z_][\w.$]*|__vba\w+|Proc_[0-9A-Fa-f]+)\s*\(",re.I)
VAR_RE=re.compile(r"\bvar_[0-9A-Fa-f]+\b",re.I)
ASSIGN_RE=re.compile(r"^\s*(?:Set\s+)?([A-Za-z_%][\w.%]*)\s*=",re.I)
TERM_RE=re.compile(r"^\s*(?:Exit\s+(?:Sub|Function|Property)|End\s+(?:Sub|Function|Property))\b",re.I)
RESUME_RE=re.compile(r"^\s*Resume(?:\s+(?:Next|loc_[0-9A-Fa-f]+))?\s*$",re.I)
ON_ERROR_RE=re.compile(r"\bOn\s+Error\b",re.I)
NON_CALLS={"if","while","for","select","with","sub","function","property","call","set","let","new","exit","do","loop","resume","goto"}

def norm(value):
    return (value or "").strip().upper().removeprefix("0X").zfill(8)

def decompose_body(body,source_line_start):
    blocks=[]; current=None
    def begin(label,line_no):
        nonlocal current
        if current is not None: blocks.append(current)
        current={"label":label,"source_line_start":line_no,"source_line_end":line_no,"lines":[]}
    for offset,raw in enumerate(body.splitlines()):
        line_no=int(source_line_start)+offset+1
        m=LABEL_RE.match(raw)
        if m:
            begin(m.group(1).upper(),line_no)
            if m.group(2).strip(): current["lines"].append(m.group(2).strip())
        else:
            if current is None: begin(None,line_no)
            current["lines"].append(raw.strip()); current["source_line_end"]=line_no
    if current is not None: blocks.append(current)
    label_index={b["label"]:i for i,b in enumerate(blocks) if b["label"]}
    output=[]; unresolved=[]; unresolved_resumes=[]
    for i,b in enumerate(blocks):
        lines=[x for x in b["lines"] if x]; joined="\n".join(lines)
        conditional=unconditional=None
        for line in lines:
            m=COND_RE.match(line)
            if m: conditional=m.group(1).upper()
            elif unconditional is None and (m:=TARGET_RE.search(line)): unconditional=m.group(1).upper()
        terminal=any(TERM_RE.match(x) for x in lines); resume=any(RESUME_RE.match(x) for x in lines)
        if resume: unresolved_resumes.append(i)
        target=conditional or unconditional; successors=[]; kinds=[]
        if target:
            if target in label_index:
                successors.append(label_index[target]); kinds.append("conditional_taken" if conditional else "goto")
            else: unresolved.append({"block_index":i,"target_label":target})
        if conditional and i+1<len(blocks):
            successors.append(i+1); kinds.append("conditional_fallthrough")
        elif not conditional and not unconditional and not terminal and not resume and i+1<len(blocks):
            successors.append(i+1); kinds.append("sequential")
        calls=[m.group(1) for m in CALL_RE.finditer(joined) if m.group(1).lower() not in NON_CALLS]
        assignments=[m.group(1) for x in lines if (m:=ASSIGN_RE.match(x))]
        output.append({"block_index":i,"label":b["label"],"source_line_start":b["source_line_start"],
            "source_line_end":b["source_line_end"],"raw_lines":lines,"text":joined,"successors":successors,
            "edge_kinds":kinds,"branch_kind":"conditional" if conditional else "goto" if unconditional else
            "terminal" if terminal else "resume" if resume else "fallthrough","branch_target_label":target,
            "call_tokens":calls,"assignment_targets":assignments,"temporary_variables":sorted(set(VAR_RE.findall(joined))),
            "has_on_error_statement":any(ON_ERROR_RE.search(x) for x in lines)})
    return {"block_count":len(output),"edge_count":sum(len(x["successors"]) for x in output),
        "blocks":output,"unresolved_branch_targets":unresolved,"unresolved_resume_blocks":unresolved_resumes,
        "limitations":["Lexical blocks are not the native-instruction CFG.","Conditions and statements are preserved; business meaning is not inferred.",
        "Resume and On Error semantics are not expanded into exception-flow edges.","Calls and assignments are lexical observations, not proven runtime effects."]}

def build(listing,profiles):
    rows=[]
    for profile in profiles:
        start=norm(profile.get("procedure_start_va"))
        matches=[p for p in listing.get("procedures",[]) if norm(p.get("address"))==start]
        if len(matches)!=1: raise ValueError(f"{profile.get('procedure_name')}: expected one listing match at {start}, got {len(matches)}")
        proc=matches[0]
        if proc.get("object")!="frmProgramacao": raise ValueError(f"{profile['procedure_name']}: unexpected object {proc.get('object')}")
        if profile.get("procedure_name") not in proc.get("signature",""): raise ValueError(f"{profile['procedure_name']}: signature mismatch")
        dec=decompose_body(proc.get("body",""),proc.get("line_start",1))
        rows.append({"procedure_name":profile["procedure_name"],"object":proc["object"],"native_start_va":start,
            "native_end_exclusive_va":norm(profile.get("procedure_end_exclusive_va")),"listing_signature":proc.get("signature",""),
            "listing_address_source":proc.get("address_source",""),"listing_line_start":proc.get("line_start"),
            "listing_line_end":proc.get("line_end"),"procedure_block_count":dec["block_count"],
            "procedure_edge_count":dec["edge_count"],"procedure_unresolved_branch_target_count":len(dec["unresolved_branch_targets"]),
            "decomposition":dec,"confidence":{"native_interval":"CORRELATED_WITH_AUD-834_AND_AUD-835",
            "block_boundaries":"LEXICAL_LABELS_AND_BRANCH_STATEMENTS","branch_edges":"LEXICAL_TARGETS_ONLY",
            "call_targets":"LEXICAL_NAMES_ONLY","exception_flow":"NOT_MODELED","business_semantics":"NOT_INFERRED"},
            "reconstruction_status":"STRUCTURAL_PSEUDOCODE_DECOMPOSITION_NOT_CANONICAL_VB6"})
    return {"format":"vb6-aud-840-structural-procedure-decomposition-v1","procedure_count":len(rows),
        "source_listing_format":listing.get("format",""),"rows":rows,
        "limitations":["No executable VB6 source is produced.","Native CFG and pseudocode lexical blocks are separate evidence layers.",
        "No parameter types, COM targets, event names, or runtime semantics are invented."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--listing-json",required=True,type=Path); ap.add_argument("--profiles-csv",required=True,type=Path)
    ap.add_argument("--out-dir",required=True,type=Path); args=ap.parse_args()
    listing=json.loads(args.listing_json.read_text(encoding="utf-8-sig"))
    with args.profiles_csv.open(newline="",encoding="utf-8") as f: profiles=list(csv.DictReader(f))
    report=build(listing,profiles); args.out_dir.mkdir(parents=True,exist_ok=True)
    (args.out_dir/"AUD-840-PROCEDURE-STRUCTURAL-DECOMPOSITION.json").write_text(json.dumps(report,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    fields=["procedure_name","object","native_start_va","block_index","label","source_line_start","source_line_end","branch_kind","branch_target_label","successors","edge_kinds","call_tokens","assignment_targets","temporary_variables"]
    with (args.out_dir/"AUD-840-PROCEDURE-BLOCKS.csv").open("w",newline="",encoding="utf-8-sig") as f:
        w=csv.DictWriter(f,fieldnames=fields); w.writeheader()
        for row in report["rows"]:
            for b in row["decomposition"]["blocks"]:
                w.writerow({"procedure_name":row["procedure_name"],"object":row["object"],"native_start_va":row["native_start_va"],
                    **{k:";".join(map(str,b[k])) if isinstance(b[k],list) else b[k] for k in fields[3:]}})
    md=["# AUD-840 — Decomposição estrutural dos procedimentos","","Blocos lexicais de pseudocódigo; não equivalem ao CFG nativo nem a código VB6 canônico.",""]
    for row in report["rows"]:
        md += ["## "+row["procedure_name"],"",f"Intervalo nativo: {row['native_start_va']}–{row['native_end_exclusive_va']}",
            f"Blocos: {row['procedure_block_count']}; arestas lexicais: {row['procedure_edge_count']}",
            f"Alvos não resolvidos: {row['procedure_unresolved_branch_target_count']}",""]
        for b in row["decomposition"]["blocks"]:
            md += [f"### Bloco {b['block_index']} — {b['label'] or 'entrada'}",
                f"Linhas: {b['source_line_start']}–{b['source_line_end']}; fluxo: {b['branch_kind']}; sucessores: {b['successors']}",
                "Chamadas: "+(", ".join(b["call_tokens"]) or "nenhuma"),
                "Atribuições: "+(", ".join(b["assignment_targets"]) or "nenhuma"),"",b["text"],""]
    (args.out_dir/"AUD-840-PROCEDURE-STRUCTURAL-DECOMPOSITION.md").write_text("\n".join(md),encoding="utf-8")
    print(json.dumps({"procedure_count":len(report["rows"]),"block_count":sum(x["procedure_block_count"] for x in report["rows"]),
        "edge_count":sum(x["procedure_edge_count"] for x in report["rows"])},indent=2))
if __name__=="__main__": main()
