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

## Interpretation and limits

The 31 CFGs establish that the external CALL candidates are reachable instructions in distinct bounded code regions, not merely E8 byte patterns. Together with the 33 constructor-shaped routines, this gives 64 non-overlapping routine candidates around the 33 relocated code-address descriptors.

The caller routines may be factory wrappers or higher-level object initializers, but no class names, COM interface identities, or business semantics are assigned. The previous RET boundary is a bounded recovery anchor; these results do not replace a full Ghidra function manager or a complete whole-DLL call graph.

The next step is to trace the 31 caller routines to their own callers and to follow the ESI-based interface-pointer fields into the dispatch/use sites.

No DLL execution, process-memory access, COM activation, or database operation was performed.
