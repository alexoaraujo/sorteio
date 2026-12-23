# Runtime receiver instance comparison — static readback

Date: 2026-12-23  
Branch: `work/runtime-receiver-instance-20261223`  
Audit script: `receiver_instance_audit.py`  
Latest script commit: `6311606a3e000fa51aad1d0683c4aa6bcb746d95`

## Source and method

The analysis read the repository's original `decompiler/sorteio_original/MSVBVM60.DLL` as PE bytes and used Capstone 5.0.9. It did not execute the DLL, invoke COM, inspect process memory, or create a dump.

- Size: 1,386,496 bytes.
- SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.
- Git blob SHA-1: `794c35890febf980e4d86402a72bb58d83139110`.
- Result: `PASS_STATIC_RECEIVER_COMPARISON`; semantic conclusion remains `PARTIAL`.
- The script was executed on the connected Windows analysis device from a shallow checkout of this exact branch; it exited 0. The new GitHub workflow is included for repeatability but has not yet been dispatched because GitHub requires a workflow_dispatch file to exist on the default branch.

## 660653AB

Three direct relative CALL sites were found:
- `66048E08`
- `6604A0D6`
- `6605A047`

The target begins at `660653AB` with `dec dword ptr [ecx+8]`. Its bounded CFG includes `mov eax, [ecx+30h]` at `660653C7` and a conditional call to `66059C7D` at `660653D3`.

The R98 owner proof was independently re-run from the same DLL bytes. In owner `66059C7D`, ESI is loaded from `[ESP+10h]` at `66059C80`; the path to `6605A047` reaches `mov ecx, esi` at `6605A045`, then calls `660653AB`. No intervening ESI definition exists on that path.

The other two direct call windows show candidate ECX adjustments from stack-derived pointers (`-11Ch` at `66048E08` and `-E4h` at `6604A0D6`). Their instruction boundaries and owning CFGs are not established by this readback.

## 66068595

The function entry has a conventional frame and copies ECX into EDI:
- `66068595 push ebp`
- `66068596 mov ebp, esp`
- `6606859D mov edi, ecx`
- `660685C5 mov eax, [edi+30h]`

Four direct relative CALL sites were found:
- `6606865B`
- `66068746`
- `6606877A`
- `660687B0`

Two caller paths now have bounded CFG confirmation:
- Call `6606865B`, owner entry `66068653`: `EDI=[ESP+0Ch]`, then `ECX=[EDI]`.
- Call `660687B0`, owner entry `660687A4`: `EAX=[EBP+8]`, `ESI=EAX-14h`, then `ECX=ESI`.

The caller entries for `66068746` and `6606877A` remain unresolved. Their linear windows suggest `ECX=[ESP+4]-14h`, but the audit deliberately does not promote that candidate to proven dataflow.

## 660687A4 pointer-table context

`660687A4` is not a data dispatch cell: its first three bytes are `55 8B EC` (`push ebp; mov ebp,esp`), and a bounded CFG confirms it owns the call at `660687B0`.

There are 33 exact DWORD references to this entry across PE sections. Every reference occupies the fifth DWORD of a repeated nine-DWORD sequence; the surrounding slots at relative positions -8, -4 and +16 contain `6606873C`, `66068770` and `66068854`. This is evidence of repeated function-pointer-table structure, but the audit does not assign a COM vtable/class identity to those tables.

No exact DWORD pointer references to `660653AB` or `66068595` were found in PE sections; both still have direct E8 callsites.

## Conclusion

The shared `+30h` field access is confirmed, but it does not establish object identity. The `660653AB` path receives the owner-proven ESI value as ECX. The `66068595` callers use at least two different receiver derivations, and two of its four callsites still lack owner CFGs. The same-instance question therefore remains **unresolved**, not disproven.

## Next steps

1. Recover the owner CFGs and reaching definitions for calls at `66068746` and `6606877A`.
2. Trace the argument passed to `660687A4` from its callers and classify the repeated nine-DWORD tables.
3. Compare those object bases with the `66059C7D` ESI source using path-sensitive dataflow, including any subobject adjustments.
4. Preserve the conclusion as partial until an exact pointer-provenance chain proves identity or disjointness.
