#!/usr/bin/env python3
"""Offline PE32 batch; linear sweep and Ghidra candidates are not verified functions."""
import argparse
import csv
import hashlib
from importlib.metadata import version
import json
import os
import pathlib
import re
import sqlite3
import subprocess
import sys
import capstone as cs
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_INVALID
import pefile
from recovery_engine import build, digest, require, rows

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
LOCK = json.loads((HERE / "toolchain.lock.json").read_text())
LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s*((?:[0-9a-fA-F]{2}(?:\s+|$))+)")

def check_python_toolchain():
    """Validate distribution pins and native API separately."""
    installed = {name: version(name) for name in ("capstone", "pefile")}
    for name, actual in installed.items():
        require(actual == LOCK[name], f"{name} distribution mismatch: {actual} != {LOCK[name]}")
    native = cs.cs_version()
    expected_api = (cs.CS_API_MAJOR, cs.CS_API_MINOR)
    require(tuple(native[:2]) == expected_api, f"Capstone native API mismatch: {native} != {expected_api}")
    return {**installed, "capstone_binding_version": str(cs.__version__),
            "capstone_native_api": list(native), "pefile_module_version": str(pefile.__version__)}

def objdump_bytes(text):
    result = {}
    for line in text.splitlines():
        m = LINE.match(line)
        if m:
            result[int(m[1], 16)] = bytes.fromhex(m[2])
    return result

