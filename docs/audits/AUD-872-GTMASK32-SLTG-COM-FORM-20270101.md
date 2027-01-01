# AUD-872 - GTMask32 SLTG static extraction and COM reconciliation

Date: 2027-01-01
Project: Sorteio Decompiler (online bingo game)
Scope: static inspection of PE resources, VB6 project/designer metadata and TypeLib dumps. No OCX registration, COM activation, executable launch or database execution.

## Git baseline and preservation

- Repository: `alexoaraujo/sorteio`
- Working branch: `reconstruction/vb6-source-parser-20261230`
- Initial local/remote HEAD before this audit: `d97916e561fb56d8f8b5572473fac36a2bb84348`
- Initial tracked modifications: none.
- Original untracked source/resource files preserved: 215 (203 under `reconstruction/gerencial`, 12 under `reconstruction/sorteio_vb6`). Test-generated Python cache files were also left untouched.
- No changes to `main`.

## Original GTMask32 binary and extracted SLTG

- Original path: `D:\PROJETO-AUDITORIA\original\Loto\Gerencial\Gerencial\gtmask32.ocx`
- Size: 152,544 bytes.
- SHA-256: `3A902DDA2BBF6103B4164A4E17F3490662CDA60DE103FD660BABE38A23D0A79D`.
- Static PE inventory: zero MSFT resources and one SLTG resource, resource path `1033`, RVA `126976`, file offset `119576`, size `18868`.
- Extracted payload SHA-256: `129623E099225137F0FAA6AA47B5EC7468DE6E9F886EC73B1479A1454D8110D5`.
- Reproducible ASCII Base64 fixture: `decompiler/15_SORTEIO_EXE/03_CONTRATOS/GTMask32-SLTG-RESOURCE-20270101.b64`.

## SLTG TypeLib identity recovered by winedump-stable

GitHub Actions run 347, commit `5d597eb8a822d637d1e030dc7ff744a2f7de0fa8`, completed successfully with 106/106 steps. `winedump-stable` 9.0 decoded the extracted payload statically.

