# Neighboring executable-address candidates around 660687A4

Date: 2026-12-23
Source DLL: MSVBVM60.DLL, size 1,386,496 bytes, SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e.

## Reproduction and bounded result

- Re-ran raw_dword_context_audit.py locally against the hash-locked original DLL; result: PASS_RAW_DWORD_CONTEXT_EXTRACTION.
- The 33 raw occurrences were reproduced, all in .text.
- Each 52-byte context contains 12 neighboring DWORD slots on file-offset 4-byte boundaries (excluding the matched DWORD): one zero/unrelocated slot and 11 nonzero address candidates.
- All 363 neighboring field values fall within raw-backed executable PE section ranges; each candidate destination yielded a first-instruction Capstone decode.
- The 363 field observations collapse to 30 distinct candidate destination values.
- The audit found zero candidate operand decodes spanning the matched four bytes.

## Candidate destination frequency

| Candidate VA | Field observations | First decoded instruction |
|---|---:|---|
| 6606873C | 33 | mov eax, dword ptr [esp + 4] |
| 66068770 | 33 | mov eax, dword ptr [esp + 4] |
| 66068854 | 33 | push dword ptr [esp + 0x10] |
| 66034B99 | 30 | sub dword ptr [esp + 4], 0xc |
| 66034BB4 | 30 | sub dword ptr [esp + 4], 0x10 |
| 66034BBE | 30 | sub dword ptr [esp + 4], 0x10 |
| 66034BD2 | 30 | sub dword ptr [esp + 4], 0x14 |
| 66034BDC | 30 | sub dword ptr [esp + 4], 0x14 |
| 66034B8F | 28 | sub dword ptr [esp + 4], 0xc |
| 66034BAA | 28 | sub dword ptr [esp + 4], 0x10 |
| 66034BC8 | 28 | sub dword ptr [esp + 4], 0x14 |
| 66049F09 | 2 | sub dword ptr [esp + 4], 0xc |
| 66049F13 | 2 | sub dword ptr [esp + 4], 0xc |
| 66049F21 | 2 | sub dword ptr [esp + 4], 0x10 |
| 66049F2B | 2 | sub dword ptr [esp + 4], 0x10 |
| 66049F32 | 2 | sub dword ptr [esp + 4], 0x10 |
| 66049F39 | 2 | sub dword ptr [esp + 4], 0x14 |
| 66049F43 | 2 | sub dword ptr [esp + 4], 0x14 |
| 66049F4A | 2 | sub dword ptr [esp + 4], 0x14 |
| 6606989E | 2 | sub dword ptr [esp + 4], 0xc |
| 660698A5 | 2 | sub dword ptr [esp + 4], 0x10 |
| 660698AC | 2 | sub dword ptr [esp + 4], 0x14 |
| 660BAA02 | 1 | push ebp |
| 660BAA6A | 1 | push dword ptr [esp + 4] |
| 660BAA9F | 1 | sub dword ptr [esp + 4], 0x10 |
| 660BAAA9 | 1 | sub dword ptr [esp + 4], 0x10 |
| 660BAAB0 | 1 | sub dword ptr [esp + 4], 0x10 |
| 660BAAB7 | 1 | sub dword ptr [esp + 4], 0x14 |
| 660BAAC1 | 1 | sub dword ptr [esp + 4], 0x14 |
| 660BAAC8 | 1 | sub dword ptr [esp + 4], 0x14 |

## Interpretation limits

- These are address-shaped DWORD values in executable raw-backed sections, not proven pointers.
- A successful first-instruction decode at a candidate VA does not prove that the VA is an instruction boundary or function entry.
- The field scan is bounded to the 24-byte context on either side of each raw occurrence; it does not establish record extent, table base, owner, or runtime use.
- The repeated frequency pattern is consistent with a repeated code-address-bearing layout, but may also arise from instruction bytes interpreted at DWORD boundaries. The distinction remains open.
- No direct semantic labels, function names, or pointer types are assigned.

## Next proof obligations

1. Recover instruction boundaries around the 33 occurrence sites using independently established code anchors, not arbitrary linear starts.
2. Find verified code references to candidate structure bases and determine whether the fields are read as data.
3. Compare field offsets across all four exact context templates and identify stable record boundaries.
4. Only then classify any field as a pointer, callback, dispatch entry, or code/data reference.

No DLL execution, process-memory access, COM activation, or database operation was performed.
