# Byte-locked target-window audit

Date: 2026-12-23

## Source lock

- File: `decompiler/sorteio_original/MSVBVM60.DLL`
- Size: 1,386,496 bytes
- SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`
- Git blob SHA-1: `794c35890febf980e4d86402a72bb58d83139110`
- Image base: `66000000`

## Method and scope

`target_window_audit.py` decodes a fixed 48-byte window linearly from each of seven requested VAs, and scans executable PE sections for relative E8/E9 candidates. Each relative candidate is independently decoded at its exact site and retained as a validated call/jump only when Capstone confirms a five-byte CALL/JMP with the exact requested destination. It also records raw DWORD occurrences separately; those occurrences are not treated as pointers or control-flow references.

No function boundaries are created or inferred. No Ghidra auto-analysis, DLL execution, COM activation, or process-memory access is used.

## Results

| Requested VA | PE section | Linear instructions | Validated direct CALL/JMP references | Raw DWORD occurrences |
|---|---|---:|---:|---:|
| `6605B67C` | `.text` | 20 | 1 | 0 |
| `66059C7D` | `.text` | 15 | 3 | 0 |
| `660653AB` | `.text` | 19 | 3 | 0 |
| `66068595` | `.text` | 17 | 4 | 0 |
| `660687A4` | `.text` | 20 | 0 | 33 |
| `660FD05D` | `ENGINE` | 17 | 0 | 0 |
| `66103C99` | `ENGINE` | 16 | 0 | 0 |

Validated direct call references:

- `6605B67C`: `CALL 66059D10`.
- `66059C7D`: `CALL 66034B6A`, `6605B4CC`, `660653D3`.
- `660653AB`: `CALL 66048E08`, `6604A0D6`, `6605A047`.
- `66068595`: `CALL 6606865B`, `66068746`, `6606877A`, `660687B0`.

All 11 relative-reference candidates decoded as exact five-byte direct calls to the requested VA. There were no unvalidated relative candidates among the reported set.

`660687A4` has 33 raw four-byte occurrences in executable `.text` bytes, but none was proven to be a call/jump or a pointer-table entry by this audit. Treat them only as raw occurrences pending instruction/data-context analysis.

The direct calls provide stronger entry evidence for the first four targets than the earlier no-analysis Ghidra import alone. They still do not prove complete function extents, uniqueness of entry, caller semantics, or runtime reachability. The two ENGINE targets are separately covered by the existing 551-byte ProcCallEngine and 14-byte MethCallEngine byte-locked analysis.

## Reproduction

```powershell
$env:PYTHONPATH = 'D:\\Ghidra_Loto\\_analysis_msvbvm60_engine_20261223\\_deps'
python decompiler/49_MSVBVM60_ENGINE_CFG/target_window_audit.py --dll decompiler/sorteio_original/MSVBVM60.DLL --out <fresh-output-directory>
```

The generated `target-window-audit.json` and `target-window-instructions.csv` are the machine-readable evidence. Linear decoding is a byte view, not decompilation or semantic reconstruction.
