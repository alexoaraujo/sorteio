# AUD-877 - GTMask32 local enum member and value reconstruction

Date: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230
Scope: static decoding of the enum item chains belonging to GTMask32 local TypeInfos. The payload was read as bytes only; no COM activation, registration, or executable code was used.

## Input identity

GTMask32 SLTG payload:
- Size: 18,868 bytes.
- SHA-256: `129623e099225137f0faa6aa47b5ec7468de6e9f886ec73b1479a1454d8110d5`.
- TypeInfo directory and names: AUD-876.
- Href-to-TypeInfo resolution: AUD-875 and AUD-876.

## Decode method

For each enum TypeInfo (TYPEKIND 0):
1. Follow the SLTG block chain to the TypeInfo block.
2. Read `elem_table` from the TypeInfo header.
3. Read the nine-byte SLTG member header and its `cbExtra`.
4. Locate the TypeInfo tail immediately after the member header and its extra bytes.
5. Read `cVars` and `vars_off` from the tail.
6. Walk the linked `SLTG_EnumItem` records from the member group. Resolve the name through the library name table; resolve the 32-bit constant from the member-group-relative `value` offset. The item `memid` is retained separately from the constant value.

This follows Wine's SLTG structures `SLTG_MemberHeader`, `SLTG_TypeInfoTail`, and `SLTG_EnumItem` and its `SLTG_ProcessEnum` path:
- https://fossies.org/linux/misc/wine-11.0.tar.xz/wine-11.0/dlls/oleaut32/typelib.h
- https://fossies.org/linux/misc/wine-11.0.tar.xz/wine-11.0/dlls/oleaut32/typelib.c

## Decoded enum contracts

### TypeInfo 1 - AlignmentConstants

| Member | MEMID | Constant |
|---|---:|---:|
| LeftAlign | 0 | 0 |
| RightAlign | 1 | 1 |

Used by `_DMask.Alignment` through dispatch href reference 6.

### TypeInfo 3 - DisplayAlignmentConstants

| Member | MEMID | Constant |
|---|---:|---:|
| LeftAlign | 0 | 0 |
| Centered | 1 | 1 |
| RightAlign | 2 | 2 |
| DASameAs | 3 | 3 |

Used by `_DMask.DisplayAlignment` through dispatch href reference 9.

### TypeInfo 5 - CalCaptionAlignmentConstants

| Member | MEMID | Constant |
|---|---:|---:|
| LeftAlign | 0 | 0 |
| Centered | 1 | 1 |
| RightAlign | 2 | 2 |

The TypeInfo is decoded even though it is not currently referenced by the listed _DMask property signatures.

### TypeInfo 7 - CaretStyleConstants

| Member | MEMID | Constant |
|---|---:|---:|
| DefaultCaret | 0 | 0 |
| SolidCaret | 1 | 1 |
| GrayCaret | 2 | 2 |
| TriangleCaret | 3 | 3 |
| UnderlineCaret | 4 | 4 |
| DottedCaret | 5 | 5 |
| CustomCaret | 6 | 6 |

Used by `_DMask.CaretStyleOvertype` and `_DMask.CaretStyle` through dispatch href reference 8.

### TypeInfo 9 - ErrorTypeConstants

| Member | MEMID | Constant |
|---|---:|---:|
| ET0 | 0 | 0 |
| ET1 | 1 | 1 |
| ET2 | 2 | 2 |
| ET3 | 3 | 3 |
| ET4 | 4 | 4 |
| ET5 | 5 | 5 |
| ET6 | 6 | 6 |
| ET7 | 7 | 7 |
| ET8 | 8 | 8 |
| ET9 | 9 | 9 |
| ET10 | 10 | 10 |
| ET11 | 11 | 11 |

The source typelib exposes these exact symbolic names. Their semantic descriptions are not inferred here.

### TypeInfo 11 - BorderStyleConstants

| Member | MEMID | Constant |
|---|---:|---:|
| None | 0 | 0 |
| SingleLine | 1 | 1 |

Used by `_DMask.BorderStyle` through dispatch href reference 11.

### TypeInfo 13 - AppearanceConstants

| Member | MEMID | Constant |
|---|---:|---:|
| gtFlat | 0 | 0 |
| gt3D | 1 | 1 |

Used by `_DMask.Appearance` through dispatch href reference 12.

### TypeInfo 15 - MousePointerConstants

| Member | MEMID | Constant |
|---|---:|---:|
| Default | 0 | 0 |
| Arrow | 1 | 1 |
| Cross | 2 | 2 |
| IBeam | 3 | 3 |
| Icon | 4 | 4 |
| Size | 5 | 5 |
| SizeNESW | 6 | 6 |
| SizeNS | 7 | 7 |
| SizeNWSE | 8 | 8 |
| SizeEW | 9 | 9 |
| UpArrow | 10 | 10 |
| Hourglass | 11 | 11 |
| NoDrop | 12 | 12 |
| ArrowAndHourglass | 13 | 13 |
| ArrowAndQuestion | 14 | 14 |
| SizeAll | 15 | 15 |
| Custom | 16 | 99 |

Used by `_DMask.MousePointer` through dispatch href reference 10. The non-sequential final value (`Custom=99`) is directly read from its 32-bit value record; it must not be normalized to 16.

## Reconstruction impact

- Eight local enum TypeInfos were decoded, with 49 enum members in total.
- The names and numeric values now ground the property contracts for Alignment, DisplayAlignment, CaretStyle, MousePointer, BorderStyle and Appearance.
- `CalCaptionAlignmentConstants` was decoded as an additional local enum.
- `ErrorTypeConstants` retains the exact ET0..ET11 names. Their meanings require evidence from control implementation, form code, or documentation and are deliberately left undescribed.
- The symbolic enum values are independent of property defaults. No specific control instance value is inferred from this enum inventory.

## Validation and boundaries

- Every enum item was reached through the declared linked chain, not by scanning for byte patterns.
- The member count and linked termination were checked against the TypeInfo tail.
- Names were resolved through the same name table used by the TypeInfo directory.
- Values were read as signed 32-bit little-endian constants from the item's declared value offset.
- No source form, parser, binary, or recovered untracked file was modified by this audit.
- Native vtable offsets, original VB6 procedure bodies, and semantic labels for ET0..ET11 remain outside this evidence.
