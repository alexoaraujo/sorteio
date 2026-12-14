"""Static PE import dependency index; no binary execution or inferred COM calls."""
import argparse
import collections
import json
import pathlib
import pefile
from evidence_checkpoint import ROOT, LOCK, digest

def resolve(import_name, by_name, selected):
    matches = by_name.get(import_name.casefold(), [])
    if len(matches) != 1:
        return {"resolution": "ambiguous" if matches else "external_unresolved",
                "candidates": matches}
    return {"resolution": "selected" if matches[0] in selected else "local_not_selected",
            "candidates": matches}

def build(root):
    original = root / "decompiler/sorteio_original"
    targets = LOCK["targets"]
    selected = set(targets)
    paths = sorted({p.relative_to(root).as_posix() for p in original.rglob("*")
                    if p.is_file() and p.suffix.lower() in {".exe", ".dll", ".ocx", ".tlb"}}
                   | selected)
    by_name = collections.defaultdict(list)
    for p in paths:
        by_name[pathlib.PurePosixPath(p).name.casefold()].append(p)
    nodes, edges = [], []
    for target in targets:
        p = root / target
        pe = pefile.PE(str(p), fast_load=True)
        try:
            pe.parse_data_directories(directories=[
                pefile.DIRECTORY_ENTRY["IMAGE_DIRECTORY_ENTRY_IMPORT"],
                pefile.DIRECTORY_ENTRY["IMAGE_DIRECTORY_ENTRY_DELAY_IMPORT"]])
            sha = digest(p)
            nodes.append({"path": target, "sha256": sha,
                          "image_base": pe.OPTIONAL_HEADER.ImageBase})
            for attr, kind in (("DIRECTORY_ENTRY_IMPORT","import"),
                               ("DIRECTORY_ENTRY_DELAY_IMPORT","delay_import")):
                for entry in getattr(pe, attr, []):
                    name = entry.dll.decode("ascii", errors="replace")
                    edges.append({"source": target, "source_sha256": sha,
                                  "import_name": name, "kind": kind,
                                  **resolve(name, by_name, selected)})
        finally:
            pe.close()
    hashes = {p: digest(root/p) for p in sorted({p for e in edges for p in e["candidates"]})}
    for e in edges:
        e["candidate_hashes"] = {p: hashes[p] for p in e["candidates"]}
    return {"schema": 1, "selected_targets": len(nodes), "catalog_paths": len(paths),
            "nodes": nodes, "edges": edges,
            "resolution_counts": dict(collections.Counter(e["resolution"] for e in edges)),
            "scope": "PE import descriptors only; not runtime COM, dynamic loading, or verified call graph"}

if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--out", required=True, type=pathlib.Path)
    a = p.parse_args()
    if a.out.resolve().is_relative_to(ROOT):
        raise ValueError("use external output")
    result = build(ROOT)
    a.out.parent.mkdir(parents=True, exist_ok=True)
    a.out.write_text(json.dumps(result,indent=2,sort_keys=True)+"\n",encoding="utf-8")
