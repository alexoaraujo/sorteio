"""Read-only static audit of every tracked blob in decompiler at a pinned commit.

No imports of project code, execution of original binaries, network or cloud calls.
Reports metadata and issue categories, not file contents or credentials.
"""
import argparse
import ast
import csv
import hashlib
import io
import json
import re
import subprocess
import tokenize
from collections import Counter, defaultdict
from pathlib import Path, PurePosixPath


def git(*args):
    return subprocess.check_output(["git", *args])


def inventory(commit):
    entries = []
    for line in git("ls-tree", "-r", "-z", commit, "--", "decompiler").split(b"\0"):
        if not line:
            continue
        metadata, name = line.split(b"\t", 1)
        mode, kind, oid = metadata.decode("ascii").split()
        entries.append((name.decode("utf-8", "surrogateescape"), mode, kind, oid))
    return entries


def inspect(path, raw, paths):
    issues = []
    suffix = PurePosixPath(path).suffix.lower()
    if not raw:
        issues.append("empty_file")
    if suffix in {".exe", ".dll", ".ocx", ".cpl"}:
        if not raw.startswith(b"MZ"):
            issues.append("non_mz_binary_candidate")
        return issues
    if suffix == ".json":
        def pairs(items):
            result = {}
            for key, value in items:
                if key in result:
                    issues.append("duplicate_json_key")
                result[key] = value
            return result
        try:
            json.loads(raw, object_pairs_hook=pairs,
                       parse_constant=lambda value: (_ for _ in ()).throw(ValueError(value)))
        except (ValueError, UnicodeError, RecursionError):
            issues.append("invalid_json")
    elif suffix == ".py":
        try:
            encoding, _ = tokenize.detect_encoding(io.BytesIO(raw).readline)
            ast.parse(raw.decode(encoding), filename=path)
        except (SyntaxError, UnicodeError, LookupError, ValueError, RecursionError):
            issues.append("invalid_python_ast")
    elif suffix == ".csv":
        try:
            text = raw.decode("utf-8-sig")
        except UnicodeError:
            text = raw.decode("cp1252", errors="replace")
            issues.append("csv_non_utf8_review")
        try:
            try:
                dialect = csv.Sniffer().sniff(text[:8192], delimiters=",;\t|")
            except csv.Error:
                dialect = csv.excel
            rows = csv.reader(io.StringIO(text, newline=""), dialect, strict=True)
            widths = Counter(len(row) for row in rows if row)
            if len(widths) > 1:
                issues.append("csv_variable_row_width_review")
        except csv.Error:
            issues.append("csv_parse_review")
    elif suffix == ".vbp":
        text = raw.decode("cp1252", errors="replace")
        parent = PurePosixPath(path).parent
        for line in text.splitlines():
            match = re.match(r"^(Form|Module|Class|UserControl|Designer)\s*=\s*(.+)$", line, re.I)
            if not match:
                continue
            relative = match.group(2).split(";", 1)[-1].strip().strip('"').replace("\\", "/")
            if ":" in relative or relative.startswith("/"):
                issues.append("vbp_external_source_review")
                continue
            parts = []
            for part in (parent / relative).parts:
                if part == "..":
                    if parts:
                        parts.pop()
                elif part != ".":
                    parts.append(part)
            if "/".join(parts).casefold() not in paths:
                issues.append("vbp_missing_source_review")
    elif suffix in {".bas", ".cls", ".frm", ".ctl", ".dsr", ".sql", ".md", ".txt", ".sh", ".ps1", ".cjs", ".java", ".cpp", ".def"}:
        if b"\0" in raw and not raw.startswith((b"\xff\xfe", b"\xfe\xff")):
            issues.append("text_nul_review")
    return sorted(set(issues))


def audit(commit):
    commit = git("rev-parse", "--verify", commit + "^{commit}").decode().strip()
    entries = inventory(commit)
    paths = {path.casefold() for path, _, _, _ in entries}
    groups = defaultdict(list)
    for path, mode, kind, oid in entries:
        groups[oid].append((path, mode, kind))
    rows = []
    for oid, members in sorted(groups.items()):
        if any(kind != "blob" for _, _, kind in members):
            for path, mode, kind in members:
                rows.append(dict(path=path, mode=mode, oid=oid, kind=kind,
                                 issues=["non_blob_review"], bytes=None, sha256=None))
            continue
        raw = git("cat-file", "blob", oid)
        algo = "sha1" if len(oid) == 40 else "sha256"
        identity = hashlib.new(algo, b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()
        if identity != oid:
            raise RuntimeError("Git object identity mismatch: " + oid)
        digest = hashlib.sha256(raw).hexdigest()
        for path, mode, kind in members:
            issues = inspect(path, raw, paths)
            if mode == "120000":
                issues.append("symlink_review")
            rows.append(dict(path=path, mode=mode, kind=kind, oid=oid,
                             bytes=len(raw), sha256=digest, issues=issues))
    rows.sort(key=lambda row: row["path"])
    counts = Counter(issue for row in rows for issue in row["issues"])
    case_groups = defaultdict(list)
    for row in rows:
        case_groups[row["path"].casefold()].append(row["path"])
    return dict(commit=commit, scope="tracked decompiler blobs; structural checks only",
                files=len(rows), unique_objects=len(groups),
                bytes=sum(row["bytes"] or 0 for row in rows),
                duplicate_groups=sum(len(v) > 1 for v in groups.values()),
                duplicate_extra_paths=sum(len(v) - 1 for v in groups.values()),
                case_collisions=[v for v in case_groups.values() if len(v) > 1],
                issues=dict(sorted(counts.items())), entries=rows,
                semantic_equivalence_certified=False)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--commit", default="HEAD")
    parser.add_argument("--out", required=True, type=Path)
    args = parser.parse_args()
    report = audit(args.commit)
    if not report["files"]:
        raise SystemExit("No tracked decompiler entries; verify checkout and commit")
    args.out.write_text(json.dumps(report, ensure_ascii=True, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({k: v for k, v in report.items() if k != "entries"}, ensure_ascii=True))
    if report["issues"].get("invalid_json") or report["issues"].get("invalid_python_ast"):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
