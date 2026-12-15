#!/usr/bin/env python3
"""Static planning/readiness audit; never certifies VB6 execution."""
import argparse
import csv
import json
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
DECOMPILER = HERE.parent
SORTEIO = DECOMPILER / "15_SORTEIO_EXE"
INVENTORY = SORTEIO / "00_INVENTARIO"

def read_csv(name):
    with (INVENTORY / name).open(encoding="utf-8-sig", newline="") as f:
        return list(csv.DictReader(f))

def require(condition, message):
    if not condition:
        raise ValueError(message)

def audit(lane):
    plan = json.loads((HERE / "execution_plan_v1.json").read_text(encoding="utf-8"))
    road = json.loads((DECOMPILER / "21_RECOVERY_CONTROL/roadmap.json").read_text(encoding="utf-8"))
    baseline = plan["baseline"]
    rows = read_csv("MAPA_VB_DECOMPILER_142.csv")
    coverage = read_csv("COBERTURA_ARQUIVOS.csv")
    require(len(rows) == len({r["va"] for r in rows}) == baseline["routines"], "unique VA count drift")
    require(len(coverage) == len({r["arquivo"] for r in coverage}) == 18, "coverage file count drift")
    by_owner = {}
    counts = Counter(r["status"] for r in rows)
    require(counts == {"parcial": 93, "adaptador_caminho_normal": 20, "contrato_slot": 14,
                       "caminho_normal_sem_corpo": 5, "rastreado_sem_traducao": 10}, "baseline status drift: review and rebaseline")
    overrides = plan["logical_owner_overrides"]
    for r in rows:
        owner = overrides.get(r["modulo_logico"], r["modulo_logico"])
        by_owner.setdefault(owner, []).append(r)
    all_files = [f for wave in plan["waves"] for f in wave["files"]]
    require(len(all_files) == len(set(all_files)) == 18, "duplicate wave assignment")
    require(set(all_files) == {r["arquivo"] for r in coverage}, "wave coverage differs from inventory")
    for r in coverage:
        routines = by_owner.get(r["arquivo"], [])
        require(len(routines) == int(r["procedimentos_logicos"]), "logical ownership mismatch: " + r["arquivo"])
        for col, status in [("parciais", "parcial"), ("adaptadores", "adaptador_caminho_normal"),
                            ("contratos", "contrato_slot"), ("caminhos_sem_corpo", "caminho_normal_sem_corpo"),
                            ("sem_traducao", "rastreado_sem_traducao")]:
            require(int(r[col]) == sum(x["status"] == status for x in routines), "status mismatch: " + r["arquivo"])
    lanes = plan["lanes"]
    ids = {x["id"] for x in lanes}
    require(len(ids) == len(lanes) == 13, "lane duplication")
    require(sum(x["priority"] == "P0" for x in lanes) == 6, "P0 lane count")
    require(all(set(x["depends"]) <= ids - {x["id"]} for x in lanes), "invalid dependency")
    require(all(not x["depends"] for x in lanes if x["priority"] == "P1"), "static P1 must not wait globally")
    require(not plan["policy"]["global_dependency_on_marco05"], "global Marco 05 lock")
    states = {x["id"]: x["state"] for x in road["milestones"]}
    require(states["05"] == "PARTIAL" and states["06"] == states["10"] == "BLOCKED", "status drift: review before promotion")
    require(road["metrics"]["dsx_pending"] == baseline["dsx_pending"] == 23, "DSX drift")
    require(road["metrics"]["vb6_evaluations_planned"] == baseline["evaluations_planned"] == 1470, "test plan drift")
    results = []
    for wave in plan["waves"]:
        wave_rows = [r for f in wave["files"] for r in by_owner.get(f, [])]
        require(len(wave_rows) == wave["routines"], "wave routine count drift")
        if lane != "all" and wave["id"] != lane:
            continue
        items = []
        for r in wave_rows:
            refs = [p for p in r["fonte_15"].split(";") if p]
            evidence = [p for p in r["evidencia_15"].split(";") if p]
            items.append({
                "va": r["va"], "logical_owner": overrides.get(r["modulo_logico"], r["modulo_logico"]),
                "historical_file": r["arquivo_vb"], "name": r["nome_logico"], "status": r["status"],
                "source_refs": [{"path": p, "exists": (SORTEIO / p).is_file()} for p in refs],
                "evidence_refs": [{"path": p, "exists": (SORTEIO / p).is_file()} for p in evidence],
                "gate": "G1_REVIEW_REQUIRED", "certified": False})
        results.append({"wave": wave["id"], "files": wave["files"], "routines": len(items), "items": items})
    return {"status": "PASS_STATIC_PLAN", "scope": "inventory reconciliation only; no compile or execution",
            "lanes": len(lanes), "routines_total": len(rows), "status_counts": dict(counts),
            "waves": results, "certified": 0, "evaluations_executed_by_this_audit": 0,
            "dsx_pending": baseline["dsx_pending"], "original_objectives_6_7": "OPEN"}

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--wave", choices=["all", "A", "B", "C", "D", "E"], default="all")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    result = audit(args.wave)
    payload = json.dumps(result, indent=2, ensure_ascii=False) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(payload, encoding="utf-8")
    else:
        print(payload, end="")
    print("PASS_STATIC_PLAN: wave=%s routines=%s certified=0" % (args.wave, sum(w["routines"] for w in result["waves"])))
