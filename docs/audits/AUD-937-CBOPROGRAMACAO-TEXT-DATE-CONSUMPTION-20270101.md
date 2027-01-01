# AUD-937 - cboProgramacao.Text: date/time consumption across handlers

Date: 2027-01-01
Form: `frmSorteioRandomico`; ControlInfo ID 42; designer type `SSDataWidgets_B_OLEDB.SSOleDBCombo`; getter candidate `+0x3A0`.

## Finding

The five TypeLib-confirmed `_DSSDBCombo.Text` getters resolved in AUD-936 are not arbitrary display-text reads. Four have additional call-flow evidence showing text validation and conversion to a VB6 Date; the fifth (`004D74B8`) was already mapped in AUD-906. In three independent procedures, the selected combo text is consumed as a date/time and stored or compared against form field `Me+0x44`. This supports interpreting the combo's displayed text as the scheduled program date/time in these flows, while preserving the static receiver-correlation limitation.

| Getter VA | Native procedure | Immediate data flow | Supported role |
|---|---|---|---|
| `004B3CA5` | `cmdProgramacao_UnknownEvent_9` | `_DSSDBCombo.Text` BSTR -> `__vbaStrVarMove` -> `rtcTrimVar`; result compared against empty BSTR at `00418F58` using `__vbaVarTstNe` | tests whether selected text is non-empty before continuing |
| `004B3D48` | `cmdProgramacao_UnknownEvent_9` | `_DSSDBCombo.Text` BSTR -> `__vbaStrVarMove` -> `__vbaDateStr`; resulting date stored to `Me+0x44` | parses selected combo text as date/time and updates form schedule date |
| `004B179B` | `cmdDt_UnknownEvent_9` | `_DSSDBCombo.Text` BSTR -> `__vbaStrVarMove` -> `__vbaDateStr`; FPU comparison against `Me+0x44` | compares selected combo date/time with current form date/time |
| `004B1849` | `cmdDt_UnknownEvent_9` | `_DSSDBCombo.Text` BSTR -> `__vbaStrMove` -> `__vbaDateStr`; result stored to `Me+0x44` | writes selected date/time to form state when the preceding comparison branch requires it |
| `004D74B8` | `Proc_15_46_4D6DA0` | `_DSSDBCombo.Text` BSTR -> `__vbaStrMove` -> `__vbaDateStr`; result stored to `Me+0x44` | parses the next-program schedule text; detailed in AUD-906 |

## Procedure-level details

### `cmdProgramacao_UnknownEvent_9` (`004B3B00`)

At `004B3CA5`, the getter result is copied into a local string, trimmed with `rtcTrimVar`, and compared for inequality with the empty BSTR reference `00418F58`. If the text is non-empty, the branch reaches `004B3D48`, obtains `Text` again, converts it with `__vbaDateStr`, and stores the resulting OLE Automation Date in `Me+0x44`. The first getter is therefore a non-empty guard; the second is the date conversion consumed by form state.

### `cmdDt_UnknownEvent_9` (`004B1690`)

At `004B179B`, the getter result is converted with `__vbaDateStr` and compared by x87 floating-point comparison against the existing `Me+0x44`. If the comparison takes the update branch, `004B1849` obtains `Text` again, parses it with `__vbaDateStr`, and stores the new date in `Me+0x44`. The same text getter is thus used first for change detection and then for state update.

### `Proc_15_46_4D6DA0`

AUD-906 already establishes that `004D74B8` returns BSTR, passes it to `__vbaDateStr` at `004D74EA`, and stores the resulting date/time at `Me+0x44` (`004D74F3`). The procedure subsequently formats that field into the `lblProxSorteio` caption.

## Evidence boundaries

- Member identity `Text`, DISPID `0xFFFFFDFB` (-517), and BSTR type are TypeLib-confirmed by AUD-907/AUD-906; the corrected crosswalk is AUD-936.
- Receiver association to `cboProgramacao` is static: ControlInfo ID42, designer type, getter candidate `+0x3A0`, and validated native call patterns. No live COM pointer was captured.
- `__vbaDateStr` establishes a VB6 date conversion; no locale-specific parsing behavior or actual runtime value was tested.
- Procedure labels `cmdProgramacao_UnknownEvent_9` and `cmdDt_UnknownEvent_9` are retained as listing symbols, not asserted original source event names.
- No original VB6 source, executable, OCX, DataEnvironment, or database was modified or executed.

## Sources

- `Nova pasta/frmSorteioRandomico.frm`, `004B1690` (`cmdDt_UnknownEvent_9`), `004B3B00` (`cmdProgramacao_UnknownEvent_9`), and `004D6DA0` (`Proc_15_46_4D6DA0`).
- AUD-906, AUD-907, AUD-728, AUD-936; tracked `Sorteio/ssdw3bo.ocx` TypeLib inventory.
