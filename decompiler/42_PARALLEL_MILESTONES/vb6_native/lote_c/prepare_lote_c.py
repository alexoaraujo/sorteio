"""Stage exact selected helper bodies and reconcile all 28 Lote C logical VAs."""
import csv, hashlib, json, re, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
BASE = HERE.parents[2] / "15_SORTEIO_EXE"
plan = json.loads((HERE / "manifest.json").read_text(encoding="utf-8"))
target = Path(sys.argv[1])
target.mkdir(parents=True, exist_ok=False)
with (BASE / "00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv").open(encoding="utf-8-sig", newline="") as f:
    rows = list(csv.DictReader(f))
owners = {"ROTINAS_SQL":"RotinasSQL.bas","ROTINAS":"Rotinas.bas","INICIALIZACAO":"basSORTEIO.bas","ADO":"qryBINGO.bas","basRotinasBingo.bas":"basRotinasBingo.bas"}
inventory = {r["va"]:r for r in rows if r["modulo_logico"] in owners}
assert len(inventory) == plan["original_routines_total"] == 28
selected = {r["va"]:r for r in plan["selected"]}
assert len(selected) == 8
files, sources, parts = {}, {}, []
def write(name, text):
    raw = text.replace("\r\n","\n").replace("\n","\r\n").encode("cp1252")
    (target/name).write_bytes(raw)
    files[name] = hashlib.sha256(raw).hexdigest()
for va, item in selected.items():
    row = inventory[va]
    assert owners[row["modulo_logico"]] == item["owner"]
    assert row["fonte_15"] == "02_CODIGO/" + item["source"]
    raw = (BASE/"02_CODIGO"/item["source"]).read_bytes()
    sources[item["source"]] = hashlib.sha256(raw).hexdigest()
    text = raw.decode("utf-8-sig")
    pattern = r"(?ims)^Public (Function|Sub) " + re.escape(item["name"]) + r"\b.*?^End \1\s*$"
    hits = list(re.finditer(pattern, text))
    assert len(hits) == 1, item["name"]
    parts.append(hits[0].group(0).strip())
write("LoteCHelpers.bas", 'Attribute VB_Name = "LoteCHelpers"\nOption Explicit\n\n' + "\n\n".join(parts) + "\n")
for name in ("LoteCProbe.bas","LoteCProbe.vbp"):
    write(name,(HERE/name).read_text(encoding="utf-8"))
ids = re.findall(r'"(C\d\d)"',(HERE/"LoteCProbe.bas").read_text(encoding="utf-8"))
assert ids == [f"C{i:02d}" for i in range(1,25)]
result = dict(status="PREPARED_NOT_COMPILED", scope=plan["scope"], source_sha256=sources, files=files,
    helpers=8, routines_represented=8, checks_planned=24, checks_executed=0, certified_files=0, original_vb6_evaluations=0,
    inventory=[dict(va=va,owner=owners[r["modulo_logico"]],historical_file=r["arquivo_vb"],name=r["nome_logico"],status=r["status"],selected_for_smoke=va in selected) for va,r in inventory.items()],
    constants={"file":"basCONST.bas","routine_denominator":0,"status":"declarations_not_certified"})
(target/"preparation.json").write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
print("PASS_LOTE_C_PREPARATION: 28 inventoried, 8 selected, 24 planned, zero executed")
