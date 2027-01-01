# AUD-874 - SSDW3BO SSOleDBCombo TypeLib and form correlation

Date: 2027-01-01
Project: Sorteio Decompiler (online bingo game)
Scope: static PE/TypeLib inventory and VB6 source cross-reference. No OCX activation, registration or execution.

## Binary and VBP reference

- Tracked binary: `Sorteio/ssdw3bo.ocx`.
- Size: 898,096 bytes.
- SHA-256: `252848027D55415F24BACD84954F920DCFC4423D229824A9777AF460AFB4AADE`.
- The local Gerencial VBP reference is `Object={4A4AA691-3E6F-11D2-822F-00104B9E07A1}#3.0#0; ssdw3bo.ocx`.
- The embedded TypeLib is MSFT format, resource path 1033, RVA 729,088, file offset 747,080, size 98,176 bytes.
- TypeLib LIBID: `4A4AA691-3E6F-11D2-822F-00104B9E07A1`. The VBP LIBID matches exactly; VBP version is 3.0.
- Static inventory: 92 TypeInfos, 266 functions and 653 variables across the library.

## Relevant TypeInfos

| TypeInfo | Name | Identifier | Members |
|---:|---|---|---:|
| 73 | `_DSSDBCombo` | IID `4A4AA698-3E6F-11D2-822F-00104B9E07A1` | 35 functions, 85 variables |
| 74 | `_DSSDBComboEvents` | IID `4A4AA699-3E6F-11D2-822F-00104B9E07A1` | 21 events |
| 75 | `SSOleDBCombo` | CLSID `4A4AA69A-3E6F-11D2-822F-00104B9E07A1` | coclass |

## Resolved member contracts

- `_DSSDBCombo.Value`: DISPID 46 (`0x0000002E`), VARIANT.
- `_DSSDBCombo.Text`: DISPID -517 (`0xFFFFFDFB`), BSTR.
- `_DSSDBComboEvents.CloseUp`: DISPID 2, no parameters.
- `_DSSDBComboEvents.Change`: DISPID 3, no parameters.
- `_DSSDBComboEvents.KeyPress`: DISPID -603 (`0xFFFFFDA5`), parameter `KeyAscii` as ByRef I2.

## VB6 form correlations

- `frmNovaOcorPadrao.frm` declares `cboTipoOcor` as `SSDataWidgets_B_OLEDB.SSOleDBCombo`.
- In `cmdOK_Click` (VA `00638040`), the form accessor at `+0x30C` retrieves this combo; DISPID `0x2E` is read and the resulting VARIANT is assigned to the data object's `TipoOcor` property. The TypeLib now resolves this member to `SSOleDBCombo.Value`.
- `frmNovaOcor.frm` declares `cboOcorrencia` using the same coclass.
- The reconstructed procedure labels `cboOcorrencia_UnknownEvent_C`, `cboOcorrencia_UnknownEvent_D` and `cboOcorrencia_UnknownEvent_10` contain the event literals `cboOcorrencia_CloseUp`, `cboOcorrencia_Change` and `cboOcorrencia_KeyPress`. These map to the TypeLib events and DISPIDs above. The generated UnknownEvent labels are not asserted to be original procedure names.
- In `frmNovaOcor.cmdConfirmar_Click`, form accessor `+0x328` and DISPID `-517` read `cboOcorrencia.Text` (BSTR), and that text is concatenated into the `Cd_Ocor` position of the `Ocorrencias` INSERT. No DISPID 46 `Value` read was identified in that handler; the `Value` property is not assumed to be used there.

## Validation and limits

The existing MSFT TypeLib inventory workflow already scans `ssdw3bo.ocx`. The workflow now asserts its LIBID, the three TypeInfo identifiers, Value/Text DISPIDs and the CloseUp/Change/KeyPress event contracts. The form files remain local and untracked; no designer was rewritten.

This confirms TypeLib identity and member metadata, not runtime control behavior, form rendering, data persistence or the semantics of every indirect COM call.
