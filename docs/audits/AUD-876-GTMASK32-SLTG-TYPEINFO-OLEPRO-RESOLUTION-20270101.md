# AUD-876 - GTMask32 SLTG TypeInfo directory and imported OLEPRO types

Date: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230
Scope: byte-level decoding of SLTG library directory metadata and href references. No COM activation, registration, module loading, or execution.

## Evidence and input identities

| Artifact | SHA-256 | Size |
|---|---|---:|
| GTMask32 OCX | `3a902dda2bbf6103b4164a4e17f3490662cda60de103fd660babe38a23d0a79d` | 152,544 |
| Extracted GTMask32 SLTG | `129623e099225137f0faa6aa47b5ec7468de6e9f886ec73b1479a1454d8110d5` | 18,868 |
| SysWOW64 olepro32.dll | `00abe39eb31f3c97ce2af37baea92891da7798719751bba443a896e3555b38aa` | 111,104 |
| Extracted olepro32 SLTG | `4230391aba7a0eee05c9f1e148a133d0c1bd69c28307f9e1fb08aa92b3be3ca2` | 12,445 |

Both extracted payloads carry the SLTG signature. The generic MSFT-only inventory correctly skipped them; the standalone SLTG directory structures were decoded directly from bytes.

## Directory method

The decoding follows Wine's documented SLTG layout:
- SLTG header and linked block directory; follow `first_blk` and each block's `next` field until the library block.
- Parse the variable-length library block (`SLTG_ReadLibBlk`), then skip the 0x40-byte TypeInfo index area.
- Read the TypeInfo count and variable-length `SLTG_OtherTypeInfo` entries. Each record provides its index name, name-table offset, GUID and TYPEKIND.
- The name table base follows the help-string area and the SLTG name-table preamble (`0x216`, with the optional `0x20` adjustment).
- A TypeInfo href-table offset is relative to its TypeInfo header. Its reference count is `number / 8`; each entry is an eight-byte reference record and the associated length-prefixed strings identify local or imported TypeInfos.

References: Wine 11.0 `typelib.c` (`SLTG_ReadLibBlk`, `SLTG_DoRefs`, SLTG constructor) and `typelib.h` (SLTG header, block entry and OtherTypeInfo structures):
- https://fossies.org/linux/misc/wine-11.0.tar.xz/wine-11.0/dlls/oleaut32/typelib.c
- https://fossies.org/linux/misc/wine-11.0.tar.xz/wine-11.0/dlls/oleaut32/typelib.h

## GTMask32 TypeInfo directory

The directory contains 20 TypeInfos. Indices are the order in the linked TypeInfo block chain, not alphabetical order.

| Index | Name | TYPEKIND | GUID / identity |
|---:|---|---:|---|
| 0 | Constants_Colors | 2 | helper/module TypeInfo |
| 1 | AlignmentConstants | 0 | enum |
| 2 | Constants_Alignment | 2 | helper/module TypeInfo |
| 3 | DisplayAlignmentConstants | 0 | enum |
| 4 | Constants_DisplayAlignment | 2 | helper/module TypeInfo |
| 5 | CalCaptionAlignmentConstants | 0 | enum |
| 6 | Constants_CalCaptionAlignment | 2 | helper/module TypeInfo |
| 7 | CaretStyleConstants | 0 | enum |
| 8 | Constants_CaretStyle | 2 | helper/module TypeInfo |
| 9 | ErrorTypeConstants | 0 | enum |
| 10 | Constants_ErrType | 2 | helper/module TypeInfo |
| 11 | BorderStyleConstants | 0 | enum |
| 12 | Constants_BorderStyle | 2 | helper/module TypeInfo |
| 13 | AppearanceConstants | 0 | enum |
| 14 | Constants_Appearance | 2 | helper/module TypeInfo |
| 15 | MousePointerConstants | 0 | enum |
| 16 | IRowCursor | 3 | IID `9F6AA700-D188-11CD-AD48-00AA003C9CB6` |
| 17 | _DMask | 4 | IID `AE34E621-D33A-11CF-907D-444553540000` |
| 18 | _DMaskEvents | 4 | IID `AE34E622-D33A-11CF-907D-444553540000` |
| 19 | GTMaskText | 5 | CLSID `AE34E623-D33A-11CF-907D-444553540000` |

The TypeInfo directory confirms the previously reported identities and supplies the actual names for the local enum references. The helper TypeInfos with TYPEKIND 2 are retained as helper/module records; no enum identity is inferred from their names.

## Imported library identity

The GTMask32 dispatch href strings identify:
- `*\\R156a*#4`: stdole LIBID `00020430-0000-0000-C000-000000000046`, version 1.0.
- `*\\R15c2*#...`: olepro32 LIBID `BEF6E001-A874-101A-8BBA-00AA00300CAB`, version 2.0.

