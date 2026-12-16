"""Prepare the isolated Lote B candidate source; no compilation."""
import hashlib, json, re, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
BASE = HERE.parents[2] / "15_SORTEIO_EXE/02_CODIGO/FORMULARIOS_AUX"
NAMES = ("basDtIniRecuperado.bas", "basSelecConfigRecuperado.bas")
target = Path(sys.argv[1])
target.mkdir(parents=True, exist_ok=False)
files, original = {}, {}
for p in [*(BASE / n for n in NAMES), HERE / "LoteBProbe.bas", HERE / "LoteBProbe.vbp"]:
    raw = p.read_bytes()
    text = raw.decode("utf-8-sig")
    if p.name in NAMES:
        original[p.name] = hashlib.sha256(raw).hexdigest()
    converted = text.replace("\r\n", "\n").replace("\n", "\r\n").encode("cp1252")
    (target / p.name).write_bytes(converted)
    files[p.name] = hashlib.sha256(converted).hexdigest()
probe = (target / "LoteBProbe.bas").read_text(encoding="cp1252")
ids = re.findall(r'"(B\d\d)"', probe)
assert ids == [f"B{i:02d}" for i in range(1, 21)]
assert len(re.findall(r"(?im)^Public (?:Sub|Function) ", (target / NAMES[0]).read_text(encoding="cp1252"))) == 4
assert len(re.findall(r"(?im)^Public (?:Sub|Function) ", (target / NAMES[1]).read_text(encoding="cp1252"))) == 7
result = dict(status="PREPARED_NOT_COMPILED", original_sha256=original, files=files,
              helper_functions_and_subs=11, original_routines_represented=9,
              checks_planned=20, checks_executed=0, certified_files=0, original_vb6_evaluations=0)
(target / "preparation.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
print(json.dumps(result))
