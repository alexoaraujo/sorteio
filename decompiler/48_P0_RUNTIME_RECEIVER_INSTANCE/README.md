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

Four direct relative CALL sites were found, and all four now have bounded caller-CFG confirmation:
- Call `6606865B`, owner entry `66068653`: `EDI=[ESP+0Ch]`, then `ECX=[EDI]`.
- Call `66068746`, owner entry `6606873C`: `EAX=[ESP+4]`, `ESI=EAX-14h`, then `ECX=ESI`.
- Call `6606877A`, owner entry `66068770`: the same `[ESP+4]-14h` receiver derivation.
- Call `660687B0`, owner entry `660687A4`: `EAX=[EBP+8]`, `ESI=EAX-14h`, then `ECX=ESI`.

The owner entries `6606873C`, `66068770`, and `660687A4` appear together in the repeated nine-DWORD pointer-table sequences described below. This establishes their structural grouping, but does not prove that any particular invocation receives the same object instance as the `660653AB` path.

## 660687A4 pointer-table context

`660687A4` is not a data dispatch cell: its first three bytes are `55 8B EC` (`push ebp; mov ebp,esp`), and a bounded CFG confirms it owns the call at `660687B0`.

There are 33 exact DWORD references to this entry across PE sections. Every reference occupies the fifth DWORD of a repeated nine-DWORD sequence; the surrounding slots at relative positions -8, -4 and +16 contain `6606873C`, `66068770` and `66068854`. This is evidence of repeated function-pointer-table structure, but the audit does not assign a COM vtable/class identity to those tables.

No exact DWORD pointer references to `660653AB` or `66068595` were found in PE sections; both still have direct E8 callsites.

## Conclusion

The shared `+30h` field access is confirmed, but it does not establish object identity. The `660653AB` path receives the owner-proven ESI value as ECX. All four `66068595` caller expressions are now CFG-confirmed, but their incoming argument values have not been linked to that ESI source. The same-instance question therefore remains **unresolved**, not disproven.

## Next steps

1. Trace the four proven caller arguments back to their callsites and compare them with the `66059C7D` ESI source.
2. Classify the repeated nine-DWORD pointer tables and their owning interface/class.
3. Compare the candidate object bases using path-sensitive dataflow, including subobject adjustments.
4. Preserve the conclusion as partial until an exact pointer-provenance chain proves identity or disjointness.

## Repeated receiver pointer-record grouping

A second byte-locked pass examined the 33 exact DWORD references to `660687A4` across the DLL's PE sections. Each reference is the fifth word in a repeated nine-DWORD executable-pointer record. The 33 records reduce to four exact sequences, with multiplicities 28, 2, 2 and 1. Every sequence shares the same three consecutive entries in slots 2–4: `6606873C`, `66068770`, and `660687A4`; the other six entries vary by group.

The audit also found zero exact absolute references to the nine-DWORD record bases and zero raw relative `E8` callsite matches to the four owner entries (`66068653`, `6606873C`, `66068770`, `660687A4`). These absences are bounded byte-scan results, not proof that the records are unused: indirect dispatch, object-relative lookup, or other access patterns remain possible.

`receiver_pointer_table_audit.py` reproduces the 33-record / four-sequence grouping, validates that all nine entries in each record point into executable sections, and emits `receiver-pointer-records.csv` plus `pointer-table-summary.json`. No COM vtable, class identity, interface identity, or receiver-instance equivalence is asserted. The same-instance question remains **unresolved**.

Scope correction: the exact absolute-reference scan for the 33 nine-DWORD record bases now covers every PE section's raw bytes, not only executable sections. It found zero absolute references to all 33 record bases. The direct relative `E8` callsite scan remains limited to executable sections. This does not exclude address derivation, relocation-based access, or indirect dispatch; the record ownership/access path remains unresolved.

### PE relocation corroboration

