# Four recurring 13-DWORD code-address templates around 660687A4

Date: 2026-12-23
Source DLL: MSVBVM60.DLL, size 1,386,496 bytes, SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e.
Validator: raw_dword_relocation_audit.py

## Structural result

- The 33 occurrences form exactly four byte-identical 52-byte templates, with frequencies 28, 2, 2, and 1.
- Each template contains 13 DWORD slots. Slot 0 is zero and has no relocation; slots 1 through 12 are IMAGE_REL_BASED_HIGHLOW absolute VAs into executable raw-backed PE sections.
- The matched value 660687A4 is always slot 6 (context offset 0x18).
- Slots 0, 4, 5, 6, and 10 are constant across all 33 contexts. Slots 1, 2, 3, 7, 8, 9, 11, and 12 vary by template.
- The 30 distinct neighboring destination VAs, plus 660687A4, give 31 distinct nonzero code-address values across the four templates.

## Shared slots

| Slot | Context offset | Value |
|---:|---:|---|
| 0 | 0x00 | 00000000 (zero, no relocation) |
| 4 | 0x10 | 6606873C |
| 5 | 0x14 | 66068770 |
| 6 | 0x18 | 660687A4 (matched target) |
| 10 | 0x28 | 66068854 |

## Exact templates

### T1 - 28 occurrence(s)

Sites: 660281BC, 6602AB34, 6602ABF4, 6602ACB4, 6602AD84, 6602AF14, 6602B0DC, 6602B214, 6602B2D4, 6602D474, 6602D534, 6602D5F4, 6602D6B4, 6602D77C, 6602D854, 6602D914, 6602D9E4, 6602DAA4, 6602DB64, 6602DC24, 6602DCE4, 6602DDA4, 6602DE6C, 6602DF2C, 6602E0CC, 6602E304, 6602E3C4, 6602E484

| Slot | Value | Field role |
|---:|---:|---|
| 0 | 00000000 | ZERO_NULL_SLOT |
| 1 | 66034BC8 | NEIGHBORING_CODE_ADDRESS |
| 2 | 66034BD2 | NEIGHBORING_CODE_ADDRESS |
| 3 | 66034BDC | NEIGHBORING_CODE_ADDRESS |
| 4 | 6606873C | NEIGHBORING_CODE_ADDRESS |
| 5 | 66068770 | NEIGHBORING_CODE_ADDRESS |
| 6 | 660687A4 | MATCHED_TARGET_CODE_ADDRESS |
| 7 | 66034BAA | NEIGHBORING_CODE_ADDRESS |
| 8 | 66034BB4 | NEIGHBORING_CODE_ADDRESS |
| 9 | 66034BBE | NEIGHBORING_CODE_ADDRESS |
| 10 | 66068854 | NEIGHBORING_CODE_ADDRESS |
| 11 | 66034B8F | NEIGHBORING_CODE_ADDRESS |
| 12 | 66034B99 | NEIGHBORING_CODE_ADDRESS |

### T2 - 2 occurrence(s)

Sites: 660282F4, 6602886C

| Slot | Value | Field role |
|---:|---:|---|
| 0 | 00000000 | ZERO_NULL_SLOT |
| 1 | 66049F39 | NEIGHBORING_CODE_ADDRESS |
| 2 | 66049F43 | NEIGHBORING_CODE_ADDRESS |
| 3 | 66049F4A | NEIGHBORING_CODE_ADDRESS |
| 4 | 6606873C | NEIGHBORING_CODE_ADDRESS |
| 5 | 66068770 | NEIGHBORING_CODE_ADDRESS |
| 6 | 660687A4 | MATCHED_TARGET_CODE_ADDRESS |
| 7 | 66049F21 | NEIGHBORING_CODE_ADDRESS |
| 8 | 66049F2B | NEIGHBORING_CODE_ADDRESS |
| 9 | 66049F32 | NEIGHBORING_CODE_ADDRESS |
| 10 | 66068854 | NEIGHBORING_CODE_ADDRESS |
| 11 | 66049F09 | NEIGHBORING_CODE_ADDRESS |
| 12 | 66049F13 | NEIGHBORING_CODE_ADDRESS |

