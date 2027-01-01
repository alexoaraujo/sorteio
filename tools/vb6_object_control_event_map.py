#!/usr/bin/env python3
"""Build lexical object/control/event/dependency maps without asserting VB6 designer facts."""
from __future__ import annotations
import argparse,csv,json,re
from collections import defaultdict,Counter
from pathlib import Path
PROC_PREFIX=re.compile(r"^(?:(?:Public|Private|Friend|Static)\s+)*(?:Sub|Function|Property\s+(?:Get|Let|Set))\s+([A-Za-z_][\w.]*)",re.I)
CONTROL_RE=re.compile(r"\b((?:cmd|txt|lbl|tmr|cbo|grd|chk|opt|fra|pic|img|lst|dtp|hsb|vsb|shp|lin|ole|tab|pnl)[A-Za-z0-9_]*)\b",re.I)
CALL_RE=re.compile(r"\b(?:call\s+)?([A-Za-z_][\w.$]*)\s*\(",re.I)
EVENT_SUFFIX=re.compile(r"_(?:Click|DblClick|KeyPress|KeyDown|KeyUp|Change|GotFocus|LostFocus|MouseDown|MouseUp|MouseMove|Timer|Load|Unload|Activate|Resize|Initialize|CloseUp|AfterDelete|HeadClick)$",re.I)
UNKNOWN_EVENT=re.compile(r"_UnknownEvent_\d+",re.I)
NON_CALLS={"if","while","for","select","with","sub","function","property","call","set","let","new","exit","do","loop","resume","goto"}

def build(listing):
    grouped=defaultdict(list); object_names=listing.get("objects",[])
    for p in listing.get("procedures",[]):
        grouped[p.get("object") or ""].append(p)
    results=[]; global_controls=Counter(); total_edges=0
    for obj in object_names:
        procs=grouped.get(obj,[])
        names={}
        for p in procs:
            m=PROC_PREFIX.match(p.get("signature",""))
            if m: names[m.group(1).lower()]=m.group(1)
        rows=[]; controls=Counter(); local_edges=[]
        for p in procs:
            sig=p.get("signature","")
            m=PROC_PREFIX.match(sig); name=m.group(1) if m else sig
            text=sig+"\n"+p.get("body","")
            refs=sorted(set(x for x in CONTROL_RE.findall(text)))
            controls.update(refs); global_controls.update((obj,x) for x in refs)
            calls=sorted(set(x for x in CALL_RE.findall(p.get("body","")) if x.lower() not in NON_CALLS))
            resolved=sorted(set(names[x.lower()] for x in calls if x.lower() in names))
            suffix=bool(EVENT_SUFFIX.search(name))
            unknown=bool(UNKNOWN_EVENT.search(name))
            rows.append({"procedure_name":name,"signature":sig,"address":p.get("address"),
                "address_source":p.get("address_source"),"listing_line_start":p.get("line_start"),
                "listing_line_end":p.get("line_end"),"event_suffix_candidate":suffix,
                "unknown_event_placeholder":unknown,"control_identifiers":refs,
                "lexical_call_tokens":calls,"same_object_procedure_call_candidates":resolved,
                "dispatch_status":"NOT_PROVEN_STATIC_LABEL_ONLY"})
            for target in resolved: local_edges.append({"caller":name,"callee_candidate":target,"evidence":"LEXICAL_CALL_TOKEN"})
        results.append({"object_name":obj,"object_kind_candidate":"PREFIX_ONLY_UNCONFIRMED",
            "procedure_count":len(rows),"procedure_rows":rows,
            "control_identifier_count":len(controls),"control_identifiers":[{"name":k,"lexical_occurrences":v} for k,v in sorted(controls.items())],
            "same_object_call_candidate_count":len(local_edges),"same_object_call_candidates":local_edges,
            "class_identity_status":"UNRESOLVED_WITHOUT_DESIGNER_OR_TYPELIB",
            "event_dispatch_status":"NOT_PROVEN_STATIC_LABELS_ONLY"})
        total_edges+=len(local_edges)
    return {"format":"vb6-aud-842-object-control-event-dependency-map-v1","object_count":len(results),
        "procedure_count":sum(x["procedure_count"] for x in results),"same_object_call_candidate_count":total_edges,
        "objects":results,"limitations":["Object types are inferred only from lexical names/prefixes.",
        "Control identifiers are text references, not designer declarations or control classes.",
        "Event suffixes and UnknownEvent labels do not prove runtime dispatch or connection points.",
        "Same-object calls are lexical name matches, not proof of exact native target or execution.",
        "No FRM/FRX designer, WithEvents declaration, IID, typelib interface, or property type is synthesized."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__); ap.add_argument("--listing-json",required=True,type=Path)
    ap.add_argument("--out-dir",required=True,type=Path); a=ap.parse_args()
    listing=json.loads(a.listing_json.read_text(encoding="utf-8-sig")); report=build(listing)
    a.out_dir.mkdir(parents=True,exist_ok=True)
    (a.out_dir/"AUD-842-OBJECT-CONTROL-EVENT-MAP.json").write_text(json.dumps(report,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    fields=["object_name","procedure_name","address","address_source","listing_line_start","listing_line_end","event_suffix_candidate","unknown_event_placeholder","control_identifiers","lexical_call_tokens","same_object_procedure_call_candidates","dispatch_status"]
    with (a.out_dir/"AUD-842-OBJECT-CONTROL-EVENT-MAP.csv").open("w",newline="",encoding="utf-8-sig") as f:
        w=csv.DictWriter(f,fieldnames=fields); w.writeheader()
        for obj in report["objects"]:
            for p in obj["procedure_rows"]:
                w.writerow({"object_name":obj["object_name"],**{k:";".join(map(str,p[k])) if isinstance(p[k],list) else p.get(k,"") for k in fields[1:]}})
    md=["# AUD-842 — Mapa lexical de objetos, controles, eventos e chamadas","","Este relatório não comprova designer, classe COM nem dispatch runtime.",""]
    for obj in report["objects"]:
        md += ["## "+obj["object_name"],"",f"Procedimentos: {obj['procedure_count']}; identificadores de controles: {obj['control_identifier_count']}; chamadas locais candidatas: {obj['same_object_call_candidate_count']}","",
            "Controles referenciados: "+(", ".join(x["name"] for x in obj["control_identifiers"]) or "nenhum"),""]
        for p in obj["procedure_rows"]:
            md.append(f"- {p['procedure_name']} | VA {p['address']} | evento candidato={p['event_suffix_candidate']} | UnknownEvent={p['unknown_event_placeholder']} | controles={', '.join(p['control_identifiers'])}")
        md.append("")
    (a.out_dir/"AUD-842-OBJECT-CONTROL-EVENT-MAP.md").write_text("\n".join(md),encoding="utf-8")
    print(json.dumps({"object_count":report["object_count"],"procedure_count":report["procedure_count"],
        "same_object_call_candidate_count":report["same_object_call_candidate_count"]},indent=2))
if __name__=="__main__": main()
