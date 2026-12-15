#!/usr/bin/env python3
"""Toolchain smoke tests and read-only PE loading; never executes Sorteio binaries."""
import argparse, hashlib, json, pathlib, sys
import angr, pefile, unicorn
from unicorn import Uc, UC_ARCH_X86, UC_MODE_32
from unicorn.x86_const import UC_X86_REG_EAX

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", type=pathlib.Path, required=True)
    ap.add_argument("--out", type=pathlib.Path, required=True)
    a = ap.parse_args()
    repo = a.repo.resolve()
    targets = [
        repo / "decompiler/sorteio_original/Sorteio.exe",
        repo / "decompiler/sorteio_original/MSVBVM60.DLL",
        repo / "decompiler/sorteio_original/MSDERUN.DLL",
    ]
    expected_blobs = {
        "Sorteio.exe": "5019e05de395fb5f3878bb2cc6ec959b7fc03f49",
        "MSVBVM60.DLL": "794c35890febf980e4d86402a72bb58d83139110",
        "MSDERUN.DLL": "c5c130af8992bc7558a7863a546f5d4fa3bd965b",
    }
    report = {"status": "PASS", "execution_scope": "static loading only; original executables are not run",
              "python": sys.version, "angr": getattr(angr, "__version__", "unknown"),
              "unicorn": getattr(unicorn, "__version__", "unknown"), "pefile": getattr(pefile, "__version__", "unknown"),
              "binaries": []}
    for path in targets:
        raw = path.read_bytes()
        blob_hash = hashlib.sha1(f"blob {len(raw)}\0".encode("ascii") + raw).hexdigest()
        if blob_hash != expected_blobs[path.name]:
            raise RuntimeError(f"{path.name}: original Git blob hash mismatch: {blob_hash}")
        pe = pefile.PE(str(path), fast_load=True)
        machine = pe.FILE_HEADER.Machine
        if machine != 0x14c:
            raise RuntimeError(f"{path.name}: expected IMAGE_FILE_MACHINE_I386, got 0x{machine:04x}")
        project = angr.Project(str(path), auto_load_libs=False)
        obj = project.loader.main_object
        report["binaries"].append({
            "name": path.name, "git_blob_sha1": blob_hash, "machine": f"0x{machine:04x}", "entry": f"0x{obj.entry:x}",
            "image_base": f"0x{obj.mapped_base:x}", "sections": len(list(obj.sections)),
            "imports": len(list(obj.imports))
        })
    uc = Uc(UC_ARCH_X86, UC_MODE_32)
    base = 0x100000
    uc.mem_map(base, 0x1000)
    uc.mem_write(base, b"\xB8\x2A\x00\x00\x00\x90")
    uc.emu_start(base, base + 6)
    eax = uc.reg_read(UC_X86_REG_EAX)
    if eax != 42:
        raise RuntimeError(f"Unicorn x86 smoke test failed: EAX={eax}")
    report["unicorn_x86_smoke"] = {"status": "PASS", "eax": eax}
    a.out.parent.mkdir(parents=True, exist_ok=True)
    a.out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, indent=2))

if __name__ == "__main__":
    main()
