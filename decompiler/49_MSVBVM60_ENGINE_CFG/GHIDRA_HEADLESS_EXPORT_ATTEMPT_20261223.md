# Ghidra headless export attempt — 2026-12-23

## Outcome

**Stopped before export; no selected decompilations were produced.** This is a resource-safety record, not a successful recovery checkpoint.

- Source: `D:\PROJETO-AUDITORIA\original\Loto\Decompiler\Sorteio\MSVBVM60.DLL`
- Verified SHA-256 before import: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`
- Ghidra: 12.2 PUBLIC; JDK: 25.0.5.1+2.
- New isolated project: `D:\Ghidra_Loto\_ghidra_projects\MSVBVM60_Original_Export_20261223_R1`
- Requested output: `D:\Ghidra_Loto\_msvbvm60_export_20261223_R1`
- Run options: `-analysisTimeoutPerFile 300 -max-cpu 2`; the launched Java command line showed `-Xmx2G`.
- The import reached `ANALYZING all memory and code` and applied the `windows_vs12_32` data archive.

## Resource stop

During full auto-analysis, native Ghidra `decompile.exe` child processes repeatedly reached approximately 3.8–3.9 GB working set. At one observation, three decompiler children used about 1.03 GB, 1.05 GB and 0.96 GB, alongside about 1.01 GB for Java; physical RAM available fell to approximately 0.4 GB.

The headless Java process and remaining decompiler children were terminated to prevent host exhaustion. A subsequent check found no Java/decompile processes and approximately 8.14 GB free physical RAM. The terminal wrapper exited with code 1 after the deliberate stop.

## Evidence and limitations

- The per-run log is `D:\Ghidra_Loto\_msvbvm60_export_20261223_R1.log`.
- The run did not reach the post-script exporter. The requested output directory and `selected-decompilation-status.csv` were not created.
- The isolated Ghidra project directory is retained for inspection; it is not asserted to contain a complete or reusable analysis.
- Historical Ghidra projects and their lock files were not modified or removed.
- No original executable or DLL was run. No SQL database was accessed or changed.

## Next safe approach

Do not repeat full auto-analysis on this host with the current configuration. First inspect the retained partial project and exporter script. Develop a separate targeted, no-full-analysis workflow that verifies each target's function boundary before disassembly/decompilation, processes one target at a time, and records bounded output. Do not force function creation at an address unless independent evidence establishes that it is a function entry.
