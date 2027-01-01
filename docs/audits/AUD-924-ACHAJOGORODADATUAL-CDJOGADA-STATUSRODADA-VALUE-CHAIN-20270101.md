# AUD-924 - AchaJogoRodadaAtual: Cd_Jogada.Value -> StatusRodada

Date: 2027-01-01
Procedure: `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, entry `004CE2B0`.

## 1. Resolved data chain

The value passed as ADO parameter `StatusRodada` in the `UPDATE Rodadas` wrapper is read from the Recordset field `Cd_Jogada`:

| VA | Interface / operation | Object flow / value |
|---|---|---|
| `004CE78F` | `__vbaLateIdCallLd` | Late-bound operation on the object reached from global `[004DC064]`; returns object `var_D8`. Exact member name and query source remain unresolved. |
| `004CE7C3` | `Recordset15.get_Fields`, vtable `+0x54` | `var_D8` -> Fields collection returned in `var_40`, then held in `var_E0`. IID `0000050E-0000-0010-8000-00AA006D2EA4` is `Recordset15` (AUD-307). |
| `004CE80D` | BSTR field name | Literal `"Cd_Jogada"` placed in the Variant argument block (`VT_BSTR`). |
| `004CE863` | `Fields15.get_Item`, vtable `+0x28` | `var_E0` + `"Cd_Jogada"` -> Field object `var_44`. IID `00000506-0000-0010-8000-00AA006D2EA4` is `Fields15` (AUD-307). |
| `004CE8C0` | `Field20.get_Value`, vtable `+0x34` | Field object `var_E8` (copy of `var_44`) -> Variant output `[EBP-0x68]`. IID `0000054C-0000-0010-8000-00AA006D2EA4` is `Field20` (AUD-307). |
| `004CE90A` | `MSVBVM60.__vbaI2Var` | Converts the Variant at `[EBP-0x68]` to I2; `AX` is stored in `[EBP-0xCC]`. |
| `004CE92D` | `Rotinas.Proc_14_8_4A9530` | Receives `[EBP-0xCC]` as `StatusRodada`, `[EBP-0xD0]=0` as `Fl_Interrompida`, and `pID_Rodada` as `ID_Rodada`. |

The ADO vtable mappings are taken from AUD-307's TypeLib/header reconciliation, not inferred from the method names in this routine. The IIDs above match the HRESULT-check metadata surrounding the calls.

## 2. Exact parameter provenance

The wrapper SQL is:

```sql
UPDATE Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?
```

| Parameter | ADO contract | Caller source | Result |
|---|---|---|---|
| `StatusRodada` | `adTinyInt`, Input | `Fields.Item("Cd_Jogada").Value` -> Variant `[EBP-0x68]` -> `__vbaI2Var` -> `[EBP-0xCC]` | source field resolved; numeric value depends on runtime recordset contents |
| `Fl_Interrompida` | `adInteger`, Input | `[EBP-0xD0]`, word initialized to zero at `004CE8FD` | prepared value is zero |
| `ID_Rodada` | `adInteger`, Input | explicit argument `pID_Rodada` (`[EBP+0x0C]`) | record key supplied by caller |

Thus the code copies the current Recordset's `Cd_Jogada` field value into the `Rodadas.StatusRodada` parameter after I2 conversion. This is a data-flow statement only; it does not assign a business meaning to `Cd_Jogada` or `StatusRodada`.

## 3. Corrections to earlier open items

- AUD-331/332/333 correctly identified the wrapper argument positions but left the source of Variant `[EBP-0x68]` unresolved. AUD-924 resolves that source for the call at `004CE92D`.
- AUD-336's callsite label `004CE8AF` is the start of the receiver/argument preparation; the actual `Field20.get_Value` CALL instruction is `004CE8C0`. The other `+0x34` calls in the frame are not automatically assigned the same meaning without their own receiver provenance.
- The `+0x34` receiver at `004CE8C0` is `Field20` object `var_E8`, obtained from `Fields15.get_Item("Cd_Jogada")`; it is not identified by EBP offset alone.
- The earlier interprocedural chain through a different frame (`004D4230` / `004D443F`) remains rejected by AUD-341 and is not used here.

## 4. Remaining unknowns

1. The exact late-bound member/command that returns the Recordset object at `004CE78F` from the global object pointer `[004DC064]`.
2. The precise query/Recordset producer and whether `[004DC064]` currently corresponds to a named DataEnvironment recordset; AUD-923 keeps `rsqryCartelasRodada` as candidate only.
3. The business semantics and possible range/enum of `Cd_Jogada` and `Rodadas.StatusRodada`.
4. The other Field.Value calls later in `AchaJogoRodadaAtual` require separate field-name/receiver correlation.
5. Static evidence does not prove that the UPDATE was executed, accepted by a server, or committed.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` `AchaJogoRodadaAtual`, `004CE78F`-`004CE92D`.
- AUD-307 (ADO interfaces and vtable offsets), AUD-315, AUD-325, AUD-331, AUD-332, AUD-333, AUD-334, AUD-336, AUD-337, AUD-341, AUD-923.


### Extended Cd_Jogada and UI flow (AUD-925)

The same field is read repeatedly: `Cd_Jogada` is compared with I2 `255`, converted for two unresolved late-bound calls, and stored as `[Me+0x7C]`. `Descricao` is converted through a dispatch-valued Variant and `rtcLeftCharVar(10)` into `lblStatus.Caption`. See AUD-925.


### DataEnvironment command identity (AUD-926)

The source Recordset's command is identified as `rsqryBuscaJogoRodada` (`0x583`), whose DSX SQL includes `Cd_Jogada` and `Descricao`. Its `ID_Rodada` parameter binding at the callsite is not yet proven. The separate `rsqryBuscaCadJogada` (`0x4E1`) command uses parameter `pCd_Jogada`, but AUD-926 explicitly leaves the binding of the current `Cd_Jogada` value to that parameter open.