The matching olepro32 SLTG payload has 32 TypeInfos. Relevant imported TypeInfo indices are:

| olepro32 index | Name | TYPEKIND | IID / GUID |
|---:|---|---:|---|
| 0 | OLE_COLOR | 6 | `66504301-BE0F-101A-8BBB-00AA00300CAB` |
| 1 | OLE_XPOS_PIXELS | 6 | `66504302-BE0F-101A-8BBB-00AA00300CAB` |
| 2 | OLE_YPOS_PIXELS | 6 | `66504303-BE0F-101A-8BBB-00AA00300CAB` |
| 13 | OLE_HANDLE | 6 | `66504313-BE0F-101A-8BBB-00AA00300CAB` |
| 26 | IFontDisp | 6 | alias TypeInfo (TYPEKIND_ALIAS) |
| 30 | IPictureDisp | 6 | alias TypeInfo (TYPEKIND_ALIAS) |

The olepro32 library identity, TypeInfo indices, names and TYPEKIND values were read from the extracted SLTG payload itself, not inferred from property names. IFontDisp and IPictureDisp are TYPEKIND_ALIAS entries; their alias target descriptors are not decoded in this audit.

## Resolved _DMask property types

The dispatch href table in AUD-875 maps the raw user-defined reference indices to the following concrete types:

| href ref | Encoded target | Resolved type | _DMask members using it |
|---:|---|---|---|
| 2 | olepro32 TypeInfo 0 | `OLE_COLOR` | BackColor, ForeColor, ReadOnlyForeColor, ReadOnlyBackColor, MaskErrorForeColor, MaskErrorBackColor, FocusForeColor, FocusBackColor, SelForeColor, SelBackColor, NullBackColor, NullForeColor, ToolTipBackColor, ToolTipForeColor |
| 3 | olepro32 TypeInfo 26 | `IFontDisp*` | Font, NullFont, ToolTipFont |
| 4 | olepro32 TypeInfo 13 | `OLE_HANDLE` | hWnd |
| 5 | local TypeInfo 16 | `IRowCursor*` | DataSource |
| 6 | local TypeInfo 1 | `AlignmentConstants` | Alignment |
| 7 | olepro32 TypeInfo 30 | `IPictureDisp*` | CaretPictureOvertype, EllipsesButtonPic, MouseIcon, EllipsesButtonPicDisabled, CaretPicture |
| 8 | local TypeInfo 7 | `CaretStyleConstants` | CaretStyleOvertype, CaretStyle |
| 9 | local TypeInfo 3 | `DisplayAlignmentConstants` | DisplayAlignment |
| 10 | local TypeInfo 15 | `MousePointerConstants` | MousePointer |
| 11 | local TypeInfo 11 | `BorderStyleConstants` | BorderStyle |
| 12 | local TypeInfo 13 | `AppearanceConstants` | Appearance |

The mapping preserves the parser's original raw VARTYPE and pointer bit. The pointer marker is represented by `*` above; no ABI or native vtable layout is inferred.

## Resolved _DMaskEvents parameter types

The event href table maps:
- Reference 1 -> olepro32 TypeInfo 1, `OLE_XPOS_PIXELS`: x parameter of MouseDown, MouseMove and MouseUp.
- Reference 2 -> olepro32 TypeInfo 2, `OLE_YPOS_PIXELS`: y parameter of MouseDown, MouseMove and MouseUp.

This resolves all six user-defined event coordinate parameters without guessing from parameter names alone.

## Completion and remaining boundaries

Resolved from source bytes:
- All 20 GTMask32 TypeInfo directory entries and names.
- All 32 olepro32 TypeInfo directory entries and names.
- Every user-defined href reference used by the 83 _DMask properties and the six coordinate parameters in _DMaskEvents.
- The actual OLE_COLOR, IFontDisp, OLE_HANDLE, IPictureDisp, IRowCursor and local enum contracts listed above.

Still open:
- Decode enum member values and names from the local enum TypeInfos.
- Resolve the stdole TypeInfo referenced by the dispatch base href into a full interface contract.
- Continue validating native form accessors against receiver identity; no `+0x314` or `+0x318` native offset is assigned to GTMaskText.
- Reconstruct original VB6 event procedure source labels and bodies; this audit only resolves typelib contracts.

## Validation and preservation

- The directory walk followed the SLTG linked block chain and checked the TypeInfo count against the file header's block count.
- TypeInfo names were read from the SLTG name table using the offsets stored in each OtherTypeInfo record.
- href reference strings were resolved against the library name table and the imported olepro32 TypeInfo directory.
- Existing parser regression suite remains 22/22 passing (AUD-875 validation baseline).
- No parser behavior, binary input, original form, or recovered untracked file was changed by this audit.
