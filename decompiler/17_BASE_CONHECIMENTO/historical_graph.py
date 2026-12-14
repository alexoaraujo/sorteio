#!/usr/bin/env python3
"""Re-index explicit historical DE edges and verify relative branch bytes against original PEs."""
import argparse
import collections
import csv
import json
import pathlib
import re
import sqlite3
import struct
import sys

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "decompiler/16_AUTOMACAO"))
from recovery_engine import build, digest, require, rows, pe_identity

CONFIG = json.loads((HERE / "historical_edge_sources.json").read_text())
CONTRACTS = ROOT / "decompiler/15_SORTEIO_EXE/03_CONTRATOS"

class Image:
    def __init__(self, path):
        self.sha = digest(path)
        self.data = path.read_bytes()
        self.base, self.size = pe_identity(path)
        pe = struct.unpack_from("<I", self.data, 0x3c)[0]
        count = struct.unpack_from("<H", self.data, pe+6)[0]
        opt = struct.unpack_from("<H", self.data, pe+20)[0]
        self.sections = []
        for i in range(count):
            off = pe+24+opt+40*i
            virt, rva, raw_size, raw = struct.unpack_from("<IIII", self.data, off+8)
            flags = struct.unpack_from("<I", self.data, off+36)[0]
            if flags & 0x20000000:
                self.sections.append((rva, min(raw_size,virt or raw_size),raw))
    def read(self, va, n):
        rva = va - self.base
        for start, size, raw in self.sections:
            if start <= rva and rva+n <= start+size:
                offset = raw+rva-start
                if offset+n <= len(self.data):
                    return self.data[offset:offset+n]
        return None
    def rva(self, va):
        return va-self.base if self.base <= va < self.base+self.size else None

def parse_va(value):
    if value and re.fullmatch(r"(?:0x)?[0-9a-fA-F]{8}", value):
        return int(value,16)
    return None

def pick(row, *fields):
    return next((row[k] for k in fields if row.get(k)), "")

def relative(data, va):
    """Recognize only unprefixed relative CALL/JMP/Jcc/loop encodings."""
    if not data:
        return None
    if data[0] in (0xE8,0xE9):
        n, kind = 5, "call" if data[0] == 0xE8 else "jump"
    elif data[0] == 0xEB or 0x70 <= data[0] <= 0x7F or 0xE0 <= data[0] <= 0xE3:
        n, kind = 2, "jump" if data[0] == 0xEB else "conditional"
    elif len(data)>=2 and data[0] == 0x0F and 0x80 <= data[1] <= 0x8F:
        n, kind = 6, "conditional"
    else:
        return None
    if len(data)<n:
        return None
    width = 1 if n==2 else 4
    return kind, (va+n+int.from_bytes(data[n-width:n],"little",signed=True))&0xffffffff, data[:n]

def normalize(image, row):
    site = parse_va(pick(row,"call_va","site","va"))
    target = parse_va(pick(row,"actual_target","actual","target_va","target"))
    src = image.rva(site) if site is not None else None
    dst = image.rva(target) if target is not None else None
    kind, status, actual = "unknown", "unsupported_or_unmapped", ""
    declared = pick(row,"bytes","instruction_hex")
    opcode = row.get("opcode","")
    if src is not None:
        # Read max-length instruction, or shorter near the raw-section end.
        data = next((d for n in (6,5,2) if (d:=image.read(site,n)) is not None),None)
        if row.get("kind") == "me_slot":
            kind, status = "indirect_slot", "historical_indirect_candidate"
        else:
            parsed = relative(data,site)
            if parsed:
                kind, observed, raw = parsed
                actual = raw.hex().upper()
                expected = parse_va(pick(row,"expected_target","expected"))
                try:
                    same_bytes = not declared or bytes.fromhex(declared) == raw
                    same_opcode = not opcode or raw.hex().upper().startswith(opcode.upper())
                except ValueError:
                    same_bytes, same_opcode = False, False
                if observed != target or (expected is not None and observed != expected) or not same_bytes or not same_opcode:
                    status = "byte_or_target_disagreement"
                elif dst is None:
                    status = "relative_target_outside_module"
                else:
                    status = "relative_bytes_verified"
    return {"source_va":site,"target_va":target,"source_rva":src,"target_rva":dst,
            "kind":kind,"status":status,"actual_bytes":actual}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--out",type=pathlib.Path,required=True)
    args=p.parse_args()
    out=args.out.resolve()
    require(not out.is_relative_to(ROOT) and not out.exists(),"use fresh external output")
    out.mkdir()
    inventory=build(ROOT,out/"inventory")
    images={k:Image(ROOT/v) for k,v in CONFIG["modules"].items()}
    records=[]
    for item in CONFIG["tables"]:
        path=CONTRACTS/item["file"]
        file_hash=digest(path)
        for i,row in enumerate(rows(path),2):
            module=row.get("module","") if item["module"]=="row" else item["module"]
            require(module in images,f"unknown module {module}: {path}:{i}")
            image=images[module]
            result=normalize(image,row)
            records.append({"module":module,"binary_sha256":image.sha,
                            "source_file":path.relative_to(ROOT).as_posix(),"source_file_sha256":file_hash,
                            "csv_line":i,**result,"raw":row})
    status=collections.Counter(r["status"] for r in records)
    unique=collections.Counter((r["binary_sha256"],r["source_rva"],r["target_rva"],r["kind"])
                               for r in records if r["status"]=="relative_bytes_verified")
    db=sqlite3.connect(out/"inventory/recovery.sqlite")
    try:
        db.executescript("""
        CREATE TABLE historical_edges (
          binary_sha256 TEXT NOT NULL, source_rva INTEGER, target_rva INTEGER, kind TEXT NOT NULL,
          status TEXT NOT NULL, source_file TEXT NOT NULL, csv_line INTEGER NOT NULL, data TEXT NOT NULL,
          PRIMARY KEY(source_file,csv_line)
        );
        CREATE INDEX historical_edge_src ON historical_edges(binary_sha256,source_rva);
        CREATE INDEX historical_edge_dst ON historical_edges(binary_sha256,target_rva);
        CREATE VIEW historical_verified_relative AS
          SELECT binary_sha256,source_rva,target_rva,kind,count(*) AS evidence_count
          FROM historical_edges WHERE status='relative_bytes_verified'
          GROUP BY binary_sha256,source_rva,target_rva,kind;
        """)
        db.executemany("INSERT INTO historical_edges VALUES(?,?,?,?,?,?,?,?)",(
            (r["binary_sha256"],r["source_rva"],r["target_rva"],r["kind"],r["status"],
             r["source_file"],r["csv_line"],json.dumps(r,ensure_ascii=False,sort_keys=True)) for r in records))
        db.commit()
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","SQLite integrity")
    finally:
        db.close()
    with (out/"historical_edges.jsonl").open("w",encoding="utf-8") as f:
        for r in records:
            f.write(json.dumps(r,ensure_ascii=False,sort_keys=True)+"\n")
    result={"inventory_records":inventory["indexed_csv_records"],"source_tables":len(CONFIG["tables"]),
            "records":len(records),"statuses":dict(status),"unique_verified_relative_edges":len(unique),
            "modules":{k:{"sha256":v.sha,"image_base":v.base,"image_size":v.size} for k,v in images.items()},
            "scope":"Relative bytes and targets only; not proof of instruction reachability, function boundaries, indirect COM targets or equivalence."}
    (out/"historical_graph_summary.json").write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(result,indent=2))
    require(status["byte_or_target_disagreement"]==0,"Historical discrepancies preserved in artifact; review required")

if __name__=="__main__":
    main()
