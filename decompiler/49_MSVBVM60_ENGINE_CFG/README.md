# MSVBVM60 ProcCallEngine / MethCallEngine static recovery

Date: 2026-12-23
Branch: `work/msvbvm60-engine-cfg-20261223`
Audit script: `engine_cfg_audit.py`
Dispatch map: `opcode-dispatch.csv`

## Source identity and method

The audit reads the repository's original `decompiler/sorteio_original/MSVBVM60.DLL` bytes as a PE image and uses Capstone 5.0.9. It never executes the DLL, invokes COM, reads process memory, or creates a dump.

- Size: 1,386,496 bytes.
- SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.
- Git blob SHA-1: `794c35890febf980e4d86402a72bb58d83139110`.
- Image base: `66000000`.
- `ENGINE` section: base `660FD000`; all 252 dispatch targets lie inside it.
- Local static run: exit code 0; `PASS_STATIC_ENGINE_ENTRY_AND_DISPATCH_RECOVERY`.
- The repeatable workflow is included but cannot be dispatched until the workflow file exists on the repository's default branch. The local run is not represented as GitHub Actions CI.

## ProcCallEngine

Entry label from the prior recovery inventory: `660FD05D`. The byte-locked window is 551 bytes.

Initial instructions:
- `660FD05D mov eax, [edx]`
- `660FD05F pop ecx`
- `660FD060 mov eax, [eax+18h]`
- `660FD063 push [eax+10h]`
- `660FD066 push ecx`
- `660FD067 mov ecx, 66101DEBh`

The bounded direct-control-flow walk reaches 78 instructions before its first indirect dispatch. Linear decoding of the 551-byte window yields 172 instructions; these are different measures because the indirect jump-table edges are not followed by the bounded walk.

The dispatch loop reads an opcode from `[ESI]`, increments ESI, and jumps through `[EAX*4+660FD530]` at `660FD156`. Other paths read an opcode from `[ESI+2]`, advance by three bytes, and use the same table.

## MethCallEngine and shared body

Entry label from the prior recovery inventory: `66103C99`. Its exact 14 bytes decode to three instructions:

- `66103C99 sub dword ptr [esp+4], eax`
- `66103C9D mov ecx, 66101E20h`
- `66103CA2 jmp 660FD06Ch`

