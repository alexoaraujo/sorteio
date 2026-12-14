#!/usr/bin/env bash
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
tmp="$RUNNER_TEMP/recovery-tools"
mkdir -p "$tmp"
cd "$tmp"
curl --fail --location --retry 3 'https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_12.2_build/ghidra_12.2_PUBLIC_20261016.zip' -o ghidra.zip
echo '2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67  ghidra.zip' | sha256sum -c -
unzip -q ghidra.zip
curl --fail --location --retry 3 'https://sourceware.org/pub/binutils/releases/binutils-2.47.tar.xz' -o binutils.tar.xz
echo '154ab23b60070e8f27013c22977f1129425d67d1e8acd6e13010e617811e4cff  binutils.tar.xz' | sha256sum -c -
tar -xf binutils.tar.xz
mkdir build-binutils
cd build-binutils
../binutils-2.47/configure --target=i686-w64-mingw32 --disable-nls --disable-werror --disable-gdb --disable-gdbserver --disable-sim --disable-gprof --disable-gprofng --disable-gas --disable-ld --disable-gold --without-zstd
make -j"$(nproc)" MAKEINFO=true all-binutils
test -x binutils/objdump
binutils/objdump --version | head -n 1
headless="$(find "$tmp" -path '*/support/analyzeHeadless' -type f -print -quit)"
test -n "$headless" && test -x "$headless"
printf 'RECOVERY_OBJDUMP=%s\nRECOVERY_GHIDRA=%s\n' "$PWD/binutils/objdump" "$headless" >> "$GITHUB_ENV"
