# Constructor-shaped routine candidates for the 660687A4 descriptor family

Date: 2026-12-23
Source DLL: MSVBVM60.DLL, size 1,386,496 bytes, SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e.
Validator: raw_dword_initializer_function_audit.py

## Result

- All 33 descriptor initializer triplets are contained in 33 distinct, non-overlapping linear routine candidates.
- Every candidate begins with bytes 56 8B F1 (push esi; mov esi, ecx).
- Every candidate ends at a ret 8 preceded by mov eax, esi; pop esi.
- All 33 bounded bodies contain zero direct branch instructions; each contains all three verified subtable pointer initializer MOVs.
- The 33 bodies contain 69 direct CALL instructions. Of these, 32 call another routine candidate and 37 call other targets.
- The 32 internal calls form a small initializer hierarchy with four repeated target entries.

## Internal initializer hierarchy

| Called routine candidate | Internal calls |
|---:|---:|
| 66033014 | 25 |
| 66081AEB | 4 |
| 660693AC | 2 |
| 66044389 | 1 |

The 32 internal calls resolve to four candidate entry points: 66033014, 66081AEB, 660693AC, and 66044389. The counts are direct CALL targets inside the 33 bounded bodies; they suggest constructor/base-initializer chaining but do not establish class inheritance.

## Bounded routine extents

| Template | Descriptor slot-6 field | Entry candidate | End after RET 8 | Bytes | Instructions | Internal constructor call target(s) |
|---|---:|---:|---:|---:|---:|---|
| T1 | 660281BC | 66033014 | 66033098 | 132 | 26 | - |
| T2 | 660282F4 | 66044389 | 66044423 | 154 | 27 | 660693AC |
| T2 | 6602886C | 6604A263 | 6604A2CB | 104 | 20 | 66044389 |
| T3 | 660298DC | 660693AC | 660693F9 | 77 | 16 | 66033014 |
| T1 | 6602AB34 | 6607E5AA | 6607E5FE | 84 | 18 | 66033014 |
| T1 | 6602ABF4 | 6607F256 | 6607F2AA | 84 | 18 | 66033014 |
| T1 | 6602ACB4 | 660813DA | 6608142E | 84 | 18 | 66081AEB |
| T1 | 6602AD84 | 66081AEB | 66081B4A | 95 | 20 | 66033014 |
| T3 | 6602AE54 | 660850C6 | 6608511A | 84 | 18 | 660693AC |
| T1 | 6602AF14 | 660860F3 | 66086147 | 84 | 18 | 66081AEB |
| T1 | 6602B0DC | 6608659E | 660865FD | 95 | 20 | 66033014 |
| T1 | 6602B214 | 66087475 | 660874C9 | 84 | 18 | 66081AEB |
| T1 | 6602B2D4 | 6608813D | 66088191 | 84 | 18 | 66033014 |
| T1 | 6602D474 | 660A5F85 | 660A5FD9 | 84 | 18 | 66033014 |
| T1 | 6602D534 | 660A6883 | 660A68D7 | 84 | 18 | 66033014 |
| T1 | 6602D5F4 | 660A6E11 | 660A6E65 | 84 | 18 | 66033014 |
| T1 | 6602D6B4 | 660A9843 | 660A9897 | 84 | 18 | 66033014 |
| T1 | 6602D77C | 660AAB0C | 660AAB60 | 84 | 18 | 66033014 |
| T1 | 6602D854 | 660ABABD | 660ABB11 | 84 | 18 | 66033014 |
| T1 | 6602D914 | 660AD0F4 | 660AD148 | 84 | 18 | 66033014 |
| T1 | 6602D9E4 | 660AE5C9 | 660AE61D | 84 | 18 | 66033014 |
| T1 | 6602DAA4 | 660AE94F | 660AE9A3 | 84 | 18 | 66033014 |
| T1 | 6602DB64 | 660AF679 | 660AF6CD | 84 | 18 | 66033014 |
| T1 | 6602DC24 | 660AFC7F | 660AFCD3 | 84 | 18 | 66033014 |
| T1 | 6602DCE4 | 660B1A91 | 660B1AE5 | 84 | 18 | 66033014 |
| T1 | 6602DDA4 | 660B1FD3 | 660B2027 | 84 | 18 | 66081AEB |
| T1 | 6602DE6C | 660B2DB9 | 660B2E0D | 84 | 18 | 66033014 |
| T1 | 6602DF2C | 660B366E | 660B36CD | 95 | 20 | 66033014 |
| T1 | 6602E0CC | 660B4599 | 660B45ED | 84 | 18 | 66033014 |
| T4 | 6602E1B4 | 660B60AD | 660B6113 | 102 | 21 | 66033014 |
| T1 | 6602E304 | 660BAB8A | 660BABDE | 84 | 18 | 66033014 |
| T1 | 6602E3C4 | 660BB598 | 660BB5EC | 84 | 18 | 66033014 |
| T1 | 6602E484 | 660BBBFD | 660BBC51 | 84 | 18 | 66033014 |

