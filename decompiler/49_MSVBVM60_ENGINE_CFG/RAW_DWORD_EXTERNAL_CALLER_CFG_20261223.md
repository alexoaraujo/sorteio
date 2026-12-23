# Bounded caller CFGs for the 660687A4 initializer family

Date: 2026-12-23
Source DLL: MSVBVM60.DLL, size 1,386,496 bytes, SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e.
Validator: raw_dword_external_caller_cfg_audit.py

## Result

- The 31 external E8 references to the 33 constructor-shaped routine candidates were resolved into 31 distinct caller CFG candidates.
- Each caller starts immediately after one uniquely identified preceding RET boundary.
- The bounded CFG from each start reaches the expected CALL instruction and follows every direct conditional/unconditional branch edge.
- All branch targets resolve inside the bounded .text extent; no indirect branch or decode failure remains.
- Each CFG has exactly one terminal return, ret 0Ch.
- The 31 caller ranges are mutually non-overlapping and disjoint from all 33 constructor-shaped routine candidates.

The caller routines have a different cleanup shape from the inner initializer routines: the 33 inner routines end in ret 8, while these 31 caller candidates end in ret 0Ch.

## Caller CFG inventory

| Caller start | CALL site | Constructor target | End exclusive | Instructions | Branch edges |
|---:|---:|---:|---:|---:|---:|
| 660444E9 | 66044515 | 66044389 | 66044535 | 27 | 5 |
| 6604A2DC | 6604A313 | 6604A263 | 6604A334 | 34 | 6 |
| 6607E60F | 6607E63B | 6607E5AA | 6607E65B | 27 | 5 |
| 6607F2BB | 6607F2E7 | 6607F256 | 6607F307 | 27 | 5 |
| 6608143F | 6608146B | 660813DA | 6608148B | 27 | 5 |
| 66081B5B | 66081B87 | 66081AEB | 66081BA7 | 27 | 5 |
| 66085131 | 6608515D | 660850C6 | 6608517D | 27 | 5 |
| 66086158 | 66086184 | 660860F3 | 660861A4 | 27 | 5 |
| 6608660E | 6608663A | 6608659E | 6608665A | 27 | 5 |
| 660874DA | 66087509 | 66087475 | 66087583 | 62 | 12 |
| 660881A2 | 660881CE | 6608813D | 660881EE | 27 | 5 |
| 660A5FEA | 660A6016 | 660A5F85 | 660A6036 | 27 | 5 |
| 660A68E8 | 660A6914 | 660A6883 | 660A6934 | 27 | 5 |
| 660A6E76 | 660A6EA2 | 660A6E11 | 660A6EC2 | 27 | 5 |
| 660A98A8 | 660A98D4 | 660A9843 | 660A98F4 | 27 | 5 |
| 660AAB71 | 660AAB9D | 660AAB0C | 660AABBD | 27 | 5 |
| 660ABB22 | 660ABB4E | 660ABABD | 660ABB6E | 27 | 5 |
| 660AD159 | 660AD185 | 660AD0F4 | 660AD1A5 | 27 | 5 |
| 660AE62E | 660AE65A | 660AE5C9 | 660AE67A | 27 | 5 |
| 660AE9B4 | 660AE9E0 | 660AE94F | 660AEA00 | 27 | 5 |
| 660AF6DE | 660AF70A | 660AF679 | 660AF72A | 27 | 5 |
| 660AFCE4 | 660AFD10 | 660AFC7F | 660AFD30 | 27 | 5 |
| 660B1AF6 | 660B1B22 | 660B1A91 | 660B1B42 | 27 | 5 |
| 660B2038 | 660B2064 | 660B1FD3 | 660B2084 | 27 | 5 |
| 660B2E1E | 660B2E4A | 660B2DB9 | 660B2E6A | 27 | 5 |
| 660B36DE | 660B370A | 660B366E | 660B372A | 27 | 5 |
| 660B45FE | 660B462A | 660B4599 | 660B464A | 27 | 5 |
| 660B6124 | 660B6150 | 660B60AD | 660B6174 | 28 | 5 |
| 660BABEF | 660BAC1B | 660BAB8A | 660BAC3B | 27 | 5 |
| 660BB5FD | 660BB629 | 660BB598 | 660BB649 | 27 | 5 |
| 660BBC62 | 660BBC8E | 660BBBFD | 660BBCAE | 27 | 5 |

## Shape distributions

Instruction counts:

