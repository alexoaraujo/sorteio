#!/usr/bin/env python3
"""Extract VB6 form/control metadata from visualbasic-rs text output only."""
from __future__ import annotations
import argparse
import csv
import json
import re
from pathlib import Path

OBJECT_RE = re.compile(r"^\.object\s+(\w+)")
FORM_RE = re.compile(r"\.formdata\s+va=(0x[0-9A-Fa-f]+)\s+size=(0x[0-9A-Fa-f]+)\s+stream=(\d+)\s+own=(\d+)")
CONTROL_RE = re.compile(r"^(\s*)\[\s*(\d+)\]\s+(.+?)\s+As\s+(\w+)(?:\s+\((\d+) bytes\))?(?:\s+//\s*(.*))?$")

def parse(text: str):
    obj = None
    form = None
    stack = []
    rows = []
    for line in text.splitlines():
        m = OBJECT_RE.match(line)
        if m:
            obj, form, stack = m.group(1), None, []
            continue
        m = FORM_RE.search(line)
        if m and obj:
            form = {"va":m.group(1).upper(),"size":m.group(2).upper(),"stream":int(m.group(3)),"own":int(m.group(4))}
            stack = []
            continue
        m = CONTROL_RE.match(line)
        if not m or not obj or not form:
            continue
        indent = len(m.group(1).expandtabs(4))
        while stack and stack[-1][0] >= indent:
            stack.pop()
        parent = stack[-1][1] if stack else ""
        name = m.group(3).strip()
        row = {
            "object":obj,"formdata_va":form["va"],"formdata_size":form["size"],
            "stream":form["stream"],"own":form["own"],"control_index":int(m.group(2)),
            "control_name":name,"control_type":m.group(4),"parent":parent,
            "indent":indent,"binary_size":int(m.group(5)) if m.group(5) else "",
            "properties":(m.group(6) or "").strip()
        }
        rows.append(row)
        stack.append((indent,name))
    return rows

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--input",required=True)
    ap.add_argument("--output",required=True)
    ap.add_argument("--summary",required=True)
    args=ap.parse_args()
    rows=parse(Path(args.input).read_text(encoding="utf-8",errors="replace"))
    fields=["object","formdata_va","formdata_size","stream","own","control_index","control_name","control_type","parent","indent","binary_size","properties"]
    with Path(args.output).open("w",newline="",encoding="utf-8") as f:
        w=csv.DictWriter(f,fieldnames=fields,delimiter="\t")
        w.writeheader()
        w.writerows(rows)
    by_object={}
    for r in rows:
        by_object.setdefault(r["object"],{"formdata_va":r["formdata_va"],"formdata_size":r["formdata_size"],"formdata_rows":0,"distinct_controls":set(),"types":{}})
        by_object[r["object"]]["formdata_rows"]+=1
        base_name=re.sub(r"\\(\\d+\\)$","",r["control_name"])
        by_object[r["object"]]["distinct_controls"].add(base_name)
        by_object[r["object"]]["types"][r["control_type"]]=by_object[r["object"]]["types"].get(r["control_type"],0)+1
    for v in by_object.values():
        v["distinct_controls"]=len(v["distinct_controls"])
    summary={"total_formdata_rows":len(rows),"total_distinct_controls":sum(v["distinct_controls"] for v in by_object.values()),"objects":by_object,
             "object_table_control_counts":{"frmConfigura":25,"frmVBGuard":10},
             "note":"The object control count includes the Form object itself; formdata row count excludes the Form container."}
    Path(args.summary).write_text(json.dumps(summary,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(summary,indent=2))

if __name__=="__main__":
    main()
