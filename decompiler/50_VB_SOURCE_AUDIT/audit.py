#!/usr/bin/env python3
"""Static byte and source audit; never executes VB6, COM, SQL or sample scripts."""
import argparse, ast, collections, csv, hashlib, io, json, pathlib, re, subprocess
ROOT=pathlib.Path(__file__).resolve().parents[2]
PREFIX="decompiler/vb decompiler/"
DECL=re.compile(r"^\s*(?:(?:Public|Private|Friend|Static)\s+)*(Sub|Function|Property\s+(?:Get|Let|Set))\s+(\w+)",re.I)
END=re.compile(r"^\s*End\s+(Sub|Function|Property)\b",re.I)
RES=re.compile(r'"([^"]+\.(?:frx|dsx))":([0-9A-F]+)\b',re.I)
def git(*args):
    return subprocess.check_output(["git",*args],cwd=ROOT)
def scan(commit):
    tree={}
    for x in git("ls-tree","-rz",commit).split(b"\0"):
        if not x: continue
        meta,path=x.split(b"\t",1)
        mode,typ,sha=meta.decode().split()
        if typ=="blob": tree[path.decode("utf-8")]=sha
    paths={p:s for p,s in tree.items() if p.startswith(PREFIX)}
    cache={}
    def data(path):
        sha=tree[path]
        if sha not in cache:
            b=git("cat-file","blob",sha)
            header=f"blob {len(b)}\0".encode()
            h=hashlib.sha1 if len(sha)==40 else hashlib.sha256
            assert h(header+b).hexdigest()==sha
            cache[sha]=b
        return cache[sha]
    def decode(b):
        for encoding in ("utf-8-sig","cp1252","latin-1"):
            try: return b.decode(encoding)
            except UnicodeDecodeError: pass
        raise AssertionError("decoder")
    by_lower={p.casefold():p for p in tree}
    def local(base,rel):
        import posixpath
        return by_lower.get(posixpath.normpath(posixpath.join(posixpath.dirname(base),rel.replace("\\","/"))).casefold())
    inventory=[]; sources=[]; issues=[]; resources=[]
    for p,sha in sorted(paths.items()):
        b=data(p); ext=pathlib.PurePosixPath(p).suffix.lower()
        record={"path":p,"git_blob":sha,"sha256":hashlib.sha256(b).hexdigest(),"bytes":len(b),"extension":ext,"issues":[]}
        def flag(kind):
            record["issues"].append(kind);issues.append({"path":p,"kind":kind})
        if not b: flag("empty")
        if ext in (".json",".csv",".py",".md",".txt",".bas",".frm",".dsr",".cls",".ctl",".vbp",".sql"):
            s=decode(b)
            if ext==".json":
                try: json.loads(s)
                except ValueError: flag("invalid_json")
            if ext==".py":
                try: ast.parse(s)
                except SyntaxError: flag("invalid_python")
            if ext==".csv":
                try:
                    dialect=csv.Sniffer().sniff(s[:8192],delimiters=",;\t")
                    widths=collections.Counter(len(r) for r in csv.reader(io.StringIO(s),dialect) if r)
                    if len(widths)>1: flag("csv_variable_width")
                except csv.Error: flag("csv_dialect_review")
            if ext in (".bas",".frm",".dsr",".cls",".ctl"):
                lines=s.splitlines(); names=[]; stack=[]; bad=0
                for n,line in enumerate(lines,1):
                    m=DECL.match(line); e=END.match(line)
                    if m:
                        kind=m.group(1).split()[0].lower()
                        if stack: bad+=1
                        stack.append(kind);names.append(m.group(2))
                    if e:
                        if not stack or stack[-1]!=e.group(1).lower(): bad+=1
                        else: stack.pop()
                    if not line.lstrip().startswith("'"):
                        for ref in RES.finditer(line):
                            target=local(p,ref.group(1)); offset=int(ref.group(2),16)
                            valid=target is not None and offset<len(data(target))
                            resources.append({"path":p,"line":n,"target":target,"offset":offset,"within_file":valid})
                            if not valid: flag("resource_offset_or_file_invalid")
                if stack or bad: flag("procedure_block_review")
                sources.append({"path":p,"lines":len(lines),"procedures":len(names),"procedure_names":names,
                    "unknown_vtable_lines":sum(bool(re.search(r"\bUnknown_VTable_Call\b",x,re.I)) for x in lines),
                    "unknown_event_names":sum("unknownevent_" in x.lower() for x in names),
                    "option_explicit":any(re.match(r"^\s*Option Explicit\b",x,re.I) for x in lines),
                    "main_declarations":sum(x.lower()=="main" for x in names)})
        inventory.append(record)
    vbp=PREFIX+"Project.vbp"; v=decode(data(vbp)); linked=[]; missing=[]; references=[]
    for line in v.splitlines():
        m=re.match(r"^(Form|Module|Class|Designer|UserControl)\s*=\s*(.*)$",line,re.I)
        if m:
            rel=m.group(2).split(";")[-1].strip(); target=local(vbp,rel)
            if target: linked.append(target)
            else: missing.append(rel)
        if line.lower().startswith("reference="):
            parts=line.split("#")
            if len(parts)>=5: references.append({"path":parts[-2],"exists":local(vbp,parts[-2]) is not None})
    active=[s for s in sources if s["path"] in linked]
    catalog=list(csv.DictReader(io.StringIO(decode(data(PREFIX+"MAPA_PROCEDIMENTOS_142.csv")))))
    lookup={s["path"]:{n.casefold() for n in s["procedure_names"]} for s in active}
    matched=[]; unmatched=[]
    for row in catalog:
        m=DECL.match(row["declaracao_export"])
        dest=PREFIX+row["arquivo_vb"]
        (matched if m and m.group(2).casefold() in lookup.get(dest,set()) else unmatched).append(row["va"])
    mirrors={}
    for group in ("02_CODIGO_RECUPERADO","15_SORTEIO_EXE"):
        base="decompiler/"+group+"/"; mirror=PREFIX+"REFERENCIAS/"+group+"/"
        a={p[len(base):]:s for p,s in tree.items() if p.startswith(base)}
        b={p[len(mirror):]:s for p,s in tree.items() if p.startswith(mirror)}
        mirrors[group]={"canonical":len(a),"mirror":len(b),"same":sum(b.get(p)==s for p,s in a.items()),
            "missing":sorted(a.keys()-b.keys()),"different":sorted(p for p in a.keys()&b.keys() if a[p]!=b[p]),"extra":sorted(b.keys()-a.keys())}
    summary={"commit":commit,"files":len(paths),"unique_blobs":len(set(paths.values())),"bytes":sum(x["bytes"] for x in inventory),
        "all_git_hashes_verified":True,"linked_sources":len(active),"missing_source_paths":missing,"reference_paths":references,
        "active_procedures":sum(s["procedures"] for s in active),"active_source_lines":sum(s["lines"] for s in active),
        "active_unknown_vtable_lines":sum(s["unknown_vtable_lines"] for s in active),
        "active_unknown_event_names":sum(s["unknown_event_names"] for s in active),
        "active_option_explicit":sum(s["option_explicit"] for s in active),"main_declarations":sum(s["main_declarations"] for s in active),
        "active_resource_refs":sum(r["path"] in linked for r in resources),
        "active_invalid_resource_refs":sum(r["path"] in linked and not r["within_file"] for r in resources),
        "catalog_rows":len(catalog),"catalog_unique_va":len({r["va"] for r in catalog}),"catalog_name_matches":len(matched),"catalog_unmatched_va":unmatched,
        "mirrors":mirrors,"issues_by_kind":dict(collections.Counter(r["kind"] for r in issues)),
        "history_files":sum(p.startswith(PREFIX+"HISTORICO/") for p in paths),"compiled":False,"executed":False,"semantic_equivalence":False}
    # Source names are internal inventory only; never emit file contents, SQL or credentials.
    return {"summary":summary,"inventory":inventory,"sources":[{k:v for k,v in s.items() if k!="procedure_names"} for s in sources],"resources":resources,"issues":issues}
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--baseline",required=True);ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    a.out.mkdir(parents=True,exist_ok=False)
    before=scan(a.baseline); after=scan("HEAD")
    for name,report in (("baseline",before),("current",after)):
        (a.out/(name+".json")).write_text(json.dumps(report,indent=2)+"\n")
        print(name.upper(),json.dumps(report["summary"],separators=(",",":")))
    assert before["summary"]["files"]==787
    s=after["summary"]
    assert not s["missing_source_paths"] and all(r["exists"] for r in s["reference_paths"])
    assert all(not m["missing"] and not m["different"] and not m["extra"] for m in s["mirrors"].values())
    assert s["catalog_rows"]==s["catalog_unique_va"]==142
    old={r["path"]:r["git_blob"] for r in before["inventory"] if "/HISTORICO/" in r["path"]}
    new={r["path"]:r["git_blob"] for r in after["inventory"] if "/HISTORICO/" in r["path"]}
    assert old==new and len(old)==32
    for issue in after["issues"]: print("ISSUE",json.dumps(issue,separators=(",",":")))
    for source in after["sources"]:
        if source["path"].count("/")==2: print("ACTIVE_SOURCE",json.dumps(source,separators=(",",":")))
    com=ROOT/"decompiler/02_CODIGO_RECUPERADO/COM/INVENTARIO_BINARIOS.csv"
    with com.open(encoding="utf-8",newline="") as f:
        reader=csv.DictReader(f,delimiter=";",strict=True); rows=list(reader)
        assert len(reader.fieldnames)==13 and len(rows)==31
    original=ROOT/"decompiler/sorteio_original"
    originals={p.name.casefold():p for p in original.iterdir() if p.is_file()}
    for row in rows:
        assert None not in row and None not in row.values()
        p=originals[row["arquivo"].casefold()]
        assert p.stat().st_size==int(row["bytes"])
        assert git("rev-parse","HEAD:"+p.relative_to(ROOT).as_posix()).decode().strip()==row["git_blob_sha"]
    print("COM_INVENTORY_OK",len(rows))
    print("VB_STATIC_AUDIT_PASS")
if __name__=="__main__": main()
