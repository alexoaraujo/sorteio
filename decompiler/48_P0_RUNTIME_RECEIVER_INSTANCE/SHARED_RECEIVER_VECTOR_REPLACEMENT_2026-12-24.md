# Shared 16-DWORD receiver-vector replacement path — 2026-12-24

## Evidence source and custody

This follow-up analyzes the Ghidra 12.2 export from successful GitHub Actions run [51475594089](https://github.com/alexoaraujo/sorteio/actions/runs/51475594089), artifact `msvbvm60-targeted-ghidra-51475594089-1` (ID `17723490520`). The artifact was downloaded and inspected locally. It identifies the same byte-locked input `MSVBVM60.DLL` (1,386,496 bytes; SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`) and reports 21/21 target functions decompiled, 23 global references, 26 function references, and zero unresolved requested targets.

No PE/COM code was executed. This report describes Ghidra pseudocode and xref output as static-analysis evidence, not recovered source.

## 1. A newly visible consumer of the first parallel array

The decompilation of `66059C7D` reveals a concrete use of `6610EC50` that was not described in the earlier array-provenance summary:

- The routine calls `660653AB(param_1)`.
- On the branch where `*(DWORD *)(param_1 + 0x28) + 0x104` is nonzero, it calls `66009BD3(param_1, 6610EC50, 0x10)`.
- The helper `66009BD3` compares `*(DWORD *)param_1` with the global destination pointer. If they differ, it copies exactly 16 DWORDs from the memory addressed by the current first DWORD into the destination array. It then writes the destination pointer into `*(DWORD *)param_1`.

The decompiler-level dataflow is therefore:

1. Read the receiver's first DWORD as a source pointer.
2. Copy 16 DWORDs (64 bytes) from that source into the shared `6610EC50` buffer.
3. Replace the receiver's first DWORD with the shared buffer pointer.

This is a **16-DWORD receiver-vector replacement/copy path**. It is a substantially more specific use than merely knowing that the global is an array of returned hash-node pointers.

## 2. What this does and does not establish

The sequence is consistent with temporary replacement or preservation of a receiver-associated 16-entry pointer vector. It is tempting to call this a vtable swap, but that semantic label is not proven by the current evidence. In particular:

- We have not established whether the first DWORD is a COM vtable pointer, an application-owned dispatch vector, or another pointer-bearing structure.
- We have not traced every write to the receiver's first DWORD or every read through the replacement pointer.
- The second parallel array `6610EC58` has not yet been tied to an equivalent copy/replacement path.
- We have not identified the condition producer for the `+0x104` field or proven lifecycle/ownership of the shared buffer under concurrency/reentrancy.
- This path alone does not prove that the four `66068595` callers receive the same object instance.

## 3. Other relevant static references

The Ghidra global-xref export records:

- `6610EC50`: reads/writes in initializer `66004933`, helper `66009BD3`, cleanup `6600EA20`, and references at `6605A059` and `6605A341` (the latter is not assigned a containing function by this targeted analysis).
- `6610EC58`: initialization, cleanup, and count/array-related references in `66004933` and `6600EA20`.
- `6610EC54`: count write in `66004933` and a comparison at `6601F46F`; the latter is not independently function-owned in this export.
- `66009BD3`: direct calls at `66009A2F`, `6605A060`, `6605A1CF`, and `6605A34C`. Only the first call at `6605A060` is assigned to `FUN_66059C7D` by the current Ghidra database.

These references are leads, not complete use-def chains. Ghidra's targeted mode deliberately disables broad auto-analysis; rows marked `NO_FUNCTION` must not be treated as unreachable or ownerless code.

## 4. Next static proof objectives

1. Decode and validate the callsite at `6605A060` and the branch conditions around it directly from the original DLL bytes.
2. Resolve the containing functions and argument provenance for `66009A2F`, `6605A1CF`, and `6605A34C`.
3. Trace all reads and writes of the receiver's first DWORD and the shared buffers `6610EC50` / `6610EC58`, including the paired wrapper entries `66068653` / `66068685`.
4. Identify whether the second buffer is used for a corresponding 16-DWORD vector replacement.
5. Only after those steps, test whether the replaced vectors correspond to interface dispatch tables and whether any receiver identity chain reaches `66068595`.

**Current conclusion:** the first global array is used as a 16-DWORD copy destination and then installed into the receiver's first DWORD on a conditional cleanup path. This is confirmed at the Ghidra pseudocode/xref level; raw-byte CFG and complete provenance validation remain pending. COM-vtable identity, callback invocation, and same-instance identity remain **UNPROVEN / UNRESOLVED**.
