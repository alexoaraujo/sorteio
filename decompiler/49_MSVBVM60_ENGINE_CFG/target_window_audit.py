#!/usr/bin/env python3
"""Byte-locked linear instruction windows for selected MSVBVM60 VAs; no function inference."""
import argparse, csv, hashlib, json, pathlib, struct
import pefile
import capstone

SOURCE_SIZE = 1_386_496
SOURCE_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
SOURCE_BLOB = "794c35890febf980e4d86402a72bb58d83139110"
IMAGE_BASE = 0x66000000
TARGETS = [0x6605B67C, 0x66059C7D, 0x660653AB, 0x66068595, 0x660687A4, 0x660FD05D, 0x66103C99]
WINDOW = 48

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dll", required=True, type=pathlib.Path)
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()
    data = args.dll.read_bytes()
    sha = hashlib.sha256(data).hexdigest()
    blob = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
    assert len(data) == SOURCE_SIZE and sha == SOURCE_SHA256 and blob == SOURCE_BLOB
    pe = pefile.PE(data=data, fast_load=False)
    assert pe.OPTIONAL_HEADER.ImageBase == IMAGE_BASE
    sections = []
    for s in pe.sections:
        sections.append({
            "name": s.Name.rstrip(b"\0").decode("ascii", "replace"),
            "va": IMAGE_BASE + s.VirtualAddress,
            "rva": s.VirtualAddress,
            "raw_offset": s.PointerToRawData,
            "raw_size": s.SizeOfRawData,
            "virtual_size": s.Misc_VirtualSize,
            "executable": bool(s.Characteristics & 0x20000000),
            "data": data[s.PointerToRawData:s.PointerToRawData+s.SizeOfRawData],
        })
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    md.detail = True
    rows, summaries = [], []
    for target in TARGETS:
        section = next((s for s in sections if s["executable"] and s["va"] <= target < s["va"] + min(s["raw_size"], s["virtual_size"] or s["raw_size"])), None)
        assert section, f"target not in executable section: {target:08X}"
        off = section["raw_offset"] + target - section["va"]
        size = min(WINDOW, section["raw_offset"] + section["raw_size"] - off)
        raw = data[off:off+size]
        decoded = list(md.disasm(raw, target))
        target_row = {
            "target": f"{target:08X}", "section": section["name"],
            "window_bytes": len(raw), "raw_hex": raw.hex(),
            "linear_instruction_count": len(decoded),
            "instructions": [{
                "va": f"{i.address:08X}", "bytes": bytes(i.bytes).hex(),
                "mnemonic": i.mnemonic, "op_str": i.op_str,
                "end_va": f"{i.address+i.size:08X}",
            } for i in decoded],
            "interpretation": "Linear decode anchored at requested VA only; not a function boundary, reachability, or runtime-semantics claim.",
        }
        summaries.append({k: target_row[k] for k in ("target", "section", "window_bytes", "linear_instruction_count", "raw_hex", "interpretation")})
        for i in decoded:
            rows.append({"target": f"{target:08X}", "instruction_va": f"{i.address:08X}", "bytes": bytes(i.bytes).hex(), "mnemonic": i.mnemonic, "op_str": i.op_str, "end_va": f"{i.address+i.size:08X}"})
    relrefs = {f"{t:08X}": [] for t in TARGETS}
    dwordrefs = {f"{t:08X}": [] for t in TARGETS}
    for s in sections:
        raw = s["data"]
        for off in range(max(0, len(raw)-4)):
            op = raw[off]
            if s["executable"] and op in (0xE8, 0xE9):
                dest = (s["va"] + off + 5 + struct.unpack_from("<i", raw, off+1)[0]) & 0xffffffff
                if dest in TARGETS:
                    site = s["va"] + off
                    decoded = list(md.disasm(raw[off:off+5], site, count=1))
                    valid = bool(decoded and decoded[0].size == 5 and decoded[0].mnemonic in ("call", "jmp") and decoded[0].operands and decoded[0].operands[0].type == capstone.x86.X86_OP_IMM and (decoded[0].operands[0].imm & 0xffffffff) == dest)
                    relrefs[f"{dest:08X}"].append({"site": f"{site:08X}", "opcode": "CALL" if op==0xE8 else "JMP", "bytes": raw[off:off+5].hex(), "section": s["name"], "decode_validated": valid})
            if off <= len(raw)-4:
                value = struct.unpack_from("<I", raw, off)[0]
                if value in TARGETS:
                    dwordrefs[f"{value:08X}"].append({"site": f"{s['va']+off:08X}", "section": s["name"], "executable": s["executable"]})
    for item in summaries:
        item["relative_call_jump_xrefs"] = relrefs[item["target"]]
        item["raw_dword_xrefs"] = dwordrefs[item["target"]]
    validated_refs = [x for values in relrefs.values() for x in values if x["decode_validated"]]
    all_relrefs = [x for values in relrefs.values() for x in values]
    assert len(validated_refs) == 11 and len(validated_refs) == len(all_relrefs), "all 11 direct CALL/JMP xrefs must decode exactly"
    report = {
        "status": "PASS_BYTE_LOCKED_TARGET_WINDOWS",
        "semantic_status": "LINEAR_DECODE_ONLY_NO_FUNCTION_BOUNDARIES_INFERRED",
        "source": {"size": len(data), "sha256": sha, "git_blob_sha1": blob, "image_base": f"{IMAGE_BASE:08X}"},
        "window_size": WINDOW, "target_count": len(TARGETS),
        "validated_relative_call_jump_reference_count": len(validated_refs),
        "targets": summaries,
    }
    args.out.mkdir(parents=True, exist_ok=False)
    (args.out/"target-window-audit.json").write_text(json.dumps(report, indent=2)+"\n", encoding="utf-8")
    with (args.out/"target-window-instructions.csv").open("w", newline="", encoding="utf-8") as f:
        w=csv.DictWriter(f, fieldnames=["target","instruction_va","bytes","mnemonic","op_str","end_va"])
        w.writeheader(); w.writerows(rows)
    print(json.dumps({"status":report["status"],"semantic_status":report["semantic_status"],"targets":[{"target":x["target"],"section":x["section"],"instructions":x["linear_instruction_count"],"rel_xrefs":len(x["relative_call_jump_xrefs"]),"dword_xrefs":len(x["raw_dword_xrefs"])} for x in summaries]}, indent=2))

if __name__ == "__main__":
    main()
