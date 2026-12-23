# Verified subtable pointer initializers for the 660687A4 descriptor family

Date: 2026-12-23
Source DLL: MSVBVM60.DLL, size 1,386,496 bytes, SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e.
Validator: raw_dword_relocation_audit.py

## Result

- All 33 descriptor contexts have three exact raw references, one to each subtable-start field at slots 1, 7, and 11.
- All 99 references were decoded as exact x86-32 MOV instructions with a 32-bit immediate equal to the corresponding descriptor-field VA.
- All 99 immediate operand locations have IMAGE_REL_BASED_HIGHLOW relocations.
- Every reference instruction is in executable .text. The destination operand is memory based on ESI.
- The 99 references partition into 33 stores to [ESI+14h], 33 stores to [ESI+10h], 32 stores to [ESI+0Ch], and one store to [ESI].

## Subtable layout

| Descriptor slots | Entry count | Subtable start field | Stored in ESI-based structure |
|---|---:|---:|---|
| 1-6 | 6 | slot 1 | [ESI+14h] (33 cases) |
| 7-10 | 4 | slot 7 | [ESI+10h] (33 cases) |
| 11-12 | 2 | slot 11 | [ESI+0Ch] (32 cases); [ESI] (1 case) |

Slot 6 contains the repeated target 660687A4. It is the sixth code-address entry in the first subtable. Slot 0 remains a zero DWORD and is not one of the three subtable pointers.

## Per-descriptor initializer instruction addresses

Each row maps one descriptor (identified by the address of its slot-6 field) to the three initializer instructions that store the addresses of slots 1, 7, and 11.

| Template | Descriptor slot-6 field | MOV for slot 1 | MOV for slot 7 | MOV for slot 11 | Slot-11 ESI offset |
|---|---:|---:|---:|---:|---:|
| T1 | 660281BC | 66033071 | 6603306A | 66033063 | 0C |
| T2 | 660282F4 | 660443E8 | 660443E1 | 660443DA | 0C |
| T2 | 6602886C | 6604A290 | 6604A289 | 6604A282 | 0C |
| T3 | 660298DC | 660693D7 | 660693D0 | 660693C9 | 0C |
| T1 | 6602AB34 | 6607E5D7 | 6607E5D0 | 6607E5C9 | 0C |
| T1 | 6602ABF4 | 6607F283 | 6607F27C | 6607F275 | 0C |
| T1 | 6602ACB4 | 66081407 | 66081400 | 660813F9 | 0C |
| T1 | 6602AD84 | 66081B23 | 66081B1C | 66081B15 | 0C |
| T3 | 6602AE54 | 660850F3 | 660850EC | 660850E5 | 0C |
| T1 | 6602AF14 | 66086120 | 66086119 | 66086112 | 0C |
| T1 | 6602B0DC | 660865D6 | 660865CF | 660865C8 | 0C |
| T1 | 6602B214 | 660874A2 | 6608749B | 66087494 | 0C |
| T1 | 6602B2D4 | 6608816A | 66088163 | 6608815C | 0C |
| T1 | 6602D474 | 660A5FB2 | 660A5FAB | 660A5FA4 | 0C |
| T1 | 6602D534 | 660A68B0 | 660A68A9 | 660A68A2 | 0C |
| T1 | 6602D5F4 | 660A6E3E | 660A6E37 | 660A6E30 | 0C |
| T1 | 6602D6B4 | 660A9870 | 660A9869 | 660A9862 | 0C |
| T1 | 6602D77C | 660AAB39 | 660AAB32 | 660AAB2B | 0C |
| T1 | 6602D854 | 660ABAEA | 660ABAE3 | 660ABADC | 0C |
| T1 | 6602D914 | 660AD121 | 660AD11A | 660AD113 | 0C |
| T1 | 6602D9E4 | 660AE5F6 | 660AE5EF | 660AE5E8 | 0C |
| T1 | 6602DAA4 | 660AE97C | 660AE975 | 660AE96E | 0C |
| T1 | 6602DB64 | 660AF6A6 | 660AF69F | 660AF698 | 0C |
| T1 | 6602DC24 | 660AFCAC | 660AFCA5 | 660AFC9E | 0C |
| T1 | 6602DCE4 | 660B1ABE | 660B1AB7 | 660B1AB0 | 0C |
| T1 | 6602DDA4 | 660B2000 | 660B1FF9 | 660B1FF2 | 0C |
| T1 | 6602DE6C | 660B2DE6 | 660B2DDF | 660B2DD8 | 0C |
| T1 | 6602DF2C | 660B36A6 | 660B369F | 660B3698 | 0C |
| T1 | 6602E0CC | 660B45C6 | 660B45BF | 660B45B8 | 0C |
| T4 | 6602E1B4 | 660B60E6 | 660B60DF | 660B60D9 | 00 |
| T1 | 6602E304 | 660BABB7 | 660BABB0 | 660BABA9 | 0C |
| T1 | 6602E3C4 | 660BB5C5 | 660BB5BE | 660BB5B7 | 0C |
| T1 | 6602E484 | 660BBC2A | 660BBC23 | 660BBC1C | 0C |

## Representative exact instructions

For descriptor field 660281BC, the three verified instructions are:

~~~asm
66033063  mov dword ptr [esi + 0x0c], 0x660281d0
6603306a  mov dword ptr [esi + 0x10], 0x660281c0
66033071  mov dword ptr [esi + 0x14], 0x660281a8
~~~

For the single T4 descriptor (field 6602E1B4), the slot-11 pointer is stored at [ESI] rather than [ESI+0Ch]. The other two stores retain offsets +10h and +14h.

## Interpretation and limits

The evidence proves that the descriptor contains three separately addressable code-pointer subtables and that initialization code stores pointers to their first entries in three ESI-based structure fields. The 6/4/2 split is grounded in the exact referenced slot starts and the contiguous HIGHLOW fields.

This is strongly consistent with a multi-interface or multi-vtable object layout. It does not, by itself, prove COM identity, interface IIDs, method names, object type, or runtime dispatch behavior. The ESI base has not yet been tied to a named class or constructor, and the three subtable method destinations have not yet been assigned function boundaries.

The exact scan also found no literal raw-DWORD references to the descriptor context starts or the matched slot-6 field addresses. The observed references are specifically to the three subtable-start fields.

No DLL execution, process-memory access, COM activation, or database operation was performed.