The pointer-record audit now parses the PE base-relocation directory and requires every one of the nine DWORD slots in every record to carry an `IMAGE_REL_BASED_HIGHLOW` relocation. All 33 records pass: 297/297 pointer slots are relocated. This independently corroborates that the records contain absolute code pointers rather than coincidental integer patterns. The result still does not prove that any record is a COM vtable or identify how a runtime object selects it.

## Cross-module reference check in the exact original Sorteio.exe

The original executable was extracted from the preserved `Sorteio.CAB` solely for static identification. Its size (909,312 bytes), SHA-256 (`73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`), and Git blob (`5019e05de395fb5f3878bb2cc6ec959b7fc03f49`) match the repository's versioned `decompiler/sorteio_original/Sorteio.exe`.

A separate all-PE-section raw-DWORD scan of this exact EXE searched 54 unique DLL addresses: 33 record bases, 20 unique record function-pointer values, and four receiver owner entries. It found zero matches. This is bounded negative evidence: it does not exclude runtime-generated pointers, computed addresses, or references from other modules. It does mean the static executable does not directly embed any of these exact absolute DWORD values, so the table-selection path remains unresolved.

Reproducer: `receiver_cross_module_reference_audit.py`; outputs: `cross-module-summary.json` and `sorteio-exe-cross-module-xrefs.csv`.


## Stack-argument provenance at 6605B680

A byte-locked follow-on audit resolves the apparent entry/argument ambiguity. `6605B680` is not the function entry: it is the first argument-load instruction inside the internal routine beginning at `6605B67C`. The entry starts with four 32-bit register saves (`push ebx; push ebp; push esi; push edi`). Consequently, at `6605B680`, `[ESP+14h]` maps back to `[entry ESP+4]`: **argument 1**, not argument 5. The instruction copies that argument into EDI.

The sole direct relative CALL to `6605B67C` is at `66059D10`. Its caller is `66059C7D`: after saving EBX, EBP and ESI, it loads `ESI=[ESP+10h]` at `66059C80`, which is the caller's own first stack argument. It then pushes ESI at `66059D0F` and calls `6605B67C` at `66059D10`. Thus the argument read at `6605B680` is exactly the first argument received by `66059C7D`.

Three direct callsites supply that first argument to `66059C7D`:

| Callsite | Owner entry | Argument 1 supplied to `66059C7D` |
|---|---|---|
| `66034B6A` | `66034B3A` | `[EBP+8]`, loaded into EAX at `66034B3D`, then pushed at `66034B69` |
| `6605B4CC` | `6605B37D` | `[EBP+8]`, loaded into ESI at `6605B384`, then pushed at `6605B4CB` |
| `660653D3` | `660653AB` | ECX receiver value, pushed at `660653D2` |

The byte-locked audit verifies all four call instructions, their stack setup, the relevant function-entry signatures, and the raw direct-call xref sets. The script is `receiver_stack_argument_audit.py`; local result: `PASS_STATIC_6605B680_STACK_ARGUMENT_PROVENANCE`. CI uploads `stack-argument-provenance.json` as `sorteio-runtime-receiver-stack-argument`.

This resolves the stack slot and immediate provenance. It does not assign a symbolic name to the internal helper, identify a COM class/vtable, or fully trace the ECX input of the `660653AB` caller to every external root.


## 2026-12-23 — all-module scan and callback-registry follow-up

See [ALL_MODULE_AND_REGISTRY_AUDIT_2026-12-23.md](ALL_MODULE_AND_REGISTRY_AUDIT_2026-12-23.md) for the full evidence and SHA-256 manifest.

The cross-module scan now covers all 35 archived PE-formatted files in `sorteio_original`: 299 exact absolute-DWORD references and 7 validated rel32 calls/jumps were found, all inside `MSVBVM60.DLL`; the other 34 modules have zero exact matches. All 33 pointer-record bases also have zero exact references in the scanned modules. The scan does not resolve computed addresses or indirect dispatch.

