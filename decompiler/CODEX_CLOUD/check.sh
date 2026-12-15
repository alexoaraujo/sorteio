#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/../.." && pwd)"
py="$HOME/.cache/sorteio-codex-cloud/venv/bin/python"
test -x "$py"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
"$py" "$root/decompiler/CODEX_CLOUD/validate.py"
"$py" -B "$root/decompiler/CODEX_CLOUD/test_policy.py"
"$py" -B -O "$root/decompiler/CODEX_CLOUD/test_policy.py"
"$py" "$root/decompiler/39_WINDOWS_ANALYSIS_LAB/verify_toolchain.py" --repo "$root" --out "$out/toolchain-smoke.json"
printf '%s\n' 'PASS_CODEX_CLOUD_STATIC: no original PE execution, no AWS API calls.'
