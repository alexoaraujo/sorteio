# AUD-940 - Semantic candidate for selector 0x8001000D: Enabled

Date: 2027-01-01
Base HEAD: `f60cb36afd1335e6a709b0ba32295626cf83d025`

## Executive result

The selector `0x8001000D` remains an argument to a form accessor, not a raw COM DISPID. However, new cross-control evidence makes **`Enabled` the strongest semantic candidate** for the property ultimately written through the returned wrapper:

- all 54 inventoried selector callsites end in `__vbaLateIdSt` (property-set helper);
- the native argument is Boolean in every case: **36 `VT_BOOL` (0x000B)** and **18 `VT_BYREF|VT_BOOL` (0x400B)**;
- the six designer control families represented in the 54 rows all expose an `Enabled` property in their component TypeLib surface, and the five directly enumerated interfaces use the same DISPID `0xFFFFFDFE` (-514); `Threed.SSCommand` uses the Sheridan3D command/base interface family, where `ISSBase.Enabled` is also `0xFFFFFDFE` (-514);
- `Visible` is not a common property across the six top-level interfaces, while `Enabled` is.

This is a **strong semantic hypothesis, not a confirmed mapping**. The selector remains `0x8001000D`, not `0xFFFFFDFE`; the exact internal form-accessor translation from selector to dispatch member has not been decoded. Do not replace the selector with `Enabled` in recovered source or mark it fully resolved.

## TypeLib cross-control evidence

| Designer control type | Bundled component | Interface evidence | Enabled DISPID |
|---|---|---|---:|
| `Threed.SSCommand` | `ssa3d30.ocx` | Sheridan3D `ISSBase.Enabled` (command interface family) | `0xFFFFFDFE` (-514) |
| `SSDataWidgets_B_OLEDB.SSOleDBCombo` | `ssdw3bo.ocx` | `_DSSDBCombo.Enabled`, BOOL VARDESC | `0xFFFFFDFE` (-514) |
| `TDBDate6Ctl.TDBDate` | `tidate6.ocx` | `ITDBDate.Enabled`, BOOL property pair | `0xFFFFFDFE` (-514) |
| `TDBTime6Ctl.TDBTime` | `titime6.ocx` | `ITDBTime.Enabled`, BOOL property pair | `0xFFFFFDFE` (-514) |
| `TDBNumber6Ctl.TDBNumber` | `tinumb6.ocx` | `ITDBNumber.Enabled`, BOOL property pair | `0xFFFFFDFE` (-514) |
| `TrueOleDBGrid60.TDBGrid` | `todg6.ocx` | `ITrueDBGridCtrl.Enabled`, BOOL VARDESC | `0xFFFFFDFE` (-514) |

For `ISSBase`, the TypeLib exposes getter at vtable offset `0x004C` and setter at `0x0050`; both share DISPID `0xFFFFFDFE`. For `ITDBDate`, `ITDBTime`, and `ITDBNumber`, the getter/setter pair is at `0x0048`/`0x004C`. DataWidgets and TrueDBGrid expose the property as BOOL VARDESC entries.

## Native call-shape evidence

The 54 records in AUD-912 were joined to the external native listing by exact `helper_va`. For each callsite, the nearest preceding Variant type setup was checked in the same procedure body:

- 36 callsites construct a `VT_BOOL` Variant (`0x000B`) by value;
- 18 callsites construct a `VT_BYREF|VT_BOOL` Variant (`0x400B`);
- all 54 pass the returned object through `__vbaObjSet` and then call `__vbaLateIdSt`;
- no selector callsite in this inventory is a getter (`__vbaLateIdLd`).

### `frmProgramacao.Proc_10_17_49E0A0` (MethodLinks alias candidate `Habilitar`)

This procedure contains 22 of the 54 selector writes. It uses the same Boolean input (`arg_C`) across controls from five designer families: date, time, number, combo and command. Four initial controls receive `NOT arg_C` as `VT_BOOL`; the following 18 controls receive `arg_C` as `VT_BYREF|VT_BOOL`. The control set includes `txtDataInicio`, `txtHoraInicio`, `txtDataFim`, `txtHoraFim`, the numeric fields, `cboTipoSerie`, `cboTipoRodada`, date/time fields, `cmdApagar`, `cmdProcessar`, `grd`, `cmdChecaInconsistencia`, and `cmdAtualizar`. This is consistent with a shared enable/disable operation, though the native listing does not name the dispatch member.

## Why the mapping is not yet confirmed

1. `0x8001000D` is pushed before the form accessor call; it is not the TypeLib DISPID `0xFFFFFDFE` passed directly to the late-id helper.
2. The returned wrapper's internal representation and the form accessor's selector translation have not been decoded.
3. A Boolean property setter and a shared `Enabled` DISPID across the component families are strong evidence, but other Boolean members may exist; only an exact accessor/wrapper mapping or runtime-free static implementation proof can close the gap.
4. No COM activation, UI execution, or runtime pointer capture was performed.

## Conclusion

Update the interpretation of `0x8001000D` from an undifferentiated unknown to **`Enabled` - strong candidate, not confirmed**. Keep the selector value and unresolved status in machine-readable ledgers until the form-accessor/wrapper implementation proves the mapping. This preserves evidence without overclaiming.

## Sources

- AUD-912 54-row selector inventory and native listings `frmProgramacao.frm`, `frmSorteioRandomico.frm`.
- `AUD-728-ACCESSOR-CALLSITES-306.csv` and `AUD-726-FORM-METHODLINKS-VA-122.csv` (`0049E0A0`, alias candidate `Habilitar`).
- Bytes-only TypeLib inventory in `build/typelib-selector-8001000d/typelib-members.csv` and `typelib-inventory.json`; the corresponding binary hashes are recorded in AUD-939.


## Automated validation and CI result

The evidence is now guarded by `tools/vb6_form_accessor_selector_audit.py` and `tools/tests/test_vb6_form_accessor_selector_audit.py`. The validator checks the 54 selector rows, the 36/18 Boolean Variant split, the six designer-type counts, absence of `0x8001000D` as a direct TypeLib DISPID, and the six `Enabled` TypeLib mappings.

- Focused regression tests: 3 passed.
- Complete `tools/tests` suite: **179 passed**, 0 failures.
- GitHub Actions workflow `VB6 TypeLib parser validation`: run **53203160683** / run number **361**, conclusion **success**.
- The workflow's AUD-940 validation step passed and reported 54 selector calls, 36 `VT_BOOL`, 18 `VT_BYREF|VT_BOOL`, and six `Enabled` interfaces.
- The same run's TypeLib corpus comprised 1,918 rows from the focused inventory plus 5,522 rows from the broader COM scan.
- Reproducibility artifact: `vb6-typelib-inventory-53203160683-1.zip`, artifact ID `18426362597`, SHA-256 `3bdcc8c2cdb0707c7fa7e16a475ad04de35004859138f42c294d35ca42905501`. It contains `vb6-native-source-evidence/AUD-940-ENABLED-SEMANTIC-CANDIDATE.json` with the machine-readable result.

The successful validator preserves the correct conclusion `ENABLED_STRONG_CANDIDATE_NOT_CONFIRMED`; CI validates the evidence corpus and does not upgrade the semantic hypothesis to a confirmed source-level member mapping.
