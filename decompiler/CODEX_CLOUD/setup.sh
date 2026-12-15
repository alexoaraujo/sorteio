#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/../.." && pwd)"
test "$(uname -s)" = Linux
python3 -c 'import sys; assert sys.version_info[:2] == (3,12), "Use Python 3.12"'
# No AWS authentication, infrastructure, downloads of original PE files, or PE execution.
# Fresh temporary environment, no global package modifications.
venv="$HOME/.cache/sorteio-codex-cloud/venv"
mkdir -p "$(dirname "$venv")"
python3 -m venv "$venv"
"$venv/bin/python" -m pip install --disable-pip-version-check --index-url https://pypi.org/simple -r "$root/decompiler/CODEX_CLOUD/requirements.txt"
"$venv/bin/python" -m pip check
printf '%s\n' 'SETUP_OK: static analysis dependencies; AWS authentication not attempted.'