## Common entry and epilogue pattern

~~~asm
56 8B F1             push esi; mov esi, ecx
...
8B C6                mov eax, esi
5E                   pop esi
C2 08 00             ret 8
~~~

The object-like pointer arriving in ECX is copied to ESI, used for the three subtable pointer stores, and returned in EAX. The ret 8 epilogue indicates callee cleanup of eight stack bytes. This is consistent with a thiscall-like object initializer, but the calling convention and class identity are not named from this evidence alone.

## Direct CALL references to the 33 routine candidates

- A full raw-backed .text scan found 63 exact E8 rel32 references to the 33 candidate entries.
- 32 references are inside the bounded routine bodies and therefore have instruction boundaries established by the linear decode.
- The 31 outside references were subsequently resolved into 31 bounded caller CFG candidates. Each has a unique preceding RET boundary, reaches the CALL instruction, resolves all branch edges, and terminates at ret 0Ch. See RAW_DWORD_EXTERNAL_CALLER_CFG_20261223.md.
- All 33 candidate entries have at least one internal or external direct-CALL reference.

| CALL-site candidate | Target routine entry |
|---:|---:|
| 66044515 | 66044389 |
| 6604A313 | 6604A263 |
| 6607E63B | 6607E5AA |
| 6607F2E7 | 6607F256 |
| 6608146B | 660813DA |
| 66081B87 | 66081AEB |
| 6608515D | 660850C6 |
| 66086184 | 660860F3 |
| 6608663A | 6608659E |
| 66087509 | 66087475 |
| 660881CE | 6608813D |
| 660A6016 | 660A5F85 |
| 660A6914 | 660A6883 |
| 660A6EA2 | 660A6E11 |
| 660A98D4 | 660A9843 |
| 660AAB9D | 660AAB0C |
| 660ABB4E | 660ABABD |
| 660AD185 | 660AD0F4 |
| 660AE65A | 660AE5C9 |
| 660AE9E0 | 660AE94F |
| 660AF70A | 660AF679 |
| 660AFD10 | 660AFC7F |
| 660B1B22 | 660B1A91 |
| 660B2064 | 660B1FD3 |
| 660B2E4A | 660B2DB9 |
| 660B370A | 660B366E |
| 660B462A | 660B4599 |
| 660B6150 | 660B60AD |
| 660BAC1B | 660BAB8A |
| 660BB629 | 660BB598 |
| 660BBC8E | 660BBBFD |

These 31 outside references are retained as caller-site candidates, not promoted to proven xrefs. The next step is to anchor their surrounding caller instruction streams and identify the caller routines.
## Limits

- The ranges are bounded linear candidates from a canonical prologue through the first ret 8 after the three known initializer instructions. They are not promoted to final Ghidra function boundaries.
- No routine names, class names, COM interface IIDs, method names, or business semantics are assigned.
- The four repeated internal call targets may be base initializers or shared setup routines; inheritance is not proven.
- Full caller xrefs and dispatch/use sites for the three stored interface pointers remain to be recovered.

The next step is to map external direct callers of the 33 candidate entries and follow uses of ESI+0Ch/+10h/+14h (including the T4 ESI+00h case), then validate each range against independently anchored control-flow boundaries.

No DLL execution, process-memory access, COM activation, or database operation was performed.
