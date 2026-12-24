# Ghidra 12.2 targeted decompilation — 2026-12-23

## Reproducibility and custody

GitHub Actions run [51474482105](https://github.com/alexoaraujo/sorteio/actions/runs/51474482105) completed **successfully** on commit `1a3a9da096404c825cc1fdf8a737dc2f6318edfe`. Job: `targeted-ghidra` (ID `159071602333`).

- Official Ghidra 12.2 release archive SHA-256: `2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67`.
- JDK: Temurin 25.0.5.
- Input: `MSVBVM60.DLL`, 1,386,496 bytes.
- Input SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.
- Original and working-copy SHA-256 values match.
- Ghidra exported 21/21 requested containing functions, 23 global references, 26 function references, and zero unresolved requested function addresses.
- Artifact: `msvbvm60-targeted-ghidra-51474482105-1`, ID `17721833214`, GitHub artifact digest `sha256:4d2c4136473e204e77dfa2c965029d7e199bee1540f6192c16a453d2aa891c4f`.

The run was on the updated `1a3a9da` commit. An earlier run checked out `f08198d` and was cancelled by a runner shutdown signal; it produced no artifact and is superseded by the successful run above.

## Decompiler corroboration

The Ghidra pseudocode and exported xrefs independently corroborate key static observations already byte-locked by the Python/Capstone auditors:

1. **Primary per-index array initializer — `66004933`.** Ghidra identifies the initializer as a containing function. It allocates two parallel arrays of `param_1 * 4` bytes, iterates from index 16, uses tuple offsets beginning at `0x40`, and performs two hash lookups/inserts per index with function pointers `66068653` and `66068685`. It stores the arrays at `6610EC50` and `6610EC58`, and the count at `6610EC54`.
2. **Secondary initializer — `66009AF7`.** It registers `66067109` in the same hash helper/table `6610EC40`, and populates a separate table `6610F160`. Ghidra's function-xref export records its direct caller at `66009A1D` as `NO_FUNCTION`; the byte-level owner audit remains the authoritative caller proof.
3. **Three-DWORD hash helper — `66004AC5`.** Pseudocode materializes a three-DWORD local tuple, computes a hash with `66004B13`, searches with `66004B30`, and inserts through `66004BA4` when no existing node is found. `66004B13` sums three DWORDs and returns modulo `0x35` (53).
4. **Array lifecycle.** Ghidra global-xrefs show reads/writes of `6610EC50`, `6610EC54`, and `6610EC58` from the initializer, helper `66009BD3`, cleanup `6600EA20`, and routines including `66059C7D`. The cleanup pseudocode frees and nulls both array globals.
5. **Receiver path.** Ghidra identifies `660653AB` as a fastcall routine decrementing the field at `receiver+8`, conditionally calling `66059C7D(receiver, 0)`. The decompilation of `66068595` reads fields at offsets `+0x26`, `+0x30`, and `+0xCE`; wrapper `66068653` calls it and, on a negative result, uses `660A0394`. The other wrapper `66068685` also calls `660A0394` on its success/error-conversion path.
6. **Thunk `660687A4`.** Ghidra confirms the `param_1 - 0x14` adjustment before calling `66068595`, consistent with the previously byte-locked thunk analysis.

## Important limits

- Ghidra's pseudocode is a decompiler interpretation, not source recovery; compiler artifacts, incorrect inferred types, and unresolved external APIs remain possible.
- The xref CSV labels some caller sites `NO_FUNCTION`; this is a function-boundary/analysis limitation, not evidence that the calls do not exist. Prefer the independently byte-locked CFG and direct-call audits for those paths.
- Ghidra's `FUN_66004B30` output should be interpreted together with the byte-locked descriptor and node-layout audit; its inferred pointer types are not authoritative semantic types.
- This run does **not** identify the consumer that invokes entries stored in the hash table, prove callback invocation, establish COM vtable/class identity, or prove that receivers at `660653AB` and `66068595` are the same instance.
- No EXE, DLL, OCX, TLB, COM entry point, or target process was executed. The original binary was only read and copied byte-for-byte for static analysis.

## Reproduction

Workflow: `.github/workflows/90-sorteio-msvbvm60-targeted-ghidra.yml`.

Artifact contents include `summary.md`, `function-index.csv`, `function-xrefs.csv`, `global-xrefs.csv`, 21 pseudocode files under `functions/`, `ghidra-headless.log`, and `SHA256SUMS.txt`.

The Ghidra results corroborate the existing hash-table/array and receiver-path model. The next static objective remains locating every consumer/read/indirect invocation path for the arrays and hash table, then tracing the four `66068595` receiver arguments against the ESI-derived argument path at `66059C7D`. Same-instance identity remains **UNRESOLVED**.
