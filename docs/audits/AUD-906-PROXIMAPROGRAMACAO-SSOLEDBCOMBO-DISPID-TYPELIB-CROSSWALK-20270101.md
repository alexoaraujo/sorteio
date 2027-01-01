# AUD-906 - ProximaProgramacao: SSOleDBCombo TypeLib and late-bound property crosswalk

Date: 2027-01-01
Native procedure: `frmSorteioRandomico.Proc_15_46_4D6DA0` (entry `004D6DA0`).
MethodLinks alias: `ProximaProgramacao` (candidate; retain the native `Proc_15_*` symbol).
Tracked OCX: `Sorteio/ssdw3bo.ocx`.

## 1. Reproducible TypeLib identity

The current tracked OCX is 898,096 bytes, SHA-256 `252848027D55415F24BACD84954F920DCFC4423D229824A9777AF460AFB4AADE`, Git blob `bd35688410c699c0b4c45def08c893efc27fcb65`. `git cat-file -s` confirms the blob size is 898,096 bytes. The static command `python tools/vb6_typelib_inventory.py --binary "DataWidgets=Sorteio\ssdw3bo.ocx" --out <temporary-directory>` reads the embedded MSFT TypeLib without loading or registering the OCX and reports 92 TypeInfos, 266 functions and 653 variables. `_DSSDBCombo` has 35/35 functions and 85/85 variables parsed.

TypeLib identity (from AUD-874 and the current inventory):

- LIBID `4A4AA691-3E6F-11D2-822F-00104B9E07A1`, version 3.0.
- `_DSSDBCombo` IID `4A4AA698-3E6F-11D2-822F-00104B9E07A1`.
- `SSOleDBCombo` coclass CLSID `4A4AA69A-3E6F-11D2-822F-00104B9E07A1`.
- ControlInfo identifies `cboProgramacao` as ID 42, designer type `SSDataWidgets_B_OLEDB.SSOleDBCombo`, getter-slot candidate `+0x3A0`.

The inventory identifies the following `VARDESC` entries on `_DSSDBCombo`:

| Member | DISPID | TypeLib data type | `varkind` | `var_flags` |
|---|---:|---|---:|---:|
| `DataSourceList` | `0x000003F1` | `ByRef SAFEARRAY(0x190)` | 3 | 0 |
| `Bookmark` | `0x00000009` | `VARIANT` | 3 | 0 |
| `Value` | `0x0000002E` | `VARIANT` | 3 | 60 |
| `Text` | `0xFFFFFDFB` (-517) | `BSTR` | 3 | 12 |

The `SAFEARRAY(0x190)` inner descriptor is preserved as emitted by the static parser; this audit does not assign an undocumented element structure. The member names and DISPIDs are now TypeLib-confirmed, not merely correlator guesses. This extends AUD-874 (which already established `Value` and `Text`) and resolves the candidate-only status for `DataSourceList` and `Bookmark` in AUD-778 for these four members.

## 2. Native callsite crosswalk in ProximaProgramacao

The five `cboProgramacao` accessors in `Proc_15_46_4D6DA0` are recorded in AUD-728 with `arg8_pattern`, validated call opcodes and ControlInfo candidate ID 42. The native receiver remains a static structural correlation, not a runtime pointer capture. With the TypeLib identity above, the late-bound member names at the matching callsites resolve as follows:

| Accessor VA | DISPID push / helper | Confirmed member | Use in the procedure |
|---|---|---|---|
| `004D6ED7` | `0x3F1`, `__vbaLateIdStAd` at `004D6EE9` | `DataSourceList` | assign the data-source list held via form field `+0x68` |
| `004D6FF1` | `0x09`, `__vbaLateIdSt` at `004D7003` | `Bookmark` | assign the bookmark obtained from the ADO recordset |
| `004D7164` | `0x2E`, `__vbaLateIdSt` at `004D7176` | `Value` | assign the `ID_Programacao` field value |
| `004D74B8` | `0xFFFFFDFB`, `__vbaLateIdCallLd` at `004D74CE` | `Text` | read the selected display text as BSTR |
| `004D7741` | `0x2E`, `__vbaLateIdSt` at `004D7753` | `Value` | fallback path sets the combo value to zero |

