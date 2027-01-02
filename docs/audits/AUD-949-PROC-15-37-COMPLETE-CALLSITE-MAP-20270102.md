# AUD-949 - Complete callsite classification for Proc_15_37_4CFD50

**Date:** 2027-01-02  
**Branch:** reconstruction/vb6-source-parser-20261230

## Result

All 12 indirect vtable calls in Proc_15_37_4CFD50 are now classified at interface and method level. The reconciliation joins native receiver def-use, the Recordset15/Fields15/Field20 TypeLib contracts and the VBA6 _ErrObject TypeLib.

| Call VA | Slot | Interface | Member | Classification basis |
|---|---:|---|---|---|
| 004CFE7B | 0x2C | Recordset15 | ActiveConnection put | Receiver [EBP-0xE4] + TypeLib |
| 004CFED4 | 0xF0 | Recordset15 | CursorLocation put | Receiver [EBP-0xE4] + TypeLib |
| 004CFF33 | 0x4C | Recordset15 | CursorType put | Receiver [EBP-0xE4] + TypeLib |
| 004CFF8C | 0x5C | Recordset15 | LockType put | Receiver [EBP-0xE4] + TypeLib |
| 004D0012 | 0x70 | Recordset15 | Source put | Receiver [EBP-0xE4] + TypeLib |
| 004D0108 | 0xA0 | Recordset15 | Open | Receiver [EBP-0xE4] + TypeLib + exact ADO catalog VA |
| 004D0196 | 0x2C | Recordset15 | ActiveConnection put | Receiver [EBP-0xE4] + TypeLib |
| 004D01FA | 0x54 | Recordset15 | Fields get | Receiver [EBP-0xE4] + TypeLib |
| 004D029A | 0x28 | Fields15 | Item get | Fields result receiver [EBP-0xD4] + TypeLib |
| 004D02F7 | 0x34 | Field20 | Value get | Item result receiver [EBP-0xDC] + TypeLib |
| 004D059B | 0x1C | _ErrObject | Number get | rtcErrObj + VBA6 TypeLib |
| 004D0605 | 0x44 | _ErrObject | Raise | rtcErrObj + VBA6 TypeLib |

## Totals

- 8 calls on the constructed Recordset15 object.
- 1 Fields15.Item call on the Fields collection returned by Recordset.Fields.
- 1 Field20.Value call on the Field returned by Fields.Item("StatusRodada").
- 2 VB6 runtime Err object calls.
- 12/12 classified; zero unresolved callsites.
- Only Recordset15.Open has an exact VA match in the historical 113-row ADO catalog. The other ADO method names are established by proven receiver provenance and exact TypeLib vtable offsets.

## Reconstructed object/data flow

Recordset descriptor 0041A6EC -> constructed object [EBP-0xE4] -> Recordset15 methods -> Fields collection [EBP-0xD4] -> Fields15.Item("StatusRodada") -> Field object [EBP-0xDC] -> Field20.Value -> Variant-to-Long -> Me.StatusRodada at +0x7C.

The separate Err path obtains _ErrObject.Number and passes that number to _ErrObject.Raise with four optional arguments omitted.

## Limits

This completes callsite/interface/method identity, not every argument value or every branch. The SQL text, ID_Rodada source, StatusRodada destination, accepted status range and Boolean Variant result are separately supported by AUD-945/AUD-946. Exceptional cleanup and full argument recovery for each setter remain follow-up work.