### T3 - 2 occurrence(s)

Sites: 660298DC, 6602AE54

| Slot | Value | Field role |
|---:|---:|---|
| 0 | 00000000 | ZERO_NULL_SLOT |
| 1 | 660698AC | NEIGHBORING_CODE_ADDRESS |
| 2 | 66034BD2 | NEIGHBORING_CODE_ADDRESS |
| 3 | 66034BDC | NEIGHBORING_CODE_ADDRESS |
| 4 | 6606873C | NEIGHBORING_CODE_ADDRESS |
| 5 | 66068770 | NEIGHBORING_CODE_ADDRESS |
| 6 | 660687A4 | MATCHED_TARGET_CODE_ADDRESS |
| 7 | 660698A5 | NEIGHBORING_CODE_ADDRESS |
| 8 | 66034BB4 | NEIGHBORING_CODE_ADDRESS |
| 9 | 66034BBE | NEIGHBORING_CODE_ADDRESS |
| 10 | 66068854 | NEIGHBORING_CODE_ADDRESS |
| 11 | 6606989E | NEIGHBORING_CODE_ADDRESS |
| 12 | 66034B99 | NEIGHBORING_CODE_ADDRESS |

### T4 - 1 occurrence(s)

Sites: 6602E1B4

| Slot | Value | Field role |
|---:|---:|---|
| 0 | 00000000 | ZERO_NULL_SLOT |
| 1 | 660BAAB7 | NEIGHBORING_CODE_ADDRESS |
| 2 | 660BAAC1 | NEIGHBORING_CODE_ADDRESS |
| 3 | 660BAAC8 | NEIGHBORING_CODE_ADDRESS |
| 4 | 6606873C | NEIGHBORING_CODE_ADDRESS |
| 5 | 66068770 | NEIGHBORING_CODE_ADDRESS |
| 6 | 660687A4 | MATCHED_TARGET_CODE_ADDRESS |
| 7 | 660BAA9F | NEIGHBORING_CODE_ADDRESS |
| 8 | 660BAAA9 | NEIGHBORING_CODE_ADDRESS |
| 9 | 660BAAB0 | NEIGHBORING_CODE_ADDRESS |
| 10 | 66068854 | NEIGHBORING_CODE_ADDRESS |
| 11 | 660BAA02 | NEIGHBORING_CODE_ADDRESS |
| 12 | 660BAA6A | NEIGHBORING_CODE_ADDRESS |

## Reference scan and limits

- A full-file exact raw-DWORD scan found zero literal occurrences of the 33 matched field VAs and zero literal occurrences of the 33 context-start VAs.
- A separate exact scan found 99 references to the three subtable-start field addresses (slots 1, 7, and 11); all 99 are verified MOV initializers. See RAW_DWORD_SUBTABLE_POINTER_INITIALIZERS_20261223.md.
- This does not exclude references computed from another base, indexed access, relative addressing, or indirect references through a pointer stored elsewhere.
- The repeated vectors are consistent with a family of code-address-bearing descriptors or vtable-like layouts. That is a structural hypothesis only.
- No COM interface identity, object owner, function-entry boundary, function name, or method semantics is assigned.
- Candidate destinations and their first-instruction decodes are listed in RAW_DWORD_EXECUTABLE_ADDRESS_CANDIDATES_20261223.md; a first-instruction decode is not proof of an instruction boundary.

The next proof step is to establish instruction boundaries for the 31 destination VAs and locate code that loads or indexes the descriptor base. Only then can the table owner and slot semantics be recovered.

No DLL execution, process-memory access, COM activation, or database operation was performed.
