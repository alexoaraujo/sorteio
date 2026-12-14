"""Strict source custody across the documented directory relocation."""
import pathlib
import subprocess

ORIGINAL = "decompiler/sorteio_original"
LEGACY = "Sorteio"

def historical_target(target):
    prefix = ORIGINAL + "/"
    return LEGACY + "/" + target[len(prefix):] if target.startswith(prefix) else target

def tree_entries(root, rev, directory):
    data = subprocess.check_output(["git", "-C", str(root), "ls-tree", "-r", "-z",
                                    rev + ":" + directory])
    result = {}
    for record in data.split(b"\0"):
        if not record:
            continue
        info, path = record.split(b"\t", 1)
        result[path.decode("utf-8")] = info
    if not result:
        raise ValueError("empty custody tree: " + directory)
    return result

def original_entries(entries):
    # Three historical decompiler outputs were moved out before relocation.
    # They are not original binaries. No other deletion/change is permitted.
    derived = {"decompile/Sorteio.bas", "decompile/Sorteio.txt", "decompile/Sorteio.vdd"}
    return {k: v for k, v in entries.items() if k not in derived}

def verify_relocation(root, commit):
    before = original_entries(tree_entries(root, commit, LEGACY))
    after = original_entries(tree_entries(root, "HEAD", ORIGINAL))
    if before != after:
        raise ValueError("original source tree changed beyond documented relocation")
    # Only the extractor's path correction is allowed; extracted bytes remain pinned.
    mdac = "decompiler/MDAC_TYP_extraido"
    old = tree_entries(root, commit, mdac)
    new = tree_entries(root, "HEAD", mdac)
    for entries in (old, new):
        entries.pop("extract.py", None)
    if old != new:
        raise ValueError("historical MDAC content changed")
    subprocess.run(["git", "-C", str(root), "diff", "--exit-code", "HEAD", "--",
                    ORIGINAL, mdac], check=True)
