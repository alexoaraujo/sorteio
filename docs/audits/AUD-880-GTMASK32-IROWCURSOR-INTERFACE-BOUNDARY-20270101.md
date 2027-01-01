# AUD-880 - GTMask32 IRowCursor interface contract boundary

Date: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230
Scope: inspect the local SLTG TypeInfo 16 used by `_DMask.DataSource`. Static byte parsing only.

## Identity and input

- Library: GTMask32, LIBID `AE34E620-D33A-11CF-907D-444553540000`, version 1.0.
- TypeInfo index: 16.
- Name: `IRowCursor`.
- IID: `9F6AA700-D188-11CD-AD48-00AA003C9CB6`.
- Payload size: 18,868 bytes.
- Payload SHA-256: `129623e099225137f0faa6aa47b5ec7468de6e9f886ec73b1479a1454d8110d5`.

## SLTG TypeInfo structure

TypeInfo 16 is `TYPEKIND_INTERFACE` (3). Its tail declares:
- `cFuncs = 0`.
- `cVars = 0`.
- `cImplTypes = 1`.
- `funcs_off = 0xffff`.
- `vars_off = 0xffff`.
- One implemented-type record at the declared implementation offset.

The implementation record begins with SLTG magic `0x004A`, terminates its linked list with `next=0xffff`, and carries href reference index 0. TypeInfo 16's href table contains:
`*\\R156a*#3`

The imported stdole library at name-table offset `0x156A` is LIBID `00020430-0000-0000-C000-000000000046`; TypeInfo index 3 is `IUnknown`, IID `00000000-0000-0000-C000-000000000046`.

Therefore `IRowCursor` explicitly inherits `IUnknown` and declares no additional methods or properties in this TypeLib.

Reference layout and `SLTG_ImplInfo` interpretation follow Wine 11.0 `SLTG_DoImpls` and `typelib.h`:
- https://fossies.org/linux/misc/wine-11.0.tar.xz/wine-11.0/dlls/oleaut32/typelib.c
- https://fossies.org/linux/misc/wine-11.0.tar.xz/wine-11.0/dlls/oleaut32/typelib.h

## _DMask.DataSource contract

AUD-875/AUD-876 map `_DMask.DataSource` (DISPID 1) to a pointer to local TypeInfo 16, `IRowCursor`. This audit now establishes the complete declared TypeInfo contract: an empty marker interface inheriting IUnknown, with no custom typelib members.

This is a significant boundary:
- The public TypeLib does not describe cursor methods, row navigation, field access, or update operations on IRowCursor.
- Do not invent methods such as MoveNext, GetValue, or Update on this interface.
- The DataSource property can still hold an object implementing IRowCursor, but its operational behavior must be recovered from the OCX implementation, other interface contracts, or observed caller code.
- The property type alone does not prove that GTMaskText performs data binding or persistence. AUD-873 already records that the recovered form designer does not show a DataSource/DataField assignment for these controls.

## Validation and remaining work

- TypeInfo index, name, IID, TYPEKIND and member counts match the AUD-872 TypeInfo inventory.
- The implementation href reference resolves to the stdole IUnknown TypeInfo.
- The SLTG implementation record is linked-list terminated and resolves through the TypeInfo's own href table.
- Existing focused tests remain 22/22 passing; no parser behavior was changed.
- Still open: inspect the OCX's native code or caller-side implementations to identify what the opaque IRowCursor marker represents in practice.
- No binary, recovered form, or project file was modified.