The jump target `660FD06C` is exactly `ProcCallEngine + 0Fh), the shared-body entry immediately after the ProcCallEngine-specific setup. Thus MethCallEngine is a short adapter entry: it adjusts the stack argument, supplies a different ECX context (`66101E20` rather than `66101DEB`), then tail-jumps into the common engine body.

The only direct relative branch reference found to the shared entry is the E9 at `66103CA2`. No direct E8/E9 reference to either named entry itself was found inside this DLL. This does not exclude indirect entry from external callers or runtime-populated pointers.

## Opcode dispatch table

The table at `660FD530` contains 256 DWORD entries (1,024 bytes):
- 256 opcode slots.
- 252 unique handler targets.
- All targets are inside the executable `ENGINE` section.
- Four pairs of opcodes share a target:

| Target | Opcodes |
|---|---|
| `660FEBA7` | `00`, `02` |
| `6610393B` | `01`, `03` |
| `660FD38F` | `0B`, `5E` |
| `6610005E` | `3E`, `51` |

The complete 256-row mapping is preserved in [`opcode-dispatch.csv`](opcode-dispatch.csv). The audit artifact also includes the first handler instructions for all 252 unique targets; the workflow will upload that JSON when it can be run from the default branch.

## Global dispatch graph recovered

The follow-on static CFG expanded each indirect opcode jump through all 256 table entries and followed direct intra-`ENGINE` branches without executing the DLL.

- 2,647 unique instruction addresses decoded.
- 56,081 graph edges.
- 209 indirect dispatch sites.
- 53,504 opcode-dispatch edges (209 × 256).
- All 252 unique handler entry addresses decoded; zero undecoded handler entries.
- 140 direct calls recorded but not followed interprocedurally.
- 8 other indirect exits recorded.
- No reachable `RET` instruction was encountered in this bounded interpreter graph.
- Instruction budget was not exhausted.

The complete graph is generated as `engine-dispatch-cfg.json` (about 7.2 MB) by the audit script and included in the workflow artifact. It is not checked into Git to avoid adding a large generated graph; the compact opcode map remains versioned as CSV. The 53,504 dispatch edges are a syntactic overapproximation: each of the 209 dispatch sites is expanded to all 256 table entries, without proving that every opcode is valid at every interpreter state.

## Result and limitations

This is a fresh, byte-locked static recovery of the two entry paths and the opcode dispatch address map. It is not the missing historical Ghidra checkpoint and does not claim full decompilation of the entire ENGINE section. Opcode semantics have not yet been assigned; handler previews are address-level evidence only.

Next steps:
1. Recover bounded CFGs for the 252 handlers, following the indirect table edges without executing them.
2. Identify the semantic meaning of opcode groups and their operand widths.
3. Trace external or indirect callers of the ProcCallEngine and MethCallEngine entries.
4. Compare this fresh static readback with the historical Ghidra inventory without inventing missing artifacts.

## Handler structural fingerprints (follow-on audit)

A byte-independent follow-on audit now records a conservative per-entry structural fingerprint for all 252 unique handler targets. The report traverses only the direct intra-`ENGINE` CFG edges already present in `engine-dispatch-cfg.json`; it deliberately excludes all 53,504 `opcode_dispatch` edges and does not follow direct calls. This avoids treating the dispatch overapproximation as evidence that every handler is reachable from every state.

- 252 rows for 252 unique handler targets.
- Traversal stops at a different handler entry and reports that boundary separately; it does not silently attribute the peer handler's body to the current entry.
- 3,787 per-entry reachable instruction visits (shared non-entry tails may be counted in multiple rows).
- 221 direct call-site visits across those per-entry traversals (not unique interprocedural call targets).
- 10 boundaries at another handler entry are explicitly reported and excluded from the current handler traversal.
- No opcode semantics or operand contracts are assigned.
- `handler-fingerprints.py` regenerates `handler-fingerprints.csv` and `handler-fingerprints-summary.json` from the existing graph and handler preview JSON.

The mnemonic and memory-operation counts are structural descriptors only. They are not names for opcodes, and shared tails or the absence of a direct successor must not be interpreted as a complete handler boundary. Calls remain un-followed; indirect exits remain unresolved.

## Direct/indirect call target inventory

A byte-locked static pass over the engine graph records 140 call instructions: 115 direct calls to 49 unique destinations and 25 indirect calls. The direct destinations split into 18 inside the `ENGINE` address interval and 31 outside it. Six of the outside targets begin with an absolute indirect-jump thunk pattern; the other outside targets are executable code in the same PE image. This is a structural classification only, not an import-name resolution or function-boundary claim.

The 25 indirect calls comprise 10 register-indirect `call eax` sites and 15 memory-indirect sites (`[eax]`, `[eax+4]`, `[eax+8]`). Their targets remain unresolved. The eight indirect exits comprise five indexed jump-table forms, one absolute-memory jump, and two register jumps (`jmp ecx`, `jmp edi`).

`engine_call_target_audit.py` validates the exact original DLL size, SHA-256 and Git blob ID, consumes the generated CFG, and emits three inventories: `direct-call-targets.csv`, `indirect-call-sites.csv`, and `indirect-exit-sites.csv`. It linearly disassembles destination bytes for triage but does not infer function boundaries, COM interfaces, import names, or opcode semantics. The pass was repeated with byte-identical summary and direct-target CSV outputs.

### Import/export resolution for direct targets

PE import/export tables resolved all six absolute indirect-jump thunk candidates to named imported APIs: `GetLastError` from `KERNEL32.dll`, `SysFreeString`, `SysAllocStringByteLen`, `SysAllocStringLen`, `SafeArrayLock`, and `SafeArrayUnlock` from `OLEAUT32.dll`. Sixteen direct destinations match named DLL exports; thirteen of those are outside the engine interval and three (`__vbaCastObj`, `__vbaVarMove`, `__vbaVarDup`) are inside it. The remaining twelve outside-engine executable destinations are unexported same-image helper candidates. Names are PE metadata, not inferred behavioral semantics.

The resolved exports include VB runtime conversion/array/string helpers such as `__vbaStrToAnsi`, `__vbaRecUniToAnsi`, `__vbaRecAnsiToUni`, `__vbaErase`, `__vbaLbound`, `__vbaI4Str`, `__vbaI2Var`, `__vbaR8Var`, `__vbaStrCat`, `__vbaLenBstr`, `__vbaLsetFixstr`, `__vbaMidStmtBstr`, and `__vbaCyMulI2`. This gives exact symbol provenance for the call targets without asserting their caller-specific contracts.


## All six indexed dispatch tables ? bounded inventory

A separate byte-locked pass now inventories every indexed `jmp dword ptr [eax*4+imm32]` table referenced by the engine's recovered dispatch sites. The pass verifies the exact instruction bytes, the immediately preceding index setup, the table extent, and that every destination maps into an executable PE section. It does not execute the DLL.

| Table VA | Dispatch site | Entries | Unique targets | Duplicate entries |
|---|---:|---:|---:|---:|
| `660FD530` | `660FD472` | 256 | 252 | 4 |
| `660FD930` | `660FD4E0` | 256 | 165 | 91 |
| `660FDD30` | `660FD4EC` | 256 | 188 | 68 |
| `660FE130` | `660FD4F8` | 256 | 204 | 52 |
| `660FE530` | `660FD504` | 256 | 168 | 88 |
| `660FE930` | `6610394C` | 71 | 55 | 16 |

The first five indices are byte values loaded into AL after clearing EAX, so their domain is 0?255. The final table is different: the caller loads a byte into AL, executes `cmp eax, 46h` and branches to the default path on `ja`; therefore only indices 0?70 are valid. Its bounded extent is 284 bytes, not 1,024 bytes. The 71 entries all resolve to executable targets.

The local exploratory table summary initially read 256 entries from `660FE930`, thereby interpreting 185 bytes beyond the table as data. That over-read is discarded and must not be used as evidence. The corrected audit is `dispatch_table_audit.py`; it emits `dispatch-table-audit.json` and a 1,351-row `dispatch-table-entries.csv`. CI uploads both as `sorteio-msvbvm60-dispatch-tables`.

These six tables are address-level dispatch evidence only. The entries are not assigned opcode semantics, operand widths, or state reachability.


### Regeneration consistency correction (2026-12-23)

The versioned fingerprint CSV and summary were regenerated from the current handler_fingerprints.py implementation and the existing byte-locked graph/handler inputs. The previous checked-in summary (3,913 instruction visits / 231 call-site visits) did not match the current script's explicit stop-at-peer-handler boundary rule. The regenerated result is 3,787 visits / 221 call-site visits, with 10 peer-handler boundary encounters. Two independent runs produced byte-identical CSV and summary SHA-256 outputs. This corrects the generated structural inventory only; it does not add opcode semantics or function-boundary claims.

## Selected address windows (2026-12-23)

	arget_window_audit.py decodes fixed 48-byte windows for the seven preserved target addresses, verifies 11 direct CALL references by exact instruction decode, and keeps 33 raw DWORD occurrences at 660687A4 explicitly unclassified. See TARGET_WINDOW_AUDIT_20261223.md and the generated JSON/CSV. This is address-level evidence only; no function extents or semantics are inferred.

## Raw DWORD context extraction (2026-12-23)

`raw_dword_context_audit.py` now extracts bounded byte windows around all 33 raw four-byte matches of `660687A4` from the exact hash-locked DLL. For executable-section occurrences it probes possible instruction starts up to 15 bytes before each match and records only candidate Capstone decodes whose immediate or memory displacement equals the target. Candidate starts are explicitly marked as not alignment-proven; the audit does not classify these as pointers, references, code, or data. CI uploads `raw-dword-context-audit.json` as `sorteio-msvbvm60-raw-dword-context`. This provides the byte evidence needed for manual boundary validation without claiming semantics.

See also [RAW_DWORD_CONTEXT_FINDINGS_20261223.md](RAW_DWORD_CONTEXT_FINDINGS_20261223.md): the 33 occurrences collapse into four repeated 52-byte context templates (28/2/2/1); zero candidate operand decodes were found by the conservative probe. The report keeps these as untyped raw DWORD matches pending structure-base xrefs and field-use evidence.

The follow-on local bounded pass is documented in [RAW_DWORD_EXECUTABLE_ADDRESS_CANDIDATES_20261223.md](RAW_DWORD_EXECUTABLE_ADDRESS_CANDIDATES_20261223.md): 12 neighboring DWORD slots per occurrence: 363 nonzero relocation-backed fields mapped into raw-backed executable sections, plus one zero/unrelocated slot per context; the nonzero fields collapse to 30 distinct address-shaped values. First-instruction decodes are recorded only as candidate evidence; none is promoted to a pointer, function entry, or table field without proven instruction boundaries and structure-base references.\n\nThe historical Ghidra project search is documented in [GHIDRA_PROJECT_RECOVERY_STATUS_20261223.md](GHIDRA_PROJECT_RECOVERY_STATUS_20261223.md): the two MSVBVM60-specific project containers are metadata-only; the larger existing projects are for Sorteio.exe and do not contain the DLL analysis. The PE base-relocation cross-check is documented in [RAW_DWORD_RELOCATION_EVIDENCE_20261223.md](RAW_DWORD_RELOCATION_EVIDENCE_20261223.md). The four exact 13-DWORD templates, shared slots, variable slots, and bounded reference scan are recorded in [RAW_DWORD_CODE_ADDRESS_TEMPLATES_20261223.md](RAW_DWORD_CODE_ADDRESS_TEMPLATES_20261223.md). The 99 verified MOV initializers that store the three subtable-start pointers into ESI-based structure fields are recorded in [RAW_DWORD_SUBTABLE_POINTER_INITIALIZERS_20261223.md](RAW_DWORD_SUBTABLE_POINTER_INITIALIZERS_20261223.md). The 33 bounded constructor-shaped routine candidates, shared prologue/epilogue, and internal initializer-call hierarchy are recorded in [RAW_DWORD_INITIALIZER_ROUTINE_CANDIDATES_20261223.md](RAW_DWORD_INITIALIZER_ROUTINE_CANDIDATES_20261223.md). The 31 external caller CFGs, branch closure, and ret 0Ch terminals are recorded in [RAW_DWORD_EXTERNAL_CALLER_CFG_20261223.md](RAW_DWORD_EXTERNAL_CALLER_CFG_20261223.md). All 33 matched fields and 363 of 396 neighboring DWORD slots have IMAGE_REL_BASED_HIGHLOW relocations; the remaining 33 slots are zero/unrelocated. All 363 nonzero neighboring values resolve into executable raw-backed sections. This proves absolute relocatable VA fields, not function entries or structure ownership. The CI validator is raw_dword_relocation_audit.py.
