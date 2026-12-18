#!/usr/bin/env python3
"""Restore the pinned MSVBVM60 Ghidra project without re-running autoanalysis."""
import hashlib, io, json, os, pathlib, subprocess, tarfile, zipfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
PIN = json.loads((ROOT / "decompiler/19_MSVBVM60_RESUME/prior-artifacts.json").read_text())
EXPECTED_SOURCE = PIN["source_sha256"]
PROJECT = next(x for x in PIN["artifacts"] if x["name"] == "msvbvm60-project")

def sha(data):
    return hashlib.sha256(data).hexdigest()

def require(ok, message):
    if not ok:
        raise SystemExit(message)

def main():
    import sys
    require(len(sys.argv) == 2, "usage: restore_msvbvm60_project.py OUTPUT_DIR")
    out = pathlib.Path(sys.argv[1]).resolve()
    out.mkdir(parents=True, exist_ok=True)

    # Verify both repository copies; neither is modified or executed.
    source_paths = [
        ROOT / "decompiler/sorteio_original/MSVBVM60.DLL",
        ROOT / "decompiler/utilitários/MSVBVM60.DLL",
    ]
    for p in source_paths:
        require(p.is_file(), f"missing preserved source: {p}")
        require(sha(p.read_bytes()) == EXPECTED_SOURCE, f"source SHA-256 mismatch: {p}")

    archive = out / "pinned-project.zip"
    with archive.open("wb") as f:
        subprocess.run([
            "gh", "api",
            f"repos/{os.environ['GITHUB_REPOSITORY']}/actions/artifacts/{PROJECT['id']}/zip"
        ], stdout=f, check=True)

    blob = archive.read_bytes()
    require(len(blob) == PROJECT["size"], "project artifact size mismatch")
    require(sha(blob) == PROJECT["sha256"], "project artifact SHA-256 mismatch")

    with zipfile.ZipFile(io.BytesIO(blob)) as z:
        require(z.testzip() is None, "project ZIP CRC failure")
        names = [n for n in z.namelist() if not n.endswith("/")]
        require(len(names) == len(set(names)), "duplicate ZIP members")
        require("manifest.json" in names and "project.tar.gz" in names and "functions.tsv" in names and "analysis-status.txt" in names,
                f"required project archive member missing: {names}")
        manifest = json.loads(z.read("manifest.json"))
        require(manifest["commit"] == PIN["commit"], "project source commit mismatch")
        require(manifest["source_sha256"] == EXPECTED_SOURCE, "project source hash mismatch")
        require(set(names) == set(manifest["files"]) | {"manifest.json"}, "project ZIP member set mismatch")
        for name, meta in manifest["files"].items():
            data = z.read(name)
            require(len(data) == meta["size"] and sha(data) == meta["sha256"],
                    f"project member mismatch: {name}")
        project_data = z.read("project.tar.gz")
        require(sha(project_data) == PIN["project_sha256"], "Ghidra project tar SHA-256 mismatch")
        functions = z.read("functions.tsv")
        require(functions.startswith(b"rva\tname\n"), "function index header mismatch")
        analysis_status = z.read("analysis-status.txt").decode("utf-8").strip()
        require(analysis_status in {"timeout", "complete"}, "unknown Ghidra analysis status")

    with tarfile.open(fileobj=io.BytesIO(project_data), mode="r:gz") as t:
        members = t.getmembers()
        require(all(m.isfile() or m.isdir() for m in members), "unsafe tar member type")
        require(all(not pathlib.PurePosixPath(m.name).is_absolute() and ".." not in pathlib.PurePosixPath(m.name).parts for m in members),
                "unsafe tar path")
        t.extractall(out, filter="data")

    require((out / "recovery.gpr").is_file(), "recovery.gpr missing after extraction")
    require((out / "recovery.rep").is_dir(), "recovery.rep missing after extraction")
    (out / "restore-readback.json").write_text(json.dumps({
        "status": "PASS_PINNED_PROJECT_RESTORED",
        "prior_run": PIN["run"],
        "prior_commit": PIN["commit"],
        "source_sha256": EXPECTED_SOURCE,
        "project_sha256": PIN["project_sha256"],
        "artifact_id": PROJECT["id"],
        "artifact_size": len(blob),
        "artifact_sha256": sha(blob),
        "functions_index_bytes": len(functions),
        "analysis_status": analysis_status,
        "autoanalysis_repeated": False
    }, indent=2) + "\n")
    archive.unlink()
    print("PASS: pinned Ghidra project restored and independently verified")

if __name__ == "__main__":
    main()
