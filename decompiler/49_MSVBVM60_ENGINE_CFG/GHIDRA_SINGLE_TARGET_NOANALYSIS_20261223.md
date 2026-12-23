# Ghidra single-target, no-auto-analysis validation

Date: 2026-12-23
Branch: `work/msvbvm60-engine-cfg-20261223`

## Purpose

Replace the earlier global function-inventory exporter with a bounded, one-address-per-run probe. The earlier exporter enumerated every function before decompilation, which is not suitable after the full Ghidra analysis exhausted host memory.

## Implemented probe

`ghidra_scripts/ExportMSVBVM60SingleTarget.java`:

- accepts exactly one VA and one output directory;
- checks the target memory block and executable permission;
- looks up only an already-defined containing function or exact-entry function;
- does not enumerate the global function manager;
- does not create or force a function boundary;
- reports `NO_EXISTING_FUNCTION_BOUNDARY` without attempting decompilation when no function exists;
- rejects non-executable blocks and external functions;
- decompiles at most one existing function with a 15-second timeout;
- emits a per-target status file and, only on success, one C output file.

## Validation performed

1. Compiled with the installed JDK 25 compiler against the 208 JAR files in Ghidra 12.2. Compilation exit code: 0. Class output: `D:\\Ghidra_Loto\\_java_compile_msvbvm60_single_target\\ExportMSVBVM60SingleTarget.class`.
2. Ran Ghidra 12.2 headless against the original DLL in a new isolated project using `-noanalysis`, `-max-cpu 1`, and the single-target script for `6605B67C`.
3. Headless process exit code: 0; runtime approximately 35 seconds.
4. The script executed and produced:
   - memory block `.text`;
   - executable memory: `true`;
   - existing function found: `false`;
   - status: `NO_EXISTING_FUNCTION_BOUNDARY`;
   - no decompilation attempted and no C file emitted.
5. Original DLL SHA-256 rechecked:
   `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.
6. Host free memory after completion: approximately 7.54 GB. No Java or decompile process remained.

## Interpretation

This is a successful validation of the bounded script's compile/runtime behavior and its safe no-function path. It is **not** a successful decompilation of `6605B67C`, does not prove a function boundary, and does not validate the other six addresses.

The no-analysis import is an intentional control experiment: Ghidra did not generate function boundaries automatically, and the exporter correctly refused to invent one. The isolated project is retained at:

`D:\\Ghidra_Loto\\_ghidra_projects\\MSVBVM60_Targeted_NoAnalysis_20261223_R2`

Target output:

`D:\\Ghidra_Loto\\_msvbvm60_targeted_noanalysis_R2\\6605B67C\\target-6605B67C-status.txt`

## Next safe steps

1. Use the byte-locked PE/Capstone evidence to establish instruction starts and conservative boundaries for each target independently.
2. Only after boundary evidence exists, run the single-target exporter on a separate analyzed project or import with narrowly scoped analysis.
3. Keep each target in a separate invocation and monitor memory before proceeding.
4. Do not repeat full-image auto-analysis or modify historical Ghidra projects.
