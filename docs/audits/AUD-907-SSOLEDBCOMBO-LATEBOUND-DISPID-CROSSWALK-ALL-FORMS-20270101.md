# AUD-907 - SSOleDBCombo late-bound DISPID crosswalk across forms

Date: 2027-01-01
Tracked OCX: `Sorteio/ssdw3bo.ocx` (identity and TypeLib inventory established in AUD-906).
Default dispatch interface: `_DSSDBCombo`, IID `4A4AA698-3E6F-11D2-822F-00104B9E07A1`.

## 1. Result

The static `COM_LATEID_CORRELACAO_V2.csv` inventory contains **27** rows associated with `SSDataWidgets_B_OLEDB.SSOleDBCombo` / `_DSSDBCombo` across `frmProgramacao` and `frmSorteioRandomico`. Comparing each pushed member selector against the current tracked OCX's parsed `_DSSDBCombo` VARDESC inventory resolves **24 of 27** property names and types. The remaining **3** rows use form-accessor selector `0x8001000D`. It is passed before the accessor call, not as a standalone DISPID to `__vbaLateIdSt`; no matching `_DSSDBCombo` TypeLib member exists, and the exact property remains unresolved (AUD-912).

Counts by TypeLib member:

- `Bookmark`: 3
- `DataSourceList`: 3
- `DroppedDown`: 2
- `Text`: 5
- `UNRESOLVED_SELECTOR_0x8001000D`: 3
- `Value`: 11

Counts by form:

- `frmProgramacao`: 10
- `frmSorteioRandomico`: 17

## 2. TypeLib-confirmed members

| Member | DISPID | TypeLib data type | `varkind` | `var_flags` |
|---|---:|---|---:|---:|
| `DataSourceList` | `0x3F1` | `ByRef SAFEARRAY(0x190)` | 3 | 0 |
| `Bookmark` | `0x09` | `VARIANT` | 3 | 0 |
| `Value` | `0x2E` | `VARIANT` | 3 | 60 |
| `Text` | `0xFFFFFDFB` (-517) | `BSTR` | 3 | 12 |
| `DroppedDown` | `0x0F` | `BOOL` | 3 | 0 |

The five names and types are direct matches between the pushed DISPIDs in the late-bound call inventory and the VARDESC entries parsed from `_DSSDBCombo`. This upgrades the `prior_candidate` labels in the generated correlator output for these rows to TypeLib-confirmed member identities. The inner descriptor `0x190` of `DataSourceList` is not expanded beyond `ByRef SAFEARRAY(0x190)`.

## 3. Receiver/control correlation

| Form | Control | ControlInfo ID | Getter slot candidate | Designer type |
|---|---|---:|---:|---|
| `frmProgramacao` | `cboTipoRodada` | 29 | `+0x36C` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` |
| `frmProgramacao` | `cboTipoSerie` | 30 | `+0x370` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` |
| `frmSorteioRandomico` | `cboProgramacao` | 42 | `+0x3A0` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` |

The crosswalk uses the ControlInfo name/type, the computed getter-slot candidate, the PE call shape, and the existing AUD-728 accessor rows. This is a strong static structural correlation; it is not a runtime observation of the object pointer returned by the getter.

## 4. Coverage by procedure

- `frmProgramacao`: `cmdProcessar_UnknownEvent_9`, `Form_Load`, `Form_Unload`, `cboTipoRodada_UnknownEvent_10`, and two `Proc_10_17_49E0A0` late-bound calls.
- `frmSorteioRandomico`: `cmdProgramacao_UnknownEvent_9`, `cboProgramacao_UnknownEvent_C`, `cboProgramacao_UnknownEvent_10`, `cmdDt_UnknownEvent_9`, `Proc_15_44_4D5EC0` (`ProxSorteio` alias candidate), and `Proc_15_46_4D6DA0` (`ProximaProgramacao` alias candidate), plus one unresolved call in `Proc_15_19_4BA3C0`.

The confirmed `DroppedDown` calls are `00490C5E` (`cboTipoRodada`) and `004B017E` (`cboProgramacao`). The `Value` calls in `frmProgramacao` are mapped to the `VARIANT` property; the `DataSourceList`, `Bookmark`, `Value` and `Text` calls in `frmSorteioRandomico` are likewise mapped to their exact TypeLib members.

## 5. Unresolved form-accessor selector 0x8001000D

Three selector uses remain unmatched to the `_DSSDBCombo` TypeLib:

- `frmProgramacao.Proc_10_17_49E0A0`, `cboTipoSerie` (accessor `0049E50F`).
- `frmProgramacao.Proc_10_17_49E0A0`, `cboTipoRodada` (accessor `0049E5DB`).
- `frmSorteioRandomico.Proc_15_19_4BA3C0`, `cboProgramacao` (accessor `004BBFAE`).

Do not infer `Enabled`, `Visible`, or another member from the Boolean payload. The selector may belong to a shared extender/accessor route, but this is not proven. Its use is analyzed across 54 calls in AUD-912; this audit does not identify the property name.

## 6. Reproducibility and limits

- Binary identity, LIBID, IID, CLSID and TypeLib parser counts are recorded in AUD-906. The current file is 898,096 bytes, SHA-256 `252848027D55415F24BACD84954F920DCFC4423D229824A9777AF460AFB4AADE`.
- The TypeLib was read statically by `tools/vb6_typelib_inventory.py`; no OCX load, registration, activation or application execution occurred.
- Procedure/event labels such as `UnknownEvent_9` remain decompiler work labels. MethodLinks aliases such as `ProxSorteio` and `ProximaProgramacao` remain candidates.
- The complete per-call evidence is in the companion CSV. No generated `COM_LATEID_CORRELACAO_V2.csv` or original VB6 source was modified.

## Sources

- `Sorteio/ssdw3bo.ocx`, `tools/vb6_typelib_inventory.py`, `COM_LATEID_CORRELACAO_V2.csv`, `OBJECTINFO_CONTROLES_COMPLETO.csv`, `AUD-728-ACCESSOR-CALLSITES-306.csv`.
- AUD-778, AUD-781 (size correction), AUD-874, AUD-906.
