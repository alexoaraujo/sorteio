# AUD-878 - GTMask32 complete imported dispatch and OLEPRO alias targets

Date: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230
Scope: resolve the remaining imported dispatch base and OLEPRO alias TypeInfos using the actual local Windows TypeLib bytes and the extracted OLEPRO SLTG payload. Static inspection only; no COM activation, registration, DLL loading, or executable execution.

## Input identities

| Artifact | SHA-256 | Size |
|---|---|---:|
| GTMask32 SLTG payload | `129623e099225137f0faa6aa47b5ec7468de6e9f886ec73b1479a1454d8110d5` | 18,868 |
| SysWOW64 olepro32.dll | `00abe39eb31f3c97ce2af37baea92891da7798719751bba443a896e3555b38aa` | 111,104 |
| Extracted olepro32 SLTG | `4230391aba7a0eee05c9f1e148a133d0c1bd69c28307f9e1fb08aa92b3be3ca2` | 12,445 |
| SysWOW64 stdole2.tlb | `52ce9f235cd86dfd3ee7229613e91d7c7ea004bf3f1a29461903c442dfc118f8` | 18,432 |

The system `stdole2.tlb` is a PE-style container with one embedded MSFT TypeLib resource (RVA 0x2000, file offset 0x500, size 14,912), not a standalone SLTG file. The existing static inventory parser successfully decoded it: 42 TypeInfos, 52 functions and 37 variables.

## GTMask32 dispatch base reference

The dispatch href table's reference 0 is:
`*\\R156a*#4`

The library name table identifies LIBID `00020430-0000-0000-C000-000000000046` (stdole), version 1.0. The actual system stdole2 TypeLib confirms:
- TypeInfo index 4: `IDispatch`.
- IID: `00020400-0000-0000-C000-000000000046`.
- Four inherited IDispatch methods are declared.
- The parsed vtable extent is 28 bytes (IUnknown's 12 bytes plus four IDispatch methods).

This independently resolves the stdole imported reference as IDispatch. It is not a GTMaskText-specific native vtable offset.

## OLEPRO alias targets

AUD-876 identified OLEPRO TypeInfo 26 `IFontDisp` and TypeInfo 30 `IPictureDisp` as TYPEKIND_ALIAS. Their own href tables resolve the alias target strings in the same olepro32 library:

| Alias TypeInfo | Alias href string | Target TypeInfo | Target name | Target GUID |
|---:|---|---:|---|---|
| 26 | `*\\Rffff*#19` | 25 (0x19) | Font | `BEF6E003-A874-101A-8BBA-00AA00300CAB` |
| 30 | `*\\Rffff*#1d` | 29 (0x1D) | Picture | `7BF80981-BF32-101A-8BBB-00AA00300CAB` |

The local reference targets are proven by the alias TypeInfo href tables and the previously decoded OLEPRO TypeInfo directory. The target identities are the Font and Picture coclass TypeInfos, respectively; the alias names are not treated as independent interface IIDs.

Consequently, the GTMask32 property contracts should be represented as:
- `Font`, `NullFont`, `ToolTipFont`: pointer to the imported `IFontDisp` alias, whose alias target is the `Font` TypeInfo.
- `CaretPictureOvertype`, `EllipsesButtonPic`, `MouseIcon`, `EllipsesButtonPicDisabled`, `CaretPicture`: pointer to the imported `IPictureDisp` alias, whose alias target is the `Picture` TypeInfo.

This retains both the declared public alias and its referenced TypeInfo. It does not replace the declared alias with the coclass name in the original property signature.

## Consolidated href closure

All user-defined href references found in the 83 `_DMask` properties and six event coordinate parameters are now resolvable:
- Local GTMask32 references: `IRowCursor`, `AlignmentConstants`, `CaretStyleConstants`, `DisplayAlignmentConstants`, `MousePointerConstants`, `BorderStyleConstants`, `AppearanceConstants`.
- Imported OLEPRO references: `OLE_COLOR`, `IFontDisp` -> `Font`, `OLE_HANDLE`, `IPictureDisp` -> `Picture`, `OLE_XPOS_PIXELS`, `OLE_YPOS_PIXELS`.
- Imported stdole reference: `IDispatch`.

Together with AUD-877, the local enum members and values are also decoded. No unresolved user-defined href remains in the inventoried _DMask properties or _DMaskEvents coordinate parameters.

## Validation and remaining work

- The stdole TypeInfo index and IID were read from the hash-identified embedded MSFT resource.
- The OLEPRO alias targets were read from the alias TypeInfo href tables and matched by index against the hash-identified OLEPRO SLTG directory.
- Existing focused regression tests remain 22/22 passing after AUD-877.
- Still open: inspect the full IFont/Font and IPicture/Picture contracts where they affect actual property use; decode the remaining event and function signatures; identify native accessor receiver identities; reconstruct original VB6 source bodies and the control's runtime behavior.
- No recovered source files or original binaries were modified.
