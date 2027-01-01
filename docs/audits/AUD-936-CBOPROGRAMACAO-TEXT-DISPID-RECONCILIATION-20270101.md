# AUD-936 - Reconciliation of cboProgramacao Text selectors in AUD-935

Date: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Base HEAD before this audit: `33604ec83bf588543ca2711bfdb586d5b3fd23ac`

## Finding

The first version of AUD-935 incorrectly transcribed five selectors as `-5` (`0xFFFFFFFB`) and consequently marked them unresolved/not `Text`. The source crosswalk in AUD-907 records all five callsites with pushed selector `FFFFFDFB`, TypeLib member `Text`, type `BSTR`, `varkind=3`, `var_flags=12`, and `TYPELIB_CONFIRMED`. AUD-906 independently documents the `004D74B8` callsite and the `_DSSDBCombo.Text` VARDESC (`DISPID 0xFFFFFDFB`, -517, BSTR). The five callsites are therefore resolved as `Text` getters, not `DISPID -5`.

| Accessor VA | Procedure | Selector | Member | Result type | Supporting record |
|---|---|---:|---|---|---|
| `004B3CA5` | `cmdProgramacao_UnknownEvent_9` | `0xFFFFFDFB` (-517) | `Text` | BSTR | AUD-907 row; AUD-728 receiver/accessor; TypeLib |
| `004B3D48` | `cmdProgramacao_UnknownEvent_9` | `0xFFFFFDFB` (-517) | `Text` | BSTR | AUD-907 row; AUD-728 receiver/accessor; TypeLib |
| `004B179B` | `cmdDt_UnknownEvent_9` | `0xFFFFFDFB` (-517) | `Text` | BSTR | AUD-907 row; AUD-728 receiver/accessor; TypeLib |
| `004B1849` | `cmdDt_UnknownEvent_9` | `0xFFFFFDFB` (-517) | `Text` | BSTR | AUD-907 row; AUD-728 receiver/accessor; TypeLib |
| `004D74B8` | `Proc_15_46_4D6DA0` | `0xFFFFFDFB` (-517) | `Text` | BSTR | AUD-907 row and detailed AUD-906 |

## Corrected interpretation

- AUD-935 CSV and prose are corrected: the five selectors now use `0xFFFFFDFB`, member `Text`, type `BSTR`.
- `004D74B8`'s use remains detailed in AUD-906: returned BSTR is passed to `__vbaDateStr`, then stored as a date/time in `Me+0x44`.
- The other four callsites are member-confirmed by AUD-907 and statically associated with `cboProgramacao` through ControlInfo ID42, designer type `SSDataWidgets_B_OLEDB.SSOleDBCombo`, getter candidate `+0x3A0`, and callsite evidence. No runtime pointer capture is claimed.
- `0x8001000D` at `004BBFAE` remains a form-accessor selector, not a proven `_DSSDBCombo` DISPID/member.
- This correction changes documentation only; no VB6 source, executable, OCX, or runtime artifact is modified.

## Validation

Cross-check inputs: `AUD-907-SSOLEDBCOMBO-LATEBOUND-DISPID-CROSSWALK-ALL-FORMS-20270101.csv`, `AUD-906-PROXIMAPROGRAMACAO-SSOLEDBCOMBO-DISPID-TYPELIB-CROSSWALK-20270101.md`, `AUD-728-ACCESSOR-CALLSITES-306.csv`, and the parsed `_DSSDBCombo` TypeLib inventory for tracked `Sorteio/ssdw3bo.ocx`.

The five target rows in the corrected AUD-935 CSV must all contain `0xFFFFFDFB,Text,BSTR`; the selector `0x8001000D` is intentionally unchanged.
