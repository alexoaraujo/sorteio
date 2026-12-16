"""Generate an expanded equivalence VBP and audit source links; never compile."""
import csv
import hashlib
import json
from pathlib import Path
import re
import sys
from collections import defaultdict, Counter

HERE = Path(__file__).resolve().parent
DECOMPILER = HERE.parents[1]
BASE = DECOMPILER / "15_SORTEIO_EXE"
ORIGINAL = BASE / "06_EQUIVALENCIA/SorteioEquivalencia.vbp"
CANDIDATE = ORIGINAL.with_name("SorteioEquivalencia.consolidado.vbp")
VBP_DIR = ORIGINAL.parent
OUT = Path(sys.argv[1])
OUT.mkdir(parents=True, exist_ok=False)

def read(p):
    return p.read_bytes().decode("utf-8-sig", errors="strict")

def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def entries(text, base):
    result = []
    for line in text.splitlines():
        if not re.match(r"^(Module|Class|Form|Designer)=", line, re.I):
            continue
        kind, value = line.split("=", 1)
        name, rel = value.split(";", 1) if ";" in value else (Path(value).stem, value)
        path = (base / rel.strip().replace("\\", "/")).resolve()
        assert path.is_relative_to(DECOMPILER), str(path)
        result.append((kind, name.strip(), path))
    return result

text = read(ORIGINAL)
base_entries = entries(text, VBP_DIR)
assert Counter(k for k, n, p in base_entries) == {"Module":62,"Class":8}
assert all(p.is_file() for k,n,p in base_entries)
linked = {p for k,n,p in base_entries}
with (BASE/"00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv").open(encoding="utf-8-sig", newline="") as f:
    rows = list(csv.DictReader(f))
assert len(rows) == len({r["va"] for r in rows}) == 142
pending = defaultdict(list)
absent = []
existing = 0
already = 0
for r in rows:
    rel = r["fonte_15"]
    p = (BASE/rel).resolve() if rel else None
    if not p or not p.is_file():
        absent.append(r["va"])
    else:
        assert p.is_relative_to(BASE)
        existing += 1
        if p in linked:
            already += 1
        else:
            pending[p].append(r["va"])
assert (existing, already, len(absent), len(pending), sum(map(len,pending.values()))) == (132,114,10,7,18)
additions = []
for p, vas in sorted(pending.items()):
    assert p.suffix.lower() == ".bas"
    source = read(p)
    match = re.search(r'^Attribute VB_Name = "([^"]+)"',source,re.M)
    assert match and match.group(1).casefold() == p.stem.casefold()
    rel = "..\\" + str(p.relative_to(BASE)).replace("/","\\")
    additions.append((p,vas,"Module="+match.group(1)+"; "+rel))
lines = text.splitlines()
start = lines.index('Startup="Sub Main"')
lines[start:start] = [x[2] for x in additions]
candidate = "\r\n".join(lines)+"\r\n"
assert CANDIDATE.read_bytes() == candidate.encode("utf-8"), "checked-in candidate differs from generated source-link set"
expanded = entries(candidate,VBP_DIR)
assert Counter(k for k,n,p in expanded) == {"Module":69,"Class":8}
assert len({n.casefold() for k,n,p in expanded}) == len(expanded)
assert len({p for k,n,p in expanded}) == len(expanded)
assert all(p.is_file() for k,n,p in expanded)
# Public/default-public procedure names in BAS modules: conservative lexical census.
# Class member namespaces separate. Not a VB6 parser, type checker or compiler.
symbols = defaultdict(set)
for kind,name,p in expanded:
    if kind != "Module":
        continue
    raw = read(p)
    for match in re.finditer(r"(?im)^\s*(?:(Public|Private|Friend)\s+)?(?:Static\s+)?(?:Sub|Function|Property\s+(?:Get|Let|Set))\s+([A-Za-z_]\w*)",raw):
        if (match.group(1) or "").lower() not in ("private","friend"):
            symbols[match.group(2).casefold()].add(name)
duplicates = {s:sorted(mods) for s,mods in symbols.items() if len(mods)>1}
new_names = {p.stem for p,vas,line in additions}
new_collisions = {s:mods for s,mods in duplicates.items() if new_names.intersection(mods)}
# Report rather than hide any collision. Candidate never promoted to runnable main.
historical = []
for folder in ("vb decompiler","02_CODIGO_RECUPERADO"):
    p = DECOMPILER/folder/"Project.cloud.vbp"
    raw = read(p)
    es = entries(raw,p.parent)
    refs = [l.split("#")[3] for l in raw.splitlines() if l.startswith("Reference=")]
    refs_exist = [(p.parent/r.replace("\\","/")).is_file() for r in refs]
    assert len(es)==18 and len(refs)==2 and all(refs_exist)
    assert all(q.is_file() for k,n,q in es)
    historical.append({"path":str(p.relative_to(DECOMPILER)), "sha256":digest(p),
        "source_entries":len(es),"references_exist":sum(refs_exist),
        "ocx_declarations":len(re.findall(r"(?m)^Object=",raw)),
        "classification":"historical pseudo-source project, not build certified"})
data = {"status":"PASS_STATIC_VBP_LINK_CONSOLIDATION" if not new_collisions else "BLOCKED_NEW_PUBLIC_NAME_COLLISIONS",
        "original_sha256":digest(ORIGINAL),"candidate_sha256":digest(CANDIDATE),
        "baseline_modules":62,"expanded_modules":69,"classes":8,
        "original_routines_mapped":142,"source_refs_existing":132,
        "baseline_routine_refs_linked":114,"candidate_routine_refs_linked":132,
        "routines_without_source_ref":absent,
        "additions":[{"file":str(p.relative_to(BASE)),"sha256":digest(p),"vas":vas} for p,vas,line in additions],
        "historical_projects":historical,
        "public_procedure_collisions":duplicates,"new_public_procedure_collisions":new_collisions,
        "original_vb6_evaluations":0,"certified_files":0,"compiled":False,
        "scope":"source links and conservative lexical scan only; no compilation, event binding, COM/ADO or semantic certification"}
(OUT/"result.json").write_text(json.dumps(data,indent=2)+"\n",encoding="utf-8")
print(json.dumps(data,ensure_ascii=True))
if new_collisions:
    raise SystemExit(1)