def write_csv(path, names, data):
    with path.open("w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=names)
        w.writeheader()
        w.writerows(data)

def iat_map(pe):
    return {i.address: ((d.dll.decode("ascii", "replace")) + "!" +
            (i.name.decode("ascii", "replace") if i.name else "#" + str(i.ordinal)))
            for d in getattr(pe, "DIRECTORY_ENTRY_IMPORT", []) for i in d.imports}

def flow(ins, base, size, imports):
    if not ins.id or not (ins.group(cs.CS_GRP_CALL) or ins.group(cs.CS_GRP_JUMP)):
        return None
    kind = "call" if ins.group(cs.CS_GRP_CALL) else "jump"
    op = ins.operands[0] if ins.operands else None
    dst, iat, symbol = None, None, ""
    if op and op.type == X86_OP_IMM:
        target = op.imm & 0xffffffff
        dst = target - base if base <= target < base + size else None
        classification = "direct_in_image" if dst is not None else "direct_outside_image"
    elif op and op.type == X86_OP_MEM and op.mem.base == X86_REG_INVALID and op.mem.index == X86_REG_INVALID:
        target = op.mem.disp & 0xffffffff
        iat = target - base if target in imports else None
        symbol = imports.get(target, "")
        classification = "iat_candidate" if symbol else "indirect_unresolved"
    else:
        target, classification = None, "indirect_unresolved"
    return {"source_rva": ins.address - base, "kind": kind, "classification": classification,
            "target_va": target, "target_rva": dst, "iat_rva": iat, "import_symbol": symbol,
            "bytes": bytes(ins.bytes).hex(), "operand": ins.op_str}

def analyze(path, out, objdump, db, historical, ghidra):
    sha = digest(path)
    pe = pefile.PE(str(path))
    require(pe.FILE_HEADER.Machine == 0x14c and pe.OPTIONAL_HEADER.Magic == 0x10b, "expected x86 PE32")
    base, size = pe.OPTIONAL_HEADER.ImageBase, pe.OPTIONAL_HEADER.SizeOfImage
    imports = iat_map(pe)
    out.mkdir(parents=True, exist_ok=False)
    text = subprocess.check_output([objdump, "-D", "-Mintel", "--insn-width=16", str(path)], text=True, errors="replace")
    (out / "objdump.asm").write_text(text, encoding="utf-8")
    independent = objdump_bytes(text)
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    md.skipdata = True
    counts = {"instructions": 0, "skipdata": 0, "same_bytes_boundary": 0, "different_or_missing_boundary": 0}
    fields = ["binary_sha256","source_rva","kind","classification","target_va","target_rva","iat_rva","import_symbol","bytes","operand","objdump_same_boundary","origin"]
    edge_count = 0
    with (out / "edges.csv").open("w", encoding="utf-8", newline="") as f, (out / "capstone.asm").open("w", encoding="utf-8") as asm:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        for section in pe.sections:
            if not section.Characteristics & 0x20000000:
                continue
            # Raw file-backed bytes only. Do not decode virtual zero-fill.
            data = section.get_data()[:min(section.SizeOfRawData, section.Misc_VirtualSize or section.SizeOfRawData)]
            for ins in md.disasm(data, base + section.VirtualAddress):
                if not ins.id:
                    counts["skipdata"] += len(ins.bytes)
                    continue
                counts["instructions"] += 1
                same = independent.get(ins.address) == bytes(ins.bytes)
                counts["same_bytes_boundary" if same else "different_or_missing_boundary"] += 1
                asm.write(f"{ins.address:08X}\t{bytes(ins.bytes).hex()}\t{ins.mnemonic}\t{ins.op_str}\n")
                edge = flow(ins, base, size, imports)
                if edge is not None:
                    edge.update(binary_sha256=sha, objdump_same_boundary=int(same), origin="linear_candidate")
                    w.writerow(edge)
                    edge_count += 1
    require(counts["instructions"] > 0, f"no executable instructions: {path}")
    write_csv(out / "imports.csv", ["binary_sha256","iat_rva","symbol"],
              [{"binary_sha256":sha,"iat_rva":va-base,"symbol":name} for va,name in sorted(imports.items())])
    seed_rows = db.execute("SELECT rva, va, component_id, data FROM procedures WHERE binary_sha256=? ORDER BY rva", (sha,)).fetchall()
    seeds = []
    for rva, va, component_id, raw in seed_rows:
        # Re-decode from inventoried entry independently of linear-sweep alignment.
        data = pe.get_data(rva, 15)
        one = next(md.disasm(data, base+rva, count=1), None)
        require(one is not None and one.id != 0, f"undecodable procedure {va}")
        record = json.loads(raw)
        seeds.append({"rva":rva,"va":va,"component_id":component_id,"evidence":record["evidence"],
                      "first_bytes":bytes(one.bytes).hex(),"mnemonic":one.mnemonic,
                      "objdump_same_boundary":independent.get(base+rva)==bytes(one.bytes)})
    (out / "seeds.json").write_text(json.dumps(seeds, indent=2), encoding="utf-8")
    seed_file = out / "seeds.txt"
    seed_file.write_text("".join(f"{x['rva']:X}\n" for x in seeds), encoding="ascii")
    # Ghidra analysis is read-only with respect to original. Use one disposable project per binary.
    projects = out / "ghidra_project"
    projects.mkdir()
    with (out / "ghidra.log").open("w", encoding="utf-8") as log:
        subprocess.run([ghidra, str(projects), "recovery", "-import", str(path),
                        "-scriptPath", str(HERE), "-analysisTimeoutPerFile", "300",
                        "-postScript", "RecoveryExport.java", str(out), str(seed_file),
                        "-deleteProject"], stdout=log, stderr=subprocess.STDOUT, check=True, timeout=900)
    require((out / "ghidra_functions.tsv").is_file() and (out / "ghidra_complete.txt").is_file(),
            "Ghidra export missing; inspect ghidra.log")
    gcount = sum(1 for _ in (out / "ghidra_functions.tsv").open(encoding="utf-8")) - 1
    require(gcount > 0, "Ghidra returned no functions")
    return {"binary_sha256":sha,"path":str(path.relative_to(ROOT)) if path.is_relative_to(ROOT) else str(path),
            "image_base":base,"image_size":size,"imports":len(imports),"linear_edges":edge_count,
            "inventoried_entries":len(seeds),"ghidra_functions":gcount,**counts}

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    ap.add_argument("--objdump", required=True)
    ap.add_argument("--ghidra", required=True)
    args = ap.parse_args()
    out = args.out.resolve()
    require(not out.is_relative_to(ROOT), "batch output must be external to the repository")
    require(not out.exists(), "use a fresh output directory")
    out.mkdir()
    versions = check_python_toolchain()
    print(json.dumps(versions), flush=True)
    objver = subprocess.check_output([args.objdump,"--version"], text=True).splitlines()[0]
    require(re.search(r"\b2\.47\b", objver), "objdump version mismatch")
    versions.update(python=sys.version, objdump=objver, ghidra_expected=LOCK["ghidra"]["version"])
    (out / "versions.json").write_text(json.dumps(versions, indent=2), encoding="utf-8")
    summary = build(ROOT, out / "inventory")
    # Existing verified map and procedure disassembly remain an independent gate.
    subprocess.run([sys.executable, str(ROOT / "decompiler/15_SORTEIO_EXE/04_FERRAMENTAS/desmontar_pe.py"),
                    "--exe", str(ROOT / "Sorteio/Sorteio.exe"), "--output", str(out / "historical_objdump"),
                    "--objdump", args.objdump], check=True)
    db = sqlite3.connect(out / "inventory/recovery.sqlite")
    results = []
    try:
        db.execute("CREATE TABLE IF NOT EXISTS batch_edges (binary_sha256 TEXT, source_rva INTEGER, kind TEXT, classification TEXT, target_rva INTEGER, import_symbol TEXT, data TEXT)")
        db.execute("CREATE INDEX IF NOT EXISTS batch_edges_src ON batch_edges(binary_sha256,source_rva)")
        for name in LOCK["targets"]:
            p = ROOT / name
            result = analyze(p, out / p.name, args.objdump, db, out / "historical_objdump", args.ghidra)
            results.append(result)
            with (out / p.name / "edges.csv").open(encoding="utf-8", newline="") as f:
                db.executemany("INSERT INTO batch_edges VALUES(?,?,?,?,?,?,?)",
                               ((r["binary_sha256"],int(r["source_rva"]),r["kind"],r["classification"],
                                 int(r["target_rva"]) if r["target_rva"] else None,r["import_symbol"],json.dumps(r))
                                for r in csv.DictReader(f)))
            db.commit()
            print(json.dumps(result), flush=True)
        require(db.execute("PRAGMA integrity_check").fetchone()[0] == "ok", "SQLite integrity")
    finally:
        db.close()
    result = {"inventory":summary,"binaries":results,"scope":"linear candidates and Ghidra analysis; indirect targets unresolved; no runtime execution or equivalence"}
    (out / "batch_summary.json").write_text(json.dumps(result, indent=2), encoding="utf-8")

if __name__ == "__main__":
    main()