A byte-locked follow-up found a registration-like tuple sequence at `660049AD–660049D8`: the helper `66004AC5` stores/searches three-DWORD keys in the hash table at `6610EC40`, including function pointers `66068653` and `66068685`. The first wrapper loads its receiver from `[EDI]` and calls `66068595`. The tuple-field meanings, containing function owner, later callback consumer, and callback invocation remain unresolved.

New reproducible auditors:
- `receiver_all_module_xref_audit.py`
- `receiver_callback_registry_audit.py`

Validation: `py -3.14 -m unittest discover -v -p 'test_*.py'` — **8 tests passed**. The complete six-auditor workflow replay also exited 0 on the Windows analysis device.

The workflow `.github/workflows/88-sorteio-runtime-receiver-instance.yml` now runs both auditors and uploads their JSON/CSV evidence. Same-instance identity remains **UNRESOLVED**; no original binary was executed or modified.

**Next:** trace the lookup/dispatch consumer of `6610EC40`, anchor the registration sequence's containing function, and prove the origin of the receiver passed to `66068653`. Do not infer COM identity or same-instance equivalence from the shared `+0x30` field alone.


## 2026-12-23 — hash-table owner and per-index array provenance

See [RUNTIME_HASH_TABLE_OWNER_AND_ARRAYS_2026-12-23.md](RUNTIME_HASH_TABLE_OWNER_AND_ARRAYS_2026-12-23.md). This follow-up supersedes the earlier statement that the registration owner was unanchored: the primary initializer is `66004933`, called at `66003D53`; the secondary initializer is `66009AF7`, called at `66009A1D`.

The generic hash descriptor at `6610EC40` encodes three key offsets `0x21/0x0E/0x01`, each four bytes. The primary initializer creates parallel per-index arrays: `6610EC50` for returned entries containing `66068653`, `6610EC58` for `66068685`, and `6610EC54` for the count. The secondary initializer also uses the same generic hash helper for `66067109` and a separate descriptor table at `6610F160`.

GitHub Actions run [51469404943](https://github.com/alexoaraujo/sorteio/actions/runs/51469404943) passed. The artifact `sorteio-runtime-receiver-hash-table-owner` contains the machine-readable CFG, xrefs, descriptor and member-offset scan.

The final indirect invocation consumer remains unidentified. Callback invocation, COM identity and same-instance identity remain **UNPROVEN**. Original PE/COM modules were not executed.


## 2026-12-23 — targeted Ghidra 12.2 corroboration

See [GHIDRA_TARGETED_DECOMPILATION_2026-12-23.md](GHIDRA_TARGETED_DECOMPILATION_2026-12-23.md) for the successful run, artifact identity, 21 decompilations, exported xrefs, and pseudocode corroboration. GitHub Actions run [51474482105](https://github.com/alexoaraujo/sorteio/actions/runs/51474482105) passed on `1a3a9da096404c825cc1fdf8a737dc2f6318edfe`. The results corroborate the primary/secondary initializers, three-DWORD hash helper, per-index arrays, cleanup, and receiver wrapper paths. Callback invocation, COM class/vtable identity, and same-instance identity remain **UNRESOLVED**.


## 2026-12-24 — shared receiver-vector replacement path

See [SHARED_RECEIVER_VECTOR_REPLACEMENT_2026-12-24.md](SHARED_RECEIVER_VECTOR_REPLACEMENT_2026-12-24.md). The Ghidra export from run [51475594089](https://github.com/alexoaraujo/sorteio/actions/runs/51475594089) shows `66059C7D` conditionally calling `66009BD3(param_1, 6610EC50, 0x10)`. The helper copies 16 DWORDs from the pointer in the receiver's first DWORD into the shared buffer, then replaces that first DWORD with the buffer pointer. This establishes a conditional 16-DWORD receiver-vector copy/replacement path at the decompiler level; it does not establish a COM vtable or object identity. Raw-byte CFG and complete use-def provenance are the next validation tasks.
