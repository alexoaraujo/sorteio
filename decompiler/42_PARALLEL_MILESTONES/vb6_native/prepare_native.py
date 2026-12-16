"""Prepare an isolated VB6 x86 smoke project from existing partial helpers."""
import hashlib
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parents[1] / "15_SORTEIO_EXE/02_CODIGO/FORMULARIOS_AUX/basVisuaisDiagnosticoRecuperado.bas"
NAMES = ("FundoRegistroVazio", "ImgBolaRegistroVazio", "ImgBolaDespachoErro")

def prepare(target):
    target.mkdir(parents=True, exist_ok=False)
    raw = SOURCE.read_bytes()
    source = raw.decode("utf-8-sig")
    parts = []
    for name in NAMES:
        matches = re.findall(r"(?ims)^Public Function " + name + r"\([^\n]*\).*?^End Function\s*$", source)
        if len(matches) != 1:
            raise ValueError(f"{name}: expected one complete helper")
        parts.append(matches[0].strip())
    def write(name, content):
        (target / name).write_bytes(content.replace("\r\n", "\n").replace("\n", "\r\n").encode("cp1252"))
    write("VisualAdapters.bas", 'Attribute VB_Name = "VisualAdapters"\nOption Explicit\nOption Compare Binary\n\n' + "\n\n".join(parts) + "\n")
    write("LoteAProbe.bas", (HERE / "LoteAProbe.bas").read_text(encoding="utf-8"))
    write("LoteAProbe.vbp", (HERE / "LoteAProbe.vbp").read_text(encoding="utf-8"))
    result = {"status": "PREPARED_NOT_COMPILED", "source_sha256": hashlib.sha256(raw).hexdigest(),
              "functions": list(NAMES), "checks_planned": 12, "certified_files": 0,
              "original_vb6_evaluations": 0,
              "files": {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(target.iterdir())}}
    (target / "preparation.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(result))

if __name__ == "__main__":
    prepare(Path(sys.argv[1]))
