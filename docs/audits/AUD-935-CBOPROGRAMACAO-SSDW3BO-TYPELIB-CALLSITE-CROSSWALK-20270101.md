# AUD-935 - cboProgramacao: SSDW3BO TypeLib and native getter callsite crosswalk

Date: 2027-01-01
Form: `frmSorteioRandomico`, ControlInfo ID 42, designer type `SSDataWidgets_B_OLEDB.SSOleDBCombo`.

## 1. Binary / TypeLib identity

Tracked binary `Sorteio/ssdw3bo.ocx`:

- Size: 898,096 bytes.
- SHA-256: `252848027D55415F24BACD84954F920DCFC4423D229824A9777AF460AFB4AADE`.
- LIBID: `4A4AA691-3E6F-11D2-822F-00104B9E07A1`, version 3.0.
- TypeLib parser: `tools/vb6_typelib_inventory.py`, static MSFT resource parsing; no OCX load, registration, COM activation or execution.
- TypeInfos: 92; parsed functions: 266; variables: 653.

Relevant TypeInfos:

| TypeInfo | Index | IID | Contract |
|---|---:|---|---|
| `_DSSDBCombo` | 73 | `4A4AA698-3E6F-11D2-822F-00104B9E07A1` | 35 functions, 85 variables |
| `_DSSDBComboEvents` | 74 | `4A4AA699-3E6F-11D2-822F-00104B9E07A1` | 21 event functions |
| `SSOleDBCombo` | 75 | `4A4AA69A-3E6F-11D2-822F-00104B9E07A1` | coclass with two implemented interfaces |

This TypeLib identity and member inventory were previously established by AUD-480/AUD-481; this audit applies them to the actual `frmSorteioRandomico` getter callsites.

## 2. Form getter slot census

ControlInfo ID 42 gives candidate form getter slot `0x2F8 + 4*42 = 0x3A0`. The complete external `frmSorteioRandomico.frm` listing contains **17** call instructions using `[form_receiver+0x3A0]` (or equivalent register base). This validates that `cboProgramacao` is actively obtained by the native form code; it is not an inventory-only control.

The 17 callsites span:

| Procedure header | Callsite VAs | Count |
|---|---|---:|
| `cmdProgramacao_UnknownEvent_9` | `004B3C04`, `004B3C6D`, `004B3CA5`, `004B3D48` | 4 |
| `cboProgramacao_UnknownEvent_C` | `004AFD91` | 1 |
| `cboProgramacao_UnknownEvent_10` | `004B017E` | 1 |
| `cmdDt_UnknownEvent_9` | `004B179B`, `004B1849` | 2 |
| `Proc_15_19_4BA3C0` (IniciaRodada candidate alias) | `004BBFAE` | 1 |
| `Proc_15_44_4D5EC0` (ProxSorteio candidate alias) | `004D601D`, `004D60CA`, `004D614B` | 3 |
| `Proc_15_46_4D6DA0` | `004D6ED7`, `004D6FF1`, `004D7164`, `004D74B8`, `004D7741` | 5 |

The procedure names `UnknownEvent_*` and `Proc_15_*` are retained; this audit does not invent original VB6 event/method names.

## 3. TypeLib member matches at native callsites

The `_DSSDBCombo` TypeInfo contains these relevant properties:

| Property | DISPID | TypeLib type | Native callsites / helper | Assessment |
|---|---:|---|---|---|
| `DataSourceList` | `0x3F1` | ByRef SAFEARRAY | `004B3C04`, `004D601D`, `004D6ED7`; `__vbaLateIdStAd` | strong member match |
| `Bookmark` | `0x09` | VARIANT | `004AFD91` (`__vbaLateIdCallLd`); `004D60CA`, `004D6FF1` (`__vbaLateIdSt`) | strong member match |
| `Value` | `0x2E` | VARIANT | `004B3C6D`, `004D614B`, `004D7164`, `004D7741`; `__vbaLateIdSt` | strong member match |
| `DroppedDown` | `0x0F` | BOOL | `004B017E`; `__vbaLateIdSt` | strong member match |
| `Text` | `0xFFFFFDFB` (-517) | BSTR | `004B3CA5`, `004B3D48`, `004B179B`, `004B1849`, `004D74B8` | TypeLib-confirmed getter; see AUD-907/AUD-906/AUD-936 |

`DataSourceList`, `Bookmark`, `Value`, and `DroppedDown` are member-level matches because the native code pushes the exact TypeLib DISPID after obtaining the `cboProgramacao` object, and invokes the corresponding late-ID get/set helper.

## 4. Unresolved selectors

- `DISPID 0xFFFFFDFB` (-517) appears at `004B3CA5`, `004B3D48`, `004B179B`, `004B1849`, and `004D74B8` before `__vbaLateIdCallLd`. AUD-907 records all five selectors as `FFFFFDFB`, TypeLib member `Text`, type `BSTR`, `varkind=3`, `var_flags=12`; AUD-906 independently details `004D74B8`. These five callsites are therefore TypeLib-confirmed `Text` getters, subject to the static receiver correlation (ControlInfo ID42 / getter candidate `+0x3A0`), not runtime pointer capture. The earlier `-5` reading in the AUD-935 draft/CSV was a transcription error and is superseded by AUD-907/AUD-906.
- Selector `0x8001000D` at `004BBFAE` is the form-accessor selector class described in AUD-912, not a confirmed `_DSSDBCombo` DISPID. Do not label it `Enabled`, `Text`, or another property without further evidence.

## 5. Relationship to existing audits

- AUD-913 already maps the `Proc_15_44_4D5EC0` subset: `DataSourceList`, `Bookmark`, `Value`, and its Boolean ByRef output used by the `IniciaRodada` gate.
- AUD-935 extends that mapping to the two `cboProgramacao_UnknownEvent_*` handlers, `cmdProgramacao_UnknownEvent_9`, `cmdDt_UnknownEvent_9`, `Proc_15_19_4BA3C0`, and `Proc_15_46_4D6DA0`.
- `pnlTela` (ControlInfo ID 40, derived getter `+0x398`) has zero occurrences in the same complete form listing; see AUD-934.

## 6. Limits

- The TypeLib contract and native DISPIDs are statically correlated; no runtime object pointer identity is claimed.
- The five `Text` getters are resolved by AUD-907/AUD-906. Selector `0x8001000D` at `004BBFAE` remains an unresolved form-accessor selector; it is not assigned a `_DSSDBCombo` member.
- No attempt was made to load the OCX, inspect the live control, execute the application, or query a database.
- No VB6 source or binary was modified.

## Sources

- `Sorteio/ssdw3bo.ocx` (SHA-256 above), static MSFT TypeLib resource.
- `Nova pasta/frmSorteioRandomico.frm`, all 17 `+0x3A0` callsites listed above.
- AUD-480, AUD-481, AUD-482, AUD-912, AUD-913, AUD-898, AUD-899.
