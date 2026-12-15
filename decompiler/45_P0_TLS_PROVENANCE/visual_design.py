#!/usr/bin/env python3
"""Catalog recovered FRM hierarchy, declared types, property names and array indices."""
import argparse,collections,json,pathlib,re,subprocess,sys
ROOT=pathlib.Path(__file__).resolve().parents[2];D=ROOT/"decompiler"
sys.path.insert(0,str(D/"35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage,blob,require
def parse(path):
    # Separate nested BeginProperty blocks from controls and stop at root End.
    stack=[];props=[];nodes=[];started=False
    for line in path.read_bytes().decode("latin-1").splitlines():
        s=line.strip()
        m=re.fullmatch(r"Begin\s+(\S+)\s+(\w+)",s,re.I)
        if m:
            require(not props,"unexpected control in property block")
            started=True
            node={"id":len(nodes),"type":m[1],"name":m[2],"parent_id":stack[-1]["id"] if stack else None,"properties":[],"geometry":{},"index":None}
            nodes.append(node);stack.append(node);continue
        if not started:continue
        m=re.match(r"BeginProperty\s+(\w+)",s,re.I)
        if m:props.append(m[1]);continue
        if s.lower()=="endproperty":
            require(bool(props),"property nesting");props.pop();continue
        if s.lower()=="end":
            require(bool(stack) and not props,"control nesting")
            stack.pop()
            if not stack:break
            continue
        if not stack:continue
        m=re.match(r"^(\w+)\s*=\s*(.*)$",s)
        if m:
            key,val=m[1],m[2];node=stack[-1];node["properties"].append(".".join(props+[key]))
            if not props and key.lower() in ("left","top","width","height","clientwidth","clientheight","index"):
                num=re.match(r"^-?\d+\b",val)
                if num:
                    if key.lower()=="index":node["index"]=int(num[0])
                    else:node["geometry"][key]=int(num[0])
    require(started and not stack and not props,"balanced design "+path.name)
    return nodes
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    subprocess.run([sys.executable,str(D/"44_P0_TLS_CALLERS/controls.py"),"--out",str(out/"original")],check=True,stdout=subprocess.DEVNULL)
    orig=json.loads((out/"original/controlinfo_nine_forms.json").read_text())
    exe=PEImage(D/"sorteio_original/Sorteio.exe")
    require(blob(exe)=="5019e05de395fb5f3878bb2cc6ec959b7fc03f49","original")
    groups=collections.defaultdict(list)
    for row in orig:
        if row["kind"]=="control":groups[row["form"]].append(row)
    forms=[];catalog=[];types=collections.Counter();guid_to_types=collections.defaultdict(set)
    for form,rs in sorted(groups.items()):
        nodes=parse(D/"02_CODIGO_RECUPERADO"/(form+".frm"))
        require(nodes[0]["name"].casefold()==form.casefold(),"form root")
        byname=collections.defaultdict(list)
        for n in nodes[1:]:byname[n["name"].casefold()].append(n);types[n["type"]]+=1
        for r in rs:
            matches=byname[r["control_name"].casefold()]
            require(matches,"original name missing")
            # Raw descriptor bytes remain opaque; no IID/CLSID assignment.
            raw=exe.read_raw(int(r["raw_words"][2],16),16).hex()
            decl_types=sorted({n["type"] for n in matches})
            guid_to_types[raw].update(decl_types)
            catalog.append({"form":form,"name":r["control_name"],"controlinfo_va":r["controlinfo_va"],"descriptor_prefix_raw":raw,"designer_types":decl_types,"instances":matches})
        forms.append({"form":form,"named_original_controls":len(rs),"designer_instances":len(nodes)-1,"unique_designer_names":len(byname),"array_names":sum(len(v)>1 or any(n["index"] is not None for n in v) for v in byname.values()),"indexed_instances":sum(n["index"] is not None for n in nodes[1:]),"nested_instances":sum(n["parent_id"]!=0 for n in nodes[1:]),"property_assignments":sum(len(n["properties"]) for n in nodes),"designer_only_names":sorted(set(byname)-{r["control_name"].casefold() for r in rs})})
    require(len(catalog)==170 and len(forms)==9,"coverage")
    summary={"status":"PASS_NINE_FORM_DESIGN_HIERARCHY","forms":forms,"catalog_named_controls":len(catalog),"designer_instances":sum(x["designer_instances"] for x in forms),"array_names":sum(x["array_names"] for x in forms),"indexed_instances":sum(x["indexed_instances"] for x in forms),"nested_instances":sum(x["nested_instances"] for x in forms),"property_assignments":sum(x["property_assignments"] for x in forms),"designer_type_count":len(types),"designer_types":dict(sorted(types.items())),"descriptor_prefix_groups":len(guid_to_types),"ambiguous_descriptor_prefix_groups":sum(len(v)>1 for v in guid_to_types.values()),"scope":"recovered FRM declarations cross-joined by original ControlInfo name; property values not verified against native serialized resources","visual_equivalence":False}
    (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    (out/"design_catalog.json").write_text(json.dumps(catalog,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