The `Bookmark` setter is preceded by a call through the recordset interface slot `+0x38`; the returned bookmark VARIANT is passed to the combo's `Bookmark` property. The `ID_Programacao` field is looked up by name and its `Field.Value` is used for the combo `Value` setter. The `Cd_Rodada` field is also read and stored as a 16-bit value in form field `+0x66`; the `ID_Programacao` value is stored in form field `+0x60`.

## 3. Text-to-date and next-program label

The `Text` getter at `004D74B8` returns a BSTR. The code moves that string to a local and calls `__vbaDateStr` at `004D74EA`; the resulting date/time is stored as an eight-byte date in `Me+0x44` at `004D74F3`. This is direct evidence that this selected combo text is parsed as the next scheduled date/time, not evidence that it is a free-form program description.

The routine then obtains `lblProxSorteio` (ControlInfo ID 9, `VB.Label`, getter candidate `+0x31C`) and builds its Caption from:

- prefix `Pr?x `;
- `Me+0x44` formatted as `dd/mm`;
- separator ` - `;
- the same date/time formatted as `hh:mm:ss`.

The assembled string is assigned through `VB6._Label.put_Caption` at `004D7664`. The format strings and prefix are direct PE string references. The routine's fallback/error branch sets combo `Value=0`, resets form fields `+0x66` and `+0x60` to zero, stores the current date in `Me+0x44`, and writes the `Pr?x ` prefix to `lblProxSorteio`.

## 4. Evidence boundaries

- The TypeLib member names and DISPIDs are confirmed for `_DSSDBCombo`; the receiver-to-`cboProgramacao` mapping is supported by ControlInfo ID 42, the `+0x3A0` getter pattern and the five PE-validated accessors, but is not a runtime pointer observation.
- The `DataSourceList` element descriptor `0x190` is not expanded beyond the parser's `ByRef SAFEARRAY` representation.
- The `ProximaProgramacao` method name remains a MethodLinks alias candidate; preserve `Proc_15_46_4D6DA0` as the native identifier.
- The date parse is established by `__vbaDateStr` and the store to `Me+0x44`; the exact business meaning of form fields `+0x60` and `+0x66` beyond their source fields is not extended here.
- No OCX activation, COM registration, application execution, or designer/source rewrite was performed.

## 5. Artifact-size correction

AUD-781 records 913,066 bytes for Git blob `bd35688410c699c0b4c45def08c893efc27fcb65`. The current tracked file, `Get-FileHash`, `git hash-object`, and `git cat-file -s` agree on the same blob identity and 898,096-byte size. The 913,066 figure is therefore incorrect for this tracked blob and is superseded by 898,096; the TypeLib inventory counts remain 92 TypeInfos, 266 functions and 653 variables.

## Sources

- `Sorteio/ssdw3bo.ocx`, `tools/vb6_typelib_inventory.py`, `OBJECTINFO_CONTROLES_COMPLETO.csv`, `COM_LATEID_CORRELACAO_V2.csv`, `AUD-728-ACCESSOR-CALLSITES-306.csv`.
- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`, `Proc_15_46_4D6DA0`.
- AUD-478, AUD-480, AUD-481, AUD-482, AUD-778, AUD-781, AUD-874 and AUD-728.


### Member-selector call protocol

The numeric member ID is pushed as a selector to the form accessor slot before `__vbaObjSet`; the late-id helper then operates on the returned property wrapper. It is not a standalone DISPID argument pushed directly to the helper.


### Caller from CancelarRodada (AUD-918)

`Proc_15_18_4B0730` invokes this procedure through form slot `+0x7C8` at `004B0D86`; AUD-726 maps the slot to target `004D6DA0` with `target_entry_match=SIM`. The call precedes the `sp_InterrompeRodada` binder at `004B0D9A`. The alias `ProximaProgramacao` remains a candidate because MethodLinks `name_match_status` is divergent.
