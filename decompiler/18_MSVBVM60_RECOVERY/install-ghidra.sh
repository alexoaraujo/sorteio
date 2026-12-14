#!/usr/bin/env bash
set -euo pipefail
tmp="$RUNNER_TEMP/ghidra-only"
mkdir -p "$tmp"
curl --fail --location --retry 3 'https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_12.2_build/ghidra_12.2_PUBLIC_20261016.zip' -o "$tmp/ghidra.zip"
echo "2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67  $tmp/ghidra.zip" | sha256sum -c -
unzip -q "$tmp/ghidra.zip" -d "$tmp"
test -x "$tmp/ghidra_12.2_PUBLIC/support/analyzeHeadless"
printf 'GHIDRA_HEADLESS=%s\n' "$tmp/ghidra_12.2_PUBLIC/support/analyzeHeadless" >> "$GITHUB_ENV"
