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
from evidence_checkpoint import seal, verify, checkout, dump_json
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_REG_INVALID
import pefile
from recovery_engine import build, digest, require, rows, utility_inventory

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
LOCK = json.loads((HERE / "toolchain.lock.json").read_text())
UTILITY = "decompiler/utilitários/AlteraConfig.exe"
# File offsets in .text; raw pointer occurrences, not verified instruction boundaries.
UTILITY_FOCUS = {
    0x40a8: [0x81a7], 0x44cc: [0x8905], 0x4568: [0xa327],
    0x4154: [0x774d, 0x9148], 0x4170: [0x781f, 0x92ae],
    0x4238: [0x7b46, 0x9096], 0x427c: [0x7c86, 0xa2ee],
    0x43a4: [0x7f79, 0xa02e], 0x4590: [0x8db8],
    0x45e0: [0x9058], 0x5464: [0xcfa1], 0x5530: [0xd60c],
}

def utility_focus(path, pe):
    data = path.read_bytes()
    base = pe.OPTIONAL_HEADER.ImageBase
    result = []
    for literal_offset, occurrences in sorted(UTILITY_FOCUS.items()):
        literal_rva = pe.get_rva_from_offset(literal_offset)
        for operand_offset in occurrences:
            require(data[operand_offset:operand_offset+4] == (base+literal_rva).to_bytes(4, "little"),
                    "utility focus pointer mismatch")
            result.append((pe.get_rva_from_offset(operand_offset), literal_rva))
    return result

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

def disassemble(path, out, objdump, db):
    sha = digest(path)
    pe = pefile.PE(str(path))
    require(pe.FILE_HEADER.Machine == 0x14c and pe.OPTIONAL_HEADER.Magic == 0x10b, "expected x86 PE32")
    base, size = pe.OPTIONAL_HEADER.ImageBase, pe.OPTIONAL_HEADER.SizeOfImage
    imports = iat_map(pe)
    out.mkdir(parents=True, exist_ok=True)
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
    if path.relative_to(ROOT).as_posix() == UTILITY:
        record = utility_inventory(ROOT)[0]
        rva = record["entry_rva"]
        one = next(md.disasm(pe.get_data(rva,15), base+rva, count=1), None)
        require(one is not None and one.id != 0, "utility entry undecodable")
        seeds.append({"rva":rva,"va":f"{base+rva:08X}","component_id":record["component_id"],
                      "evidence":"PE AddressOfEntryPoint","first_bytes":bytes(one.bytes).hex(),
                      "mnemonic":one.mnemonic,"objdump_same_boundary":independent.get(base+rva)==bytes(one.bytes)})
        (out / "focus.tsv").write_text("".join(f"{site:X}\t{literal:X}\n" for site,literal in utility_focus(path,pe)),encoding="ascii")
    (out / "seeds.json").write_text(json.dumps(seeds, indent=2), encoding="utf-8")
    seed_file = out / "seeds.txt"
    seed_file.write_text("".join(f"{x['rva']:X}\n" for x in seeds), encoding="ascii")
    return {"binary_sha256":sha,"path":path.relative_to(ROOT).as_posix(),
            "image_base":base,"image_size":size,"imports":len(imports),"linear_edges":edge_count,
            "inventoried_entries":len(seeds),**counts}

def ghidra_command(path, out, ghidra, disassembly):
    runtime = path.name.lower() == "msvbvm60.dll"
    # The hosted runner repeatedly terminated this runtime around 250 s.
    # Bound autoanalysis separately from the whole export; allow time to upload.
    cmd = [ghidra, str(out / "ghidra_project"), "recovery", "-import", str(path)]
    if runtime:
        cmd += ["-max-cpu", "2"]
    cmd += ["-scriptPath", str(HERE), "-analysisTimeoutPerFile", "120" if runtime else "300",
            "-postScript", "RecoveryExport.java", str(out), str(disassembly / "seeds.txt"),
            "-deleteProject"]
    if runtime:
        cmd = ["timeout", "--signal=TERM", "--kill-after=10s", "200s", *cmd]
    return cmd, 220 if runtime else 900

def decompile(path,out,ghidra,disassembly):
    verify(disassembly,ROOT,path.relative_to(ROOT).as_posix(),"disassembly")
    projects = out / "ghidra_project"
    projects.mkdir()
    cmd, deadline = ghidra_command(path, out, ghidra, disassembly)
    print(f"Ghidra export: {path.name}; process deadline={deadline}s", flush=True)
    try:
        with (out / "ghidra.log").open("w",encoding="utf-8") as log:
            subprocess.run(cmd,stdout=log,stderr=subprocess.STDOUT,check=True,timeout=deadline)
    except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
        from collections import deque
        with (out / "ghidra.log").open(encoding="utf-8", errors="replace") as log:
            print("".join(deque(log, maxlen=40)), file=sys.stderr, flush=True)
        raise
    require((out/"ghidra_functions.tsv").is_file() and (out/"ghidra_complete.txt").is_file(),"incomplete Ghidra")
    analysis_status = (out/"analysis-status.txt").read_text(encoding="utf-8").strip()
    require(analysis_status in ("complete", "timeout"), "unknown Ghidra analysis status")
    import shutil
    shutil.rmtree(projects)
    with (out/"ghidra_functions.tsv").open(encoding="utf-8") as f:
        count = sum(1 for _ in f)-1
    require(count>0,"Ghidra returned no functions")
    return {"ghidra_functions":count,"ghidra_analysis_status":analysis_status,
            "scope":"exported analysis candidates; autoanalysis may be partial, not certified source"}

