# AUD-900 - VB6._Label slot semantics (corrected by AUD-901)

Date: 2027-01-01
Target: `frmSorteioRandomico.Proc_15_21_4BCDF0`
Status: the initial interpretation was incorrect. This is the current mapping; see AUD-901 for the full reconciliation against the official `VB6.OLB` TypeLib.

## Current contract

IID `33AD4ED9-6699-11CF-B70C-00AA0060D393` is `VB6._Label`. Counting inherited `IUnknown`/`IDispatch` slots, reserved methods, and the declared interface order gives:

| Slot | Correct member |
|---:|---|
| `+0x50` | `get_Caption` |
| `+0x54` | `put_Caption` |
| `+0x6C` | `put_ForeColor` |
| `+0x7C` | `put_Top` |
| `+0x8C` | `put_Height` |
| `+0xEC` | `put_Alignment` |

## Five calls in LimpaTela

| VA | Control | Slot | Correct member | Raw argument |
|---|---|---:|---|---|
| `004BD4EB` | `lblRodada` | `+0x6C` | `put_ForeColor` | `0` |
| `004BD570` | `lblRodada` | `+0x7C` | `put_Top` | `0x42F00000` (Single 120.0) |
| `004BD5F5` | `lblRodada` | `+0x8C` | `put_Height` | `0x437F0000` (Single 255.0) |
| `004BD702` | `lblAviso` | `+0x6C` | `put_ForeColor` | `0` |
| `004BD784` | `lblAviso` | `+0xEC` | `put_Alignment` | `2` |

The earlier AUD-900 revision incorrectly assigned `put_Left`, `put_Width`, `put_Enabled`, and `put_DragMode`. Those names came from a secondary slot table misaligned with the actual TypeLib order and must not be reused.

The same correction applies to all other calls using the same `_Label` IID and slots in `COM_VTABLE_CALLS_FORM_FLOW.csv`: `004B6ADC`/`004B6BE6` (+6C), `004BBD32`/`004BBE47` (+7C), `004BBDB7`/`004BBECC` (+8C), and `004B6C68` (+EC). AUD-901 contains the complete crosswalk.

## Limits

Member identity is determined by IID + slot and TypeLib order, not by provisional labels. Raw arguments are preserved; this audit does not infer UI intent beyond the COM member. No original VB6 source was synthesized or changed.

## Sources

- `VB6.OLB` TypeLib, `_Label` IID `33AD4ED9-6699-11CF-B70C-00AA0060D393`: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a (VB6.OLB / `_Label`).
- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`, callsites listed above.
- `COM_VTABLE_CALLS_FORM_FLOW.csv` and `COM_VTABLE_SLOT_MAP_FORM_FLOW.csv`; the secondary method labels are superseded by AUD-901. External reference snapshots were not overwritten.
- `AUD-901-LIMPA-TELA-TYPELIB-CORRECTION-20270101.md` and CSV.
