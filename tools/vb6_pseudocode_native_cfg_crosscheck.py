#!/usr/bin/env python3
"""Cross-check lexical pseudocode labels/edges against the independently built native x86 CFG."""
from __future__ import annotations
import argparse,csv,json,re
from pathlib import Path

def norm(value):
    return (value or "").upper().replace("0X","").replace("LOC_","").zfill(8)

def native_block_for(address, blocks):
    value=int(norm(address),16)
    matches=[]
    for block in blocks:
        start=int(norm(block["start"]),16)
        end=int(norm(block.get("end_exclusive") or block["start"]),16)
        if start <= value < end or (end == start and value == start):
            matches.append(block)
    return matches[0] if len(matches)==1 else None

def build(pseudocode,native,profiles):
    native_by_file={p["procedure_file"]:p for p in native.get("procedures",[])}
    results=[]
    for profile in profiles:
        name=profile["procedure_name"]; file=profile["listing_file"]
        p=next((x for x in pseudocode.get("rows",[]) if x["procedure_name"]==name),None)
        n=native_by_file.get(file)
        if p is None or n is None: raise ValueError(f"missing cross-layer procedure {name} / {file}")
        native_blocks=n.get("blocks",[])
        label_rows=[]
        for block in p["decomposition"]["blocks"]:
            if not block["label"]: continue
            va=norm(block["label"])
            mapped=native_block_for(va,native_blocks)
            label_rows.append({"label":va,"native_block_id":mapped["block_id"] if mapped else None})
        edge_rows=[]
        for block in p["decomposition"]["blocks"]:
            if not block["label"]: continue
            src=norm(block["label"]); src_block=native_block_for(src,native_blocks)
            for target_index,kind in zip(block["successors"],block["edge_kinds"]):
                target_label=p["decomposition"]["blocks"][target_index]["label"]
                dst=norm(target_label) if target_label else None
                dst_block=native_block_for(dst,native_blocks) if dst else None
                if kind in {"sequential","conditional_fallthrough"}:
                    status="FALLTHROUGH_NOT_COMPARED"
                elif src_block is None or dst_block is None:
                    status="UNMAPPED_LABEL"
                elif dst_block["block_id"] in src_block["successors"]:
                    status="NATIVE_EDGE_CONFIRMED"
                else:
                    status="NO_MATCHING_NATIVE_EDGE"
                edge_rows.append({"source_label":src,"target_label":dst or "",
                    "edge_kind":kind,"native_source_block_id":src_block["block_id"] if src_block else None,
                    "native_target_block_id":dst_block["block_id"] if dst_block else None,
                    "native_successor_ids":src_block["successors"] if src_block else [],
                    "status":status})
        matched=sum(x["native_block_id"] is not None for x in label_rows)
        results.append({"procedure_name":name,"listing_file":file,"native_start_va":norm(profile["procedure_start_va"]),
            "pseudocode_label_count":len(label_rows),"native_label_address_matches":matched,
            "native_label_address_unmatched":len(label_rows)-matched,
            "lexical_edge_count":len(edge_rows),
            "explicit_branch_edge_count":sum(x["edge_kind"] in {"goto","conditional_taken"} for x in edge_rows),
            "native_edge_confirmed_count":sum(x["status"]=="NATIVE_EDGE_CONFIRMED" for x in edge_rows),
            "native_edge_unmapped_count":sum(x["status"]=="UNMAPPED_LABEL" for x in edge_rows),
            "native_edge_divergent_count":sum(x["status"]=="NO_MATCHING_NATIVE_EDGE" for x in edge_rows),
            "labels":label_rows,"edges":edge_rows})
    return {"format":"vb6-aud-843-pseudocode-native-cfg-crosscheck-v1","procedure_count":len(results),
        "summary":{"pseudocode_labels":sum(x["pseudocode_label_count"] for x in results),
            "native_label_address_matches":sum(x["native_label_address_matches"] for x in results),
            "lexical_edges":sum(x["lexical_edge_count"] for x in results),
            "explicit_branch_edges":sum(x["explicit_branch_edge_count"] for x in results),
            "native_edges_confirmed":sum(x["native_edge_confirmed_count"] for x in results),
            "native_edges_unmapped":sum(x["native_edge_unmapped_count"] for x in results),
            "native_edges_divergent":sum(x["native_edge_divergent_count"] for x in results)},
        "procedures":results,"policy":["Address-to-native-block interval mapping and CFG successor membership are static corroboration only.",
        "UNMAPPED_LABEL and NO_MATCHING_NATIVE_EDGE are retained as discrepancies, not repaired.",
        "Pseudocode labels and native basic blocks are different abstractions; no semantic equivalence is claimed."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--pseudocode-json",required=True,type=Path); ap.add_argument("--native-cfg-json",required=True,type=Path)
    ap.add_argument("--profiles-csv",required=True,type=Path); ap.add_argument("--out-dir",required=True,type=Path); a=ap.parse_args()
    pc=json.loads(a.pseudocode_json.read_text(encoding="utf-8-sig")); nc=json.loads(a.native_cfg_json.read_text(encoding="utf-8-sig"))
    with a.profiles_csv.open(newline="",encoding="utf-8") as f: profiles=list(csv.DictReader(f))
    report=build(pc,nc,profiles); a.out_dir.mkdir(parents=True,exist_ok=True)
    (a.out_dir/"AUD-843-PSEUDOCODE-NATIVE-CFG-CROSSCHECK.json").write_text(json.dumps(report,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    fields=["procedure_name","listing_file","pseudocode_label_count","native_label_address_matches","native_label_address_unmatched","lexical_edge_count","explicit_branch_edge_count","native_edge_confirmed_count","native_edge_unmapped_count","native_edge_divergent_count"]
    with (a.out_dir/"AUD-843-PSEUDOCODE-NATIVE-CFG-CROSSCHECK.csv").open("w",newline="",encoding="utf-8-sig") as f:
        w=csv.DictWriter(f,fieldnames=fields); w.writeheader(); w.writerows([{k:p[k] for k in fields} for p in report["procedures"]])
    print(json.dumps(report["summary"],indent=2))
if __name__=="__main__": main()