- Library name: `GreenTree Masked Text Control`.
- LIBID: `AE34E620-D33A-11CF-907D-444553540000`.
- TypeLib version: `1.0`; LCID `0x0409`; `syskind=1` (32-bit Windows).
- 20 TypeInfos.
- TypeInfo 16: `IRowCursor`, IID `9F6AA700-D188-11CD-AD48-00AA003C9CB6`.
- TypeInfo 17: dispatch interface `_DMask` (the dump's name-table entry contains two escaped prefix bytes), IID `AE34E621-D33A-11CF-907D-444553540000`; 14 functions and 83 variables declared.
- TypeInfo 18: event interface `_DMaskEvents`, IID `AE34E622-D33A-11CF-907D-444553540000`; 23 functions/events declared.
- TypeInfo 19: coclass `GTMaskText`, CLSID `AE34E623-D33A-11CF-907D-444553540000`.
- Name table includes `Text`, `InputMask`, `DataSource`, `DataField`, `Change`, `BeforeUpdate`, `AfterUpdate`, `OnValidate`, `DataError`, `KeyDown`, `KeyPress`, `KeyUp`, `MouseDown`, `MouseMove`, `MouseUp`, `Click` and `DblClick`.
- The winedump audit reports zero explicit `vtblpos` records for this SLTG payload. Identity and TypeInfo inventory are recovered; individual member-to-DISPID/signature/vtable-offset mapping remains open.
- SHA-256 of the archived winedump text: `371DEEBA117317746A5E71C29EAA471AE252F2AD4DB57E0044E8E50F90BF4FDC` (4,451 lines).

## VB6 project and designer reconciliation

- `reconstruction/gerencial/Project.vbp` and `frmNovaOcorPadrao.frm` contain a null GUID and blank version for `gtmask32.ocx`.
- In the VB6 `Object=` reference, the GUID is the TypeLib LIBID, not the coclass CLSID. The evidence-based candidate replacement is LIBID `AE34E620-D33A-11CF-907D-444553540000`, version `1.0`.
- The coclass CLSID `AE34E623-D33A-11CF-907D-444553540000` must not be substituted for the LIBID in the `Object=` reference.
- No local `.vbp` or `.frm` source was modified. The candidate correction is documented only; apply it later in a separate controlled variant after designer/resource reconciliation.

## Confirmed use in VB6 forms

- `frmNovaOcorPadrao.frm` declares `GTMaskText.GTMaskText txtCodigo` and `GTMaskText.GTMaskText txtDescricao`.
- `txtDescricao_UnknownEvent_13`, VA `0063A370`, contains the literal `txtDescricao_Change`; `UnknownEvent_13` remains a generated label, not a recovered original procedure name/signature.
- The handler tests a string length and performs a late-bound Boolean-like assignment (`-1`/`0`). The target member is not identified.
- `cmdOK_Click`, VA `00638040`, prepares late-bound assignments to `Cd_Ocor`, `descricao` and `TipoOcor`. It does not contain a direct SQL INSERT/UPDATE/DELETE; persistence appears delegated, but the data object's COM contract and final persistence are not proven.
- `txtCodigo` is present in the designer without an explicit textual handler in this form; indirect access is not excluded.

## Separate ActiveReports reconciliation

- `arviewer.ocx` is a separate dependency; its TypeLib LIBID is `698E14D0-8B82-11D1-8B57-00A0C98CD92B`.
- `frmViewer.frm` declares `DDActiveReportsViewerCtl.ARViewer arv`.
- Calls at `+0x1C` and `+0x44` in the inspected `OpArqSalvar_Click` sample are made on objects obtained through `rtcErrObj`; they are not assigned to `IARViewer`.

## Validation and remaining work

- Local focused tests: 17/17 passed (`test_vb6_sltg_typelib_audit` and `test_vb6_typelib_inventory`).
- GitHub Actions run 347: 106/106 passed, including SLTG decode, OLEPRO SLTG ledger and independent MSVBVM60 TypeLib cross-check.
- The workflow now validates the GTMask32 LIBID, IRowCursor IID, dispatch IID, event IID, coclass CLSID, TypeLib version/LCID, TypeInfo counts and member-count fields.
- Still open: decode individual SLTG member records to associate member names, DISPIDs, invocation kinds, signatures, parameter types and vtable offsets. Do not assign native offsets `+0x314` or `+0x318` to `_DMask` without proving receiver identity.
- Keep all local untracked files intact; no OCX activation/registration, binary execution or SQL execution.

## Member-level SLTG extraction

A targeted, hash-pinned parser was added at `tools/vb6_gtmask32_sltg_members.py`. It follows the SLTG function, variable, parameter and type-descriptor layouts documented by Wine's `SLTG_DoFuncs`, `SLTG_DoVars` and `SLTG_DoElem` implementation and the corresponding `SLTG_Function`/`SLTG_Variable` structures. This is intentionally scoped to the exact GTMask32 payload SHA-256 above; it is not represented as a general-purpose SLTG parser.

The parser recovered and validates:

- 14 dispatch methods: `AutoCorrectAdd`, `AutoCorrectRead`, `AutoCorrectDelete`, `AutoCorrectUpdate`, `AutoCorrectWrite`, `DoAutoCorrect`, `DoEllipsesClick`, `Undo`, `Copy`, `Paste`, `Cut`, `Delete`, `Validate`, `AboutBox`.
- 23 events: `Click`, `DblClick`, `Error`, `KeyDown`, `KeyPress`, `KeyUp`, `MouseDown`, `MouseMove`, `MouseUp`, `BeforeLostFocus`, `Change`, `AutoCorrection`, `AfterUpdate`, `EllipsesClick`, `ToolTipBegin`, `ToolTipEnd`, `SmartEntryUpdate`, `StatusBarUpdate`, `InvalidChar`, `DataError`, `DataRead`, `BeforeUpdate`, `OnValidate`.
- 83 dispatch properties, with names, DISPIDs, basic VARTYPEs, pointer markers and user-defined type-reference indexes. The DataSource property reference index 5 resolves through the dispatch href table to local TypeInfo 16, IRowCursor (IID 9F6AA700-D188-11CD-AD48-00AA003C9CB6); other user-defined references remain unresolved.
- Every method/event record has raw `vtblpos=0xffff`, consistent with dispatch members; these records do not provide direct native vtable offsets.

Important property/event correlation:

- `_DMask.InputMask`: DISPID 2, BSTR.
- `_DMask.Change`: event DISPID 2, no parameters.
- `_DMask.Text`: DISPID -517, BSTR.
- `_DMask.MaxLength`: DISPID 31, I2.
- `_DMask.DataField`: DISPID 32, BSTR.
- `_DMask.DataSource`: DISPID 1, pointer to user-defined local TypeInfo 16 `IRowCursor` (href-table reference index 5).
- `_DMask.DataChanged`: DISPID 33, BOOL.
- `_DMask.BeforeUpdate`: event DISPID 13, parameters `NewValue` and `Cancel`.
- `_DMask.OnValidate`: event DISPID 14, parameters `Text` and `Valid`.

The literal `txtDescricao_Change` in the reconstructed form handler now correlates with the TypeLib event `_DMaskEvents.Change` (DISPID 2). The identical numeric DISPID on `InputMask` belongs to the separate dispatch interface and is not a collision.

Durable generated inventories:
- `docs/audits/gtmask32-member-inventory/gtmask32-member-inventory.csv`
- `docs/audits/gtmask32-member-inventory/gtmask32-member-inventory.json`

The CI workflow regenerates both inventories from the restored SLTG payload and compares CSV rows and JSON structure with committed evidence, ignoring platform line-ending differences. Five focused unit tests cover counts, member names/DISPIDs, event contracts, selected property types including the `DataSource` to `IRowCursor` reference, dispatch vtable markers, raw parameter flags and payload integrity. `PARAMFLAG_NONE` is retained as a raw COM flag; it is not reinterpreted as an IN/OUT direction.

References for the binary structure interpretation: Wine 11.0 `dlls/oleaut32/typelib.c` (SLTG function/variable/type parsing), `dlls/oleaut32/typelib.h` and `tools/widl/write_sltg.c`.

## Source-to-TypeLib member correlation in frmNovaOcorPadrao

- In txtDescricao_UnknownEvent_13 (VA 0063A370), the form object accessor at +0x314 is called with DISPID -517. The returned control object is then passed to __vbaLateIdCallLd and its BSTR length is tested by __vbaLenBstr. TypeLib maps DISPID -517 to _DMask.Text.
- The literal txtDescricao_Change in the same handler maps to _DMaskEvents.Change, DISPID 2, no parameters.
- The +0x314 and +0x318 calls are methods on the VB6 form object used to retrieve control objects; they are not GTMaskText vtable slots. All GTMask dispatch/event function records have raw vtblpos 0xffff.
- In cmdOK_Click (VA 00638040), the form accessor at +0x310 is used with DISPID -517 to read txtCodigo.Text; the resulting value is assigned to the data object's Cd_Ocor property through a late-bound property setter at +0x100.
- The form accessor at +0x314 retrieves the txtDescricao control object; the data object's descricao property is then assigned through the same late-bound setter. The exact coercion/default-property sequence is not fully decoded, although the same control's Text property is explicitly read and cleared elsewhere in this handler.
- The accessor at +0x30C retrieves cboTipoOcor; DISPID 0x2E (46) is read and assigned to the data object's TipoOcor property. The SSOleDBCombo TypeLib has not yet been reconciled, so the semantic name of DISPID 46 remains unresolved.
- After these assignments, the data object receives an indirect call at vtable offset +0xAC with HRESULT checking. Its method name and persistence semantics remain unknown. The handler later clears txtCodigo.Text and txtDescricao.Text using DISPID -517.
- The txtDescricao_Change handler also calls form accessor +0x318 and late-sets a Boolean-like value on the returned object. The target control/property is not identified; do not assume it is cmdOK.Enabled.