| Instructions | Callers |
|---:|---:|
| 27 | 28 |
| 28 | 1 |
| 34 | 1 |
| 62 | 1 |

Branch-edge counts:

| Branch edges | Callers |
|---:|---:|
| 5 | 29 |
| 6 | 1 |
| 12 | 1 |

## Factory target coverage by descriptor template

The 31 allocation wrappers target 31 distinct constructor entries. The two remaining constructor entries are shared internal initializer targets and are not directly targeted by a HeapAlloc wrapper.

| Template | Allocation wrappers | Base-only constructor entry |
|---|---:|---:|
| T1 | 27 | 66033014 |
| T2 | 2 | - |
| T3 | 1 | 660693AC |
| T4 | 1 | - |

The base-only entries are reached through the direct-call hierarchy recorded in RAW_DWORD_INITIALIZER_ROUTINE_CANDIDATES_20261223.md. This suggests initializer chaining; it does not prove class inheritance.

## Heap allocation and constructor handoff

- All 31 caller CFGs invoke KERNEL32!HeapAlloc exactly once.
- All pass flags 8 (HEAP_ZERO_MEMORY) and the same heap-handle global 6610E6C8 through ESI.
- All store ESI at allocation offset 0, add 4 to the returned pointer, move the adjusted pointer into ECX, and call the corresponding constructor candidate.
- The allocated block therefore has a four-byte prefix containing the heap handle; the constructor receives the body pointer at allocation_base + 4.
- Allocation sizes range from 0xD4 to 0x1C0 bytes. The body-size column subtracts the verified four-byte prefix.

~~~asm
push allocation_size
push 8
push esi
call dword ptr [HeapAlloc_IAT]
mov dword ptr [eax], esi
add eax, 4
mov ecx, eax
call constructor_candidate
~~~

### Allocation-size distribution

| Allocated bytes | Body bytes after prefix | Callers |
|---:|---:|---:|
| 000000D4 | 000000D0 | 1 |
| 000000D8 | 000000D4 | 2 |
| 000000DC | 000000D8 | 6 |
| 000000E0 | 000000DC | 1 |
| 000000E4 | 000000E0 | 2 |
| 000000E8 | 000000E4 | 2 |
| 000000EC | 000000E8 | 1 |
| 000000F0 | 000000EC | 2 |
| 000000F4 | 000000F0 | 1 |
| 000000F8 | 000000F4 | 1 |
| 000000FC | 000000F8 | 1 |
| 0000010C | 00000108 | 1 |
| 00000128 | 00000124 | 1 |
| 00000140 | 0000013C | 1 |
| 00000144 | 00000140 | 1 |
| 00000170 | 0000016C | 1 |
| 00000198 | 00000194 | 1 |
| 0000019C | 00000198 | 1 |
| 000001A0 | 0000019C | 1 |
| 000001A8 | 000001A4 | 1 |
| 000001AC | 000001A8 | 1 |
| 000001C0 | 000001BC | 1 |

### Allocation sizes by descriptor template

| Template | Allocation sizes (bytes, hex) |
|---|---|
| T1 | 000000D4 x1, 000000D8 x2, 000000DC x6, 000000E0 x1, 000000E4 x2, 000000E8 x2, 000000EC x1, 000000F0 x2, 000000F4 x1, 000000FC x1, 0000010C x1, 00000140 x1, 00000144 x1, 00000198 x1, 0000019C x1, 000001A8 x1, 000001AC x1, 000001C0 x1 |
| T2 | 00000170 x1, 000001A0 x1 |
| T3 | 000000F8 x1 |
| T4 | 00000128 x1 |
### Per-caller allocation records

