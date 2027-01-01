# AUD-912 - Classification of 0x8001000D as a form-accessor selector

Date: 2027-01-01
Source inventory: `COM_LATEID_CORRELACAO_V2.csv` and the native/decompiled callsite listings.

## 1. Result

The cross-control inventory contains **54** records with immediate value `0x8001000D`, across **2** forms and **6** designer control types.

Counts by form:

- `frmProgramacao`: 25
- `frmSorteioRandomico`: 29

Counts by designer type:

- `SSDataWidgets_B_OLEDB.SSOleDBCombo`: 3
- `TDBDate6Ctl.TDBDate`: 4
- `TDBNumber6Ctl.TDBNumber`: 7
- `TDBTime6Ctl.TDBTime`: 4
- `Threed.SSCommand`: 35
- `TrueOleDBGrid60.TDBGrid`: 1

## 2. Correct interpretation of the instruction sequence

Representative sequences in `frmSorteioRandomico` and `frmProgramacao` have this shape:

1. push immediate `0x8001000D`;
2. call a form method/accessor slot on the containing form object (for example `cboProgramacao` getter candidate `+0x3A0`);
3. pass the returned object through `__vbaObjSet`;
4. invoke `__vbaLateIdSt` on the returned wrapper.

The immediate is therefore consumed as an **argument to the form accessor before the late-id helper**. It is not visibly pushed as a standalone DISPID directly to `__vbaLateIdSt`. The `pushed_id` field in the generated correlator output must be interpreted as an accessor selector for this call shape. The exact property represented by this selector remains unknown.

This correction supersedes prior wording in AUD-904, AUD-905 and AUD-907 that called `0x8001000D` a DISPID. The three SSOleDBCombo rows in AUD-907 are a subset of these 54 selector records.

## 3. Cross-control evidence

The same selector value is used across `Threed.SSCommand`, `SSDataWidgets_B_OLEDB.SSOleDBCombo`, `TDBDate6Ctl.TDBDate`, `TDBTime6Ctl.TDBTime`, `TDBNumber6Ctl.TDBNumber`, and `TrueOleDBGrid60.TDBGrid`. This cross-control reuse is consistent with a shared form-accessor/extender route, but does not prove a particular property such as `Enabled` or `Visible`.

## 4. TypeLib search

No TypeLib member with ID `0x8001000D` was found in the static inventories for:

- `ssdw3bo.ocx` (`_DSSDBCombo` inventory and full TypeLib inventory);
- `ctrlPainel.ocx`;
- `ctrlCartela15.ocx`;
- bundled `msvbvm60.dll` TypeLib inventory (125 TypeInfos, 384 functions, 721 variables).

The `COM_LATEID_CORRELACAO_V2.csv` annotates this case with `extender_property_hypothesis_no_exact_typelib_id`. Treat that as a hypothesis, not a resolved name. Do not rename it to `Enabled`, `Visible`, `Locked`, or another property without an exact interface/member mapping.

## 5. Numeric HRESULT coincidence

Windows defines numeric value `0x8001000D` as `RPC_E_SERVER_CANTMARSHAL_DATA`. In these observed callsites, however, the value is pushed as an argument before the form accessor call; it is not observed as an HRESULT return or an error check. The HRESULT name is therefore a numeric coincidence in this context and must not be used to describe the program's behavior. See Microsoft documentation for [COM error codes](https://learn.microsoft.com/en-us/windows/win32/com/com-error-codes-4).

## 6. Scope and limitations

- The companion CSV preserves all 54 rows, accessor slots, accessor VAs, late-id helper VAs, control identities and the correlator's basis field.
- The exact meaning of the selector remains unresolved. The evidence supports its position in the form-accessor protocol, not the name of the property.
- No runtime COM activation, UI execution, or source/binary modification was performed.

## Sources

- `COM_LATEID_CORRELACAO_V2.csv`, `frmSorteioRandomico.frm`, `frmProgramacao.frm`.
- TypeLib inventories for `ssdw3bo.ocx`, `ctrlPainel.ocx`, `ctrlCartela15.ocx`, and bundled `msvbvm60.dll`.
- AUD-832, AUD-879, AUD-904, AUD-905, AUD-907.


## Follow-up - expanded TypeLib search (AUD-939, 2027-01-01)

A bytes-only scan of nine successfully parsed MSFT TypeLibs from the bundled ActiveX set (421 TypeInfos, 1,778 functions and 2,127 variables) found no exact member DISPID `0x8001000D`. `ISSBase.Enabled` and `_DSSDBCombo.Enabled` are `0xFFFFFDFE` (-514), while `_DSSDBCombo.Text` is `0xFFFFFDFB` (-517), so neither should be conflated with the selector. `gtdate32.ocx` SLTG was subsequently decoded successfully by `winedump-stable` in CI run `53202241212` (39 TypeInfos); neither its decoded `memid` records nor the raw SLTG payload contain `0x8001000D`. The selector remains an internal form-accessor argument with no proven property name. See AUD-939 for hashes and artifact provenance.


## Follow-up - strongest semantic candidate (AUD-940, 2027-01-01)

AUD-940 joins all 54 selector callsites to native Variant construction: 36 `VT_BOOL` and 18 `VT_BYREF|VT_BOOL`, each followed by `__vbaLateIdSt`. All six designer control families expose `Enabled`; the directly mapped component interfaces share DISPID `0xFFFFFDFE` (-514), and Sheridan3D `ISSBase.Enabled` uses the same ID. This makes `Enabled` the strongest semantic candidate for the property set through the wrapper, but not a confirmed mapping because `0x8001000D` remains a form-accessor selector and the selector-to-member translation is not decoded. Keep unresolved status; see AUD-940.