def contracts(path,out):
    pe = pefile.PE(str(path))
    require(pe.FILE_HEADER.Machine==0x14c and pe.OPTIONAL_HEADER.Magic==0x10b,"expected x86 PE32")
    imports = [{"iat_va":va,"symbol":name} for va,name in sorted(iat_map(pe).items())]
    exports = [{"ordinal":x.ordinal,"rva":x.address,
                "name":x.name.decode("ascii","replace") if x.name else None,
                "forwarder":x.forwarder.decode("ascii","replace") if x.forwarder else None}
               for x in getattr(getattr(pe,"DIRECTORY_ENTRY_EXPORT",None),"symbols",[])]
    resources = []
    def walk(directory,parts):
        for entry in directory.entries:
            names = parts+[str(entry.name) if entry.name is not None else str(entry.id)]
            if hasattr(entry,"directory"):
                walk(entry.directory,names)
            elif hasattr(entry,"data"):
                data = entry.data.struct
                resources.append({"path":names,"rva":data.OffsetToData,"size":data.Size})
    if hasattr(pe,"DIRECTORY_ENTRY_RESOURCE"):
        walk(pe.DIRECTORY_ENTRY_RESOURCE,[])
    dump_json(out/"contracts.json",{"imports":imports,"exports":exports,"resources":resources,
              "scope":"PE declarations and resource locations only; COM signatures not inferred"})
    return {"imports":len(imports),"exports":len(exports),"resources":len(resources)}

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--out",required=True,type=pathlib.Path)
    ap.add_argument("--target",required=True,choices=[*LOCK["targets"], UTILITY])
    ap.add_argument("--phase",required=True,choices=("contracts","disassembly","decompilation"))
    ap.add_argument("--objdump")
    ap.add_argument("--ghidra")
    ap.add_argument("--disassembly",type=pathlib.Path)
    args = ap.parse_args()
    path = ROOT/args.target
    require(path.is_file() and not path.is_symlink() and path.resolve().is_relative_to(ROOT),"invalid source")
    out = args.out.resolve()
    require(not out.is_relative_to(ROOT) and not out.exists(),"use fresh external output")
    if args.target == UTILITY:
        utility_inventory(ROOT)
    before,commit = digest(path),checkout(ROOT)
    out.mkdir(parents=True)
    versions = check_python_toolchain()
    versions.update(python=sys.version,ghidra_expected=LOCK["ghidra"]["version"])
    if args.phase=="contracts":
        result = contracts(path,out)
    elif args.phase=="disassembly":
        require(args.objdump,"--objdump required")
        objver = subprocess.check_output([args.objdump,"--version"],text=True).splitlines()[0]
        require(re.search(r"\b2\.47\b",objver),"objdump version mismatch")
        versions["objdump"] = objver
        build(ROOT,out/"inventory")
        if args.target=="decompiler/sorteio_original/Sorteio.exe":
            subprocess.run([sys.executable,str(ROOT/"decompiler/15_SORTEIO_EXE/04_FERRAMENTAS/desmontar_pe.py"),
                            "--exe",str(path),"--output",str(out/"historical_objdump"),"--objdump",args.objdump],check=True)
        db = sqlite3.connect(out/"inventory/recovery.sqlite")
        try:
            result = disassemble(path,out,args.objdump,db)
            db.execute("CREATE TABLE batch_edges (binary_sha256 TEXT, source_rva INTEGER, kind TEXT, classification TEXT, target_rva INTEGER, import_symbol TEXT, data TEXT)")
            db.execute("CREATE INDEX batch_edges_src ON batch_edges(binary_sha256,source_rva)")
            with (out/"edges.csv").open(encoding="utf-8",newline="") as f:
                db.executemany("INSERT INTO batch_edges VALUES(?,?,?,?,?,?,?)",
                               ((r["binary_sha256"],int(r["source_rva"]),r["kind"],r["classification"],
                                 int(r["target_rva"]) if r["target_rva"] else None,r["import_symbol"],json.dumps(r))
                                for r in csv.DictReader(f)))
            db.commit()
            require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","SQLite integrity")
        finally:
            db.close()
    else:
        require(args.ghidra and args.disassembly,"--ghidra and --disassembly required")
        result = decompile(path,out,args.ghidra,args.disassembly.resolve())
    dump_json(out/"versions.json",versions)
    dump_json(out/"summary.json",result)
    seal(out,ROOT,args.target,args.phase,before,commit)
    verify(out,ROOT,args.target,args.phase)
    print(json.dumps(result),flush=True)

if __name__=="__main__":
    main()
