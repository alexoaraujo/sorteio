"""Stage only existing mock classes and selected command adapters."""
import csv, hashlib, json, re, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
BASE = HERE.parents[2] / "15_SORTEIO_EXE"
manifest = json.loads((HERE/"manifest.json").read_text())
target = Path(sys.argv[1])
target.mkdir(parents=True, exist_ok=False)
with (BASE/"00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv").open(encoding="utf-8-sig",newline="") as f:
    rows = {r["va"]:r for r in csv.DictReader(f)}
cases = manifest["cases"]
assert len(cases)==len({c["va"] for c in cases})==7
for case in cases:
    row=rows[case["va"]]
    assert row["modulo_logico"]=="ADO"
    assert row["nome_logico"]==case["name"]
    assert row["fonte_15"]=="02_CODIGO/ADO/"+case["source"]
files, sources = {}, {}
def copy(p):
    raw=p.read_bytes()
    text=raw.decode("utf-8-sig")
    converted=text.replace("\r\n","\n").replace("\n","\r\n").encode("cp1252")
    (target/p.name).write_bytes(converted)
    files[p.name]=hashlib.sha256(converted).hexdigest()
    sources[p.name]=hashlib.sha256(raw).hexdigest()
for name in manifest["modules"]:
    copy(BASE/"02_CODIGO/ADO"/name)
for name in manifest["classes"]:
    copy(BASE/"06_EQUIVALENCIA"/name)
for name in ("LoteC2Probe.bas","LoteC2Probe.vbp"):
    copy(HERE/name)
probe=(HERE/"LoteC2Probe.bas").read_text()
suffixes=re.findall(r'VA & "\.([^"]+)"',probe)
assert suffixes==manifest["checks_per_case"]
assert len(cases)*len(suffixes)==manifest["checks_planned"]==56
assert all(c["va"] in probe for c in cases)
for name in re.findall(r"(?m)^(?:Module|Class)=.*; (.+)$",(HERE/"LoteC2Probe.vbp").read_text()):
    assert (target/name).is_file()
# Mock-only guard: no dynamic activation or ADO reference declarations in staged project.
for p in target.iterdir():
    if p.suffix.lower() in (".bas",".cls",".vbp"):
        body="\n".join(line.split("'")[0] for line in p.read_text(encoding="cp1252").splitlines())
        assert not re.search(r"(?i)\b(?:CreateObject|GetObject|ADODB\.)|\bReference=",body),p.name
expected=["PASS|"+c["va"]+"."+suffix for c in cases for suffix in suffixes]
result=dict(status="PREPARED_NOT_COMPILED", scope=manifest["scope"], files=files, source_sha256=sources, routines_represented=7, checks_planned=56, expected_markers=expected, checks_executed=0, certified_files=0, original_vb6_evaluations=0)
(target/"preparation.json").write_text(json.dumps(result,indent=2)+"\n")
print("PASS_LOTE_C2_PREPARATION: 7 VAs, 56 planned, zero executed")
