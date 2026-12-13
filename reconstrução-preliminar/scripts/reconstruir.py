#!/usr/bin/env python3
"""Materializacao forense offline; nenhuma execucao de codigo recuperado."""
import argparse, hashlib, json, os, re, subprocess
from pathlib import Path, PurePosixPath
BASE = "8848da208a9a37a4577ed7ad5a0e4a157c6e2fc0"
REFS = {"reconstruir": BASE, "decompiler": BASE, "main": "6d71e2628338a35b9429853f365157162c76d6c9", "audit": "5bcedded099743c0058f64516cff5f50ff9e525f"}
def git(*args):
    return subprocess.check_output(["git", "-C", str(repo), *args])
def entries(commit):
    for item in git("ls-tree", "-rz", "--full-tree", commit).split(b"\0"):
        if not item: continue
        meta, name = item.split(b"\t", 1)
        mode, kind, oid = meta.decode().split()
        yield mode, kind, oid, name.decode("utf-8", "strict")
def save(root, name, data):
    p = PurePosixPath(name)
    if p.is_absolute() or any(x in ("..", ".", "") or ":" in x or "\\" in x for x in p.parts):
        raise ValueError("Caminho inseguro: " + name)
    dest = root.joinpath(*p.parts)
    dest.parent.mkdir(parents=True, exist_ok=True)
    with dest.open("xb") as f: f.write(data)
def classify(path):
    if path.startswith("Sorteio/decompile/"): return "export_decompilador"
    if path.startswith("Sorteio/"): return "artefato_legado"
    if path.startswith("decompiler/02_CODIGO_RECUPERADO/"): return "recuperacao_mista_nao_certificada"
    if "/06_EQUIVALENCIA/" in path: return "bancada_nao_certificada"
    if path.startswith("decompiler/"): return "evidencia_ou_reconstrucao"
    return "outro"
def main():
    global repo
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", required=True)
    ap.add_argument("--out", required=True)
    a = ap.parse_args()
    repo = Path(a.repo).resolve()
    out = Path(a.out).resolve()
    if out == repo or repo in out.parents: raise SystemExit("Saida deve ficar fora do repositorio")
    if git("rev-parse", "--is-shallow-repository").strip() == b"true": raise SystemExit("Clone raso: obtenha historico completo")
    for sha in set(REFS.values()): git("cat-file", "-e", sha+"^{commit}")
    out.mkdir(parents=True, exist_ok=False)
    rows, versions, seen, omissions = [], [], set(), []
    for mode, kind, oid, path in entries(BASE):
        if kind != "blob" or mode not in ("100644", "100755"):
            omissions.append([BASE,path,mode,kind,oid]); continue
        data = git("cat-file", "blob", oid)
        if hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()!=oid: raise ValueError("Blob divergente")
        save(out/"snapshot", path, data)
        rows.append(dict(path=path,commit=BASE,blob=oid,sha256=hashlib.sha256(data).hexdigest(),size=len(data),mode=mode,category=classify(path),empty=not data,lfs_pointer=data.startswith(b"version https://git-lfs.github.com/spec/v1")))
        seen.add((path,oid,mode))
    # Todos os commits alcançaveis pelas refs auditadas, incluindo merges.
    commits=git("rev-list","--topo-order",*sorted(set(REFS.values()))).decode().splitlines()
    for commit in commits:
        for mode,kind,oid,path in entries(commit):
            if kind != "blob" or mode not in ("100644","100755"):
                omissions.append([commit,path,mode,kind,oid]); continue
            key=(path,oid,mode)
            versions.append(dict(commit=commit,path=path,blob=oid,mode=mode))
            if key in seen: continue
            seen.add(key)
            data=git("cat-file","blob",oid)
            if hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()!=oid: raise ValueError("Blob divergente")
            save(out/"history"/oid/mode,path,data)
            rows.append(dict(path=path,commit=commit,blob=oid,sha256=hashlib.sha256(data).hexdigest(),size=len(data),mode=mode,category=classify(path),empty=not data,lfs_pointer=data.startswith(b"version https://git-lfs.github.com/spec/v1")))
    # Projeto candidato: os arquivos permanecem com a estrutura e nomes existentes.
    for row in rows:
        if row["commit"]!=BASE: continue
        p=row["path"]
        for prefix,target in [("decompiler/02_CODIGO_RECUPERADO/","vb6"),("decompiler/15_SORTEIO_EXE/","laboratorio")]:
            if p.startswith(prefix): save(out/"projeto"/target,p[len(prefix):],(out/"snapshot"/p).read_bytes())
    evidence=out/"manifestos"
    evidence.mkdir()
    for name,obj in [("arquivos.json",rows),("historico.json",versions),("refs.json",REFS),("omissoes.json",omissions)]:
        (evidence/name).write_text(json.dumps(obj,ensure_ascii=False,indent=2),encoding="utf-8")
    print(f"Snapshot + variantes: {len(rows)}; commits: {len(commits)}; omissoes: {len(omissions)}")
if __name__=="__main__": main()
