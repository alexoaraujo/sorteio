# AUD-875 - GTMask32 SLTG href-table resolution

Date: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230
Scope: static decoding of the per-TypeInfo SLTG href tables in the hash-pinned GTMask32 resource. No OCX registration, COM activation, executable launch, or database execution.

## Input identity

- Original GTMask32 OCX SHA-256: `3A902DDA2BBF6103B4164A4E17F3490662CDA60DE103FD660BABE38A23D0A79D`.
- Extracted SLTG payload: 18,868 bytes.
- Payload SHA-256: `129623E099225137F0FAA6AA47B5EC7468DE6E9F886EC73B1479A1454D8110D5`.
- Dispatch TypeInfo member block: `0x13B7`; corresponding TypeInfo header: `0x1235`.
- Event TypeInfo member block: `0x1DB4`; corresponding TypeInfo header: `0x1CFD`.

## Reference-table decoding

The TypeInfo header's href-table offset is relative to that header. The reference block starts with magic `0xDF`; the 32-bit `number` field at offset `0x44` is eight times the reference count. Each reference entry is eight bytes. The length-prefixed reference strings begin at `pRef + 0x4F + number`. The strings have the form `*\\R<library-offset>*#<type-index>`.

This interpretation matches Wine's SLTG `SLTG_DoRefs` and `SLTG_DoType`: the per-TypeInfo reference index is divided by four when looked up, and the reference string distinguishes local references (`ffff`) from imported-library references. See Wine `typelib_struct.h` and `typelib.c`:
- https://fossies.org/linux/misc/wine-11.0.tar.xz/wine-11.0/tools/widl/typelib_struct.h
- https://fossies.org/linux/misc/wine-11.0.tar.xz/wine-11.0/dlls/oleaut32/typelib.c

### _DMask dispatch href table

Header `0x1235`, href block `0x1257`, count 13. The raw strings decode as follows:

| Ref index | Raw target | Resolution |
|---:|---|---|
| 0 | `*\\R156a*#4` | Imported TypeLib at name-table offset `0x156A`, type index 4 |
| 1 | `*\\Rffff*#9` | Local TypeInfo index 9 |
| 2 | `*\\R15c2*#0` | Imported TypeLib at name-table offset `0x15C2`, type index 0 |
| 3 | `*\\R15c2*#1a` | Same imported TypeLib, type index 0x1A |
| 4 | `*\\R15c2*#d` | Same imported TypeLib, type index 0x0D |
| 5 | `*\\Rffff*#10` | Local TypeInfo index 16: `IRowCursor` |
| 6 | `*\\Rffff*#1` | Local TypeInfo index 1 |
| 7 | `*\\R15c2*#1e` | Imported TypeLib, type index 0x1E |
| 8 | `*\\Rffff*#7` | Local TypeInfo index 7 |
| 9 | `*\\Rffff*#3` | Local TypeInfo index 3 |
| 10 | `*\\Rffff*#f` | Local TypeInfo index 15 |
| 11 | `*\\Rffff*#b` | Local TypeInfo index 11 |
| 12 | `*\\Rffff*#d` | Local TypeInfo index 13 |

The imported library offsets resolve through the SLTG name table:
- `0x156A`: stdole, LIBID `00020430-0000-0000-C000-000000000046`, version 1.0.
- `0x15C2`: olepro32, LIBID `BEF6E001-A874-101A-8BBA-00AA00300CAB`, version 2.0.

Consequently, the existing `DataSource` property reference index 5 is now independently traceable through the href table to local TypeInfo 16, `IRowCursor`, consistent with AUD-872. Other local type indexes and imported type indexes are intentionally retained as indexes until their TypeInfo names and type contracts are independently decoded; no enum or interface names are guessed.

### _DMaskEvents href table

Header `0x1CFD`, href block `0x1D1F`, count 3:

| Ref index | Raw target | Resolution |
|---:|---|---|
| 0 | `*\\R156a*#4` | stdole TypeInfo index 4 |
| 1 | `*\\R15c2*#1` | olepro32 TypeInfo index 1 |
| 2 | `*\\R15c2*#2` | olepro32 TypeInfo index 2 |

The event parameter types using these references remain represented by the exact imported-library and type indexes. Their friendly names are not inferred from the numeric indexes alone.

## Consequences for member reconstruction

- The dispatch `DataSource` reference is confirmed as a local `IRowCursor` reference, not an arbitrary external COM object.
- The enum-like property references (including `Alignment`, `CaretStyle`, `DisplayAlignment`, `MousePointer`, `BorderStyle`, and `Appearance`) can now be traced to exact local TypeInfo indexes or imported OLEPRO type indexes.
- The raw dispatch/event `vtblpos=0xFFFF` markers remain dispatch metadata, not native vtable offsets.
- This audit does not resolve the generated VB6 event procedure labels into original source names, nor does it assign the form's `+0x314`/`+0x318` accessors to GTMaskText vtable slots.

## Validation

- The offsets, reference counts, raw strings, and library identities above were read directly from the extracted, hash-pinned payload.
- Existing GTMask32 parser tests remain the regression baseline; this audit does not change parser behavior or generated inventories.
- The working tree's previously untracked recovered VB6 files and Python cache files are preserved and are not staged by this audit.