| Caller start | Template | Descriptor slot-6 field | HeapAlloc site | Allocated bytes | Body bytes | Constructor target |
|---:|---|---:|---:|---:|---:|---:|
| 660444E9 | T2 | 660282F4 | 660444F8 | 00000170 | 0000016C | 66044389 |
| 6604A2DC | T2 | 6602886C | 6604A2F9 | 000001A0 | 0000019C | 6604A263 |
| 6607E60F | T1 | 6602AB34 | 6607E61E | 000000FC | 000000F8 | 6607E5AA |
| 6607F2BB | T1 | 6602ABF4 | 6607F2CA | 000000EC | 000000E8 | 6607F256 |
| 6608143F | T1 | 6602ACB4 | 6608144E | 000001C0 | 000001BC | 660813DA |
| 66081B5B | T1 | 6602AD84 | 66081B6A | 00000198 | 00000194 | 66081AEB |
| 66085131 | T3 | 6602AE54 | 66085140 | 000000F8 | 000000F4 | 660850C6 |
| 66086158 | T1 | 6602AF14 | 66086167 | 0000019C | 00000198 | 660860F3 |
| 6608660E | T1 | 6602B0DC | 6608661D | 00000140 | 0000013C | 6608659E |
| 660874DA | T1 | 6602B214 | 660874EB | 000001AC | 000001A8 | 66087475 |
| 660881A2 | T1 | 6602B2D4 | 660881B1 | 000000D8 | 000000D4 | 6608813D |
| 660A5FEA | T1 | 6602D474 | 660A5FF9 | 000000DC | 000000D8 | 660A5F85 |
| 660A68E8 | T1 | 6602D534 | 660A68F7 | 000000D4 | 000000D0 | 660A6883 |
| 660A6E76 | T1 | 6602D5F4 | 660A6E85 | 0000010C | 00000108 | 660A6E11 |
| 660A98A8 | T1 | 6602D6B4 | 660A98B7 | 000000E0 | 000000DC | 660A9843 |
| 660AAB71 | T1 | 6602D77C | 660AAB80 | 000000E8 | 000000E4 | 660AAB0C |
| 660ABB22 | T1 | 6602D854 | 660ABB31 | 000000F4 | 000000F0 | 660ABABD |
| 660AD159 | T1 | 6602D914 | 660AD168 | 000000E4 | 000000E0 | 660AD0F4 |
| 660AE62E | T1 | 6602D9E4 | 660AE63D | 000000D8 | 000000D4 | 660AE5C9 |
| 660AE9B4 | T1 | 6602DAA4 | 660AE9C3 | 000000DC | 000000D8 | 660AE94F |
| 660AF6DE | T1 | 6602DB64 | 660AF6ED | 000000DC | 000000D8 | 660AF679 |
| 660AFCE4 | T1 | 6602DC24 | 660AFCF3 | 000000F0 | 000000EC | 660AFC7F |
| 660B1AF6 | T1 | 6602DCE4 | 660B1B05 | 000000F0 | 000000EC | 660B1A91 |
| 660B2038 | T1 | 6602DDA4 | 660B2047 | 000001A8 | 000001A4 | 660B1FD3 |
| 660B2E1E | T1 | 6602DE6C | 660B2E2D | 000000DC | 000000D8 | 660B2DB9 |
| 660B36DE | T1 | 6602DF2C | 660B36ED | 00000144 | 00000140 | 660B366E |
| 660B45FE | T1 | 6602E0CC | 660B460D | 000000DC | 000000D8 | 660B4599 |
| 660B6124 | T4 | 6602E1B4 | 660B6133 | 00000128 | 00000124 | 660B60AD |
| 660BABEF | T1 | 6602E304 | 660BABFE | 000000E8 | 000000E4 | 660BAB8A |
| 660BB5FD | T1 | 6602E3C4 | 660BB60C | 000000E4 | 000000E0 | 660BB598 |
| 660BBC62 | T1 | 6602E484 | 660BBC71 | 000000DC | 000000D8 | 660BBBFD |

### Additional imported APIs

One caller also invokes the following APIs in addition to HeapAlloc:

| Caller start | API | Call site |
|---:|---|---:|
| 660874DA | KERNEL32.dll!GetCurrentThreadId | 6608755C |
| 660874DA | USER32.dll!SetWindowsHookExA | 66087570 |

The paired GetCurrentThreadId and SetWindowsHookExA calls are recorded as an exceptional path. No hook purpose, callback behavior, or user-facing feature is inferred from the imports alone.
## Interpretation and limits

The 31 CFGs establish that the external CALL candidates are reachable instructions in distinct bounded code regions, not merely E8 byte patterns. Together with the 33 constructor-shaped routines, this gives 64 non-overlapping routine candidates around the 33 relocated code-address descriptors.

The 31 routines are factory-like allocation wrappers in the structural sense: each allocates a zeroed block, writes the heap handle prefix, adjusts the body pointer, and calls a descriptor-associated initializer. No class names, COM interface identities, inheritance relationships, or business semantics are assigned. The previous RET boundary is a bounded recovery anchor; these results do not replace a full Ghidra function manager or a complete whole-DLL call graph.

The next step is to trace the 31 caller routines to their own callers and to follow the ESI-based interface-pointer fields into the dispatch/use sites.

No DLL execution, process-memory access, COM activation, or database operation was performed.
