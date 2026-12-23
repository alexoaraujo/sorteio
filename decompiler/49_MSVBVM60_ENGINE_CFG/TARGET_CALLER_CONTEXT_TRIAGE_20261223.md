# MSVBVM60 target caller-context triage

Date: 2026-12-23
Branch: `work/msvbvm60-engine-cfg-20261223`
Source lock: `MSVBVM60.DLL` SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## Scope

This is a first-pass interpretation of instruction context already present in the 48-byte, byte-locked windows. It does not claim complete caller basic blocks, full function boundaries, runtime reachability, or COM identity. No new bytes outside those windows were inferred.

## Direct caller/callee evidence

| Call site | Direct target | Evidence |
|---|---|---|
| `660653D3` | `66059C7D` | Exact five-byte E8; immediately preceded by `push 0`, `push ecx`. |
| `660687B0` | `66068595` | Exact five-byte E8; immediately preceded by `mov ecx, esi`, where `esi = [ebp+8] - 0x14`. |

The complete byte-locked inventory remains in `target-window-audit.json`; this table is only the subset whose caller setup is visible in the exported target windows.

## Observed data-flow

### `660653AB` -> `66059C7D`

At `660653AB`, the window shows:
- decrement of `dword ptr [ecx+8]`;
- load of the updated value into ESI and a zero test;
- conditional tests of flags at `[ecx+0x27]`, an object reached through `[ecx+0x28]`, and a byte at `[eax+3]`;
- when the shown conditions reach the call path, `push 0`, `push ecx`, then `CALL 66059C7D`;
- after return, `eax = esi`.

At `66059C7D`, after saving EBX/EBP/ESI/EDI, the first stack argument is loaded from `[esp+0x10]` into ESI. It then reads `[esi+0x30]`, checks it for null, reads `[eax+0x2c]`, stores that value at `[esp+0x14]`, sets `ecx = esi`, and calls `66065395`.

This proves the visible caller passes ECX as the first stack argument and zero as the second. It does not establish the callee's full prototype or semantic name. The refcount-like decrement and conditional cleanup are structural observations only; ownership semantics remain unproven.

### `660687A4` -> `66068595`

At `660687A4`, the window shows:
- load of the first stack argument into EAX;
- `esi = eax - 0x14`;
- `ecx = esi`;
- `CALL 66068595`;
- test of EAX and a conditional branch;
- on the zero-return path, push of the address of the original first argument and ESI, followed by `CALL 66058D44`;
- a negative result from that call leads to the shared helper `66064460`, with `0x6602E8E0` and the result value pushed.

At `66068595`, the entry window saves EBP, allocates 0x0c bytes, saves ESI/EDI, copies ECX into EDI, tests bit 1 at `[edi+0x26]`, and compares `[edi+0xce]` with `0xff`. The shown error path pushes `0x6602E8E0` and `0x800A02DF`, calls `66064460`, then returns through the displayed epilogue.

This is consistent with `66068595` being invoked as an ECX-based helper on the adjusted pointer `arg1-0x14`. It does not prove that the adjusted pointer is a COM interface, identify a vtable, or establish the semantic meaning of the status value.

## The 33 raw DWORD occurrences for `660687A4`

The 33 sites listed in `target-window-audit.json` remain **unclassified raw four-byte matches**. The source audit deliberately does not treat them as pointers, function references, jump-table entries, or callsites. Their surrounding bytes must be disassembled from the original locked DLL and checked for instruction alignment and operand encoding before any classification.

## Remaining work

1. Extract bounded byte windows around all 11 direct CALL sites, including predecessor instructions and branch context, from the exact source DLL.
2. Decode each of the 33 raw DWORD sites at candidate instruction boundaries and distinguish immediate constants, embedded data, and genuine address-bearing operands.
3. Only after that classification, decide which target merits a separate Ghidra `-noanalysis` or narrowly scoped analysis invocation.
4. Preserve the unresolved `[ESP+14h]` provenance and COM receiver identity as separate questions; this triage does not close them.

No original DLL was executed, no COM object was activated, and no SQL Server was accessed or modified.
