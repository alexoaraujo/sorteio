# AUD-902 - IniciaRodada Label layout branch

Date: 2027-01-01
Native procedure: `frmSorteioRandomico.Proc_15_19_4BA3C0` (MethodLinks alias candidate: `IniciaRodada`; alias is not promoted as original source name).
Scope: resolve the `_Label` callsites corrected by AUD-901 and the branch selecting `lblTipoRodada` geometry.

## Receiver and branch condition

The procedure obtains candidate form slot `+0x394` and stores the returned object. AUD-898 identifies the ControlInfo candidate at this slot as `lblTipoRodada` (control ID 39). The object is used through IID pointer `00419F6C` (`VB6._Label`). At `004BBC7D`, the procedure calls `_Label.get_Caption` (+0x50), then passes the returned BSTR to `__vbaLenBstr` at `004BBCC2`. The length is compared with decimal 20 at `004BBCCA`; `setg` at `004BBCCD` makes the branch true only when `Len(Caption) > 20`.

The condition controls two layout pairs on the same candidate Label receiver:

| Condition | VA | Slot | Member | Raw value |
|---|---|---:|---|---|
| `Len(Caption) > 20` | `004BBD32` | `+0x7C` | `_Label.put_Top` | `0` |
| `Len(Caption) > 20` | `004BBDB7` | `+0x8C` | `_Label.put_Height` | `0x43C80000` (Single 400.0) |
| `Len(Caption) <= 20` | `004BBE47` | `+0x7C` | `_Label.put_Top` | `0x42D20000` (Single 105.0) |
| `Len(Caption) <= 20` | `004BBECC` | `+0x8C` | `_Label.put_Height` | `0x43430000` (Single 195.0) |

The comparisons and raw values are directly visible in the listing. Do not infer display units or intent beyond the member identity and branch condition.

## Related Form_Load setters

Two calls use `_Label.put_ForeColor` (+0x6C) with raw value `0x80`: `004B6ADC` on the ControlInfo candidate `lblRodada` (getter slot +390), and `004B6BE6` on `lblAviso` (getter slot +304). Call `004B6C68` uses `_Label.put_Alignment` (+0xEC) on `lblAviso`, raw value `0`. These calls were previously mislabeled by the secondary slot table; their corrected members and raw values are in the AUD-901 CSV.

## Evidence strength and limits

- IID pointer `00419F6C` resolves to `VB6._Label`, IID `33AD4ED9-6699-11CF-B70C-00AA0060D393`.
- Slot semantics come from the member order in the official `VB6.OLB` TypeLib: +6C ForeColor, +7C Top, +8C Height, +EC Alignment.
- Control names are ControlInfo-derived getter candidates, not proof of the runtime pointer identity. The branch condition, call offsets, and immediate values are direct native evidence.
- This audit does not translate the full `IniciaRodada` procedure and does not rename `Proc_15_19_4BA3C0` as an original source procedure.

## Sources

- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`, VAs `004BBC7D` through `004BBECC`, `004B6ADC`, `004B6BE6`, `004B6C68`.
- `AUD-898-OBJECTINFO-CONTROL-GETTER-SLOT-CORRELATION-20270101.md`.
- `AUD-901-LIMPA-TELA-TYPELIB-CORRECTION-20270101.md` and CSV.
- `VB6.OLB` TypeLib `_Label`: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a.
