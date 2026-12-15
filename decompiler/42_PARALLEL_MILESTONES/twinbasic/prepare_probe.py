from pathlib import Path
import hashlib, json, re, shutil, sys
here = Path(__file__).resolve().parent
base = here.parents[1]
source = base / "15_SORTEIO_EXE/02_CODIGO/FORMULARIOS_AUX/basVisuaisDiagnosticoRecuperado.bas"
target = Path(sys.argv[1])
target.mkdir(parents=True, exist_ok=False)
(target / "Sources").mkdir()
shutil.copyfile(here / "Settings", target / "Settings")
shutil.copyfile(here / "LoteAProbe.twin", target / "Sources/LoteAProbe.twin")
raw = source.read_bytes()
text = raw.decode("utf-8-sig")
names = ["FundoRegistroVazio", "ImgBolaRegistroVazio", "ImgBolaDespachoErro"]
parts = []
for name in names:
    matches = re.findall(r"(?ims)^Public Function " + name + r"\([^\n]*\).*?^End Function\s*$", text)
    if len(matches) != 1:
        raise ValueError(f"{name}: expected exactly one full function, got {len(matches)}")
    parts.append(matches[0].strip())
(target / "Sources/VisualAdapters.twin").write_text("Module VisualAdapters\n\n" + "\n\n".join(parts) + "\nEnd Module\n", encoding="utf-8")
print(json.dumps({"source_sha256": hashlib.sha256(raw).hexdigest(), "copied_functions": names, "planned_new_adapter_checks": 12, "scope": "partial helpers only; no original program, no COM, no SQL, no licensing functions"}))
