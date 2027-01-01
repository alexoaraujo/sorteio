# AUD-918 - CancelarRodada to sp_InterrompeRodada ADO contract

Date: 2027-01-01
Caller: `frmSorteioRandomico.Proc_15_18_4B0730` (alias candidate `CancelarRodada`).
Binder: `qryBINGO.Proc_11_12_4AA570`.

## 1. Callsite and argument

On the interruption path, after the dialog/state preparation and the call to `004A3230`, `Proc_15_18_4B0730` executes:

- `004B0D93`: loads the form receiver (`arg_8`).
- `004B0D96`: adds `0x70`.
- `004B0D99`: pushes the address `Me+0x70`.
- `004B0D9A`: calls `004AA570`.

The target is `qryBINGO.Proc_11_12_4AA570`, whose sole explicit argument is `arg_8`. The binder reads the DWORD at `[arg_8]`; therefore this call supplies the form's 32-bit `ID_Rodada` field by reference. No second explicit argument is pushed.

## 2. ADO binder

The target sets `CommandType=4` (`adCmdStoredProc`) at `004AA715` (Command vtable `+0x50`) and `CommandText="sp_InterrompeRodada"` at `004AA75D` (Command vtable `+0x30`). It obtains `Parameters` at `004AA7CC` (vtable `+0x4C`).

The first-use path creates an `ADODB.Command` using descriptor `0041C3E0` and caches it at `[004DC138+0x6C]`. The Connection object is cached at `[004DC0A8]`, created with descriptor `00419654` when absent, and assigned to the Command's `ActiveConnection` through slot `+0x28`.

The sole parameter is created at `004AA85D`:

| Field | Value |
|---|---|
| Name | `ID_Rodada` |
| ADO DataTypeEnum | `3` (`adInteger`) |
| Direction | `1` (`adParamInput`) |
| Size | `4` |
| Value Variant | `VT_I4` |
| Value source | DWORD `[arg_8]`, caller `Me+0x70` |

The Parameter is appended to the Parameters collection at `004AA8DE` (collection vtable `+0x28`). On the cached path, the binder reuses the cached Command and its parameter, updates the `ID_Rodada` value from `[arg_8]`, and executes again. The first-use and cached execution callsites are `004AA94A` (vtable `+0x40`) and `004AAC51` (vtable `+0x44`); the differing interface slots are preserved as observed rather than normalized.

## 3. Surrounding cancellation sequence

The direct source sequence in `Proc_15_18_4B0730` establishes:

- The confirmation text is `"Confirma Interrup??o da rodada ?"` with title `"Sorteio Rand?mico"`; the dialog call is at `004B086C`.
- The interruption branch disables `tmrSorteio` at `004B08E6`; ControlInfo getter candidate `+0x30C` is ID 5 `tmrSorteio`, and AUD-727 maps `VB6._Timer` IID `33AD4F29-6699-11CF-B70C-00AA0060D393`, slot `+0x5C`, to `put_Enabled`.
- The procedure then prepares the interruption message (`"Rodada N? "`, `" - Interrompida !!!"`, `"A Pr?-Venda foi desabilidata."`) and performs the COM/UI setters documented in AUD-646.
- Before the ADO interruption call, it calls `qryBINGO.Proc_11_4_4A3230` at `004B0D68`; this executes the SQL text `UPDATE Programacao SET Situacao = ? WHERE Data = ?` with `Situacao=6` and a Date selected from form fields (full ABI in AUD-919). At `004B0D86`, it calls form slot `+0x7C8`; AUD-726 maps this slot to target `004D6DA0` (`Proc_15_46_4D6DA0`, MethodLinks alias candidate `ProximaProgramacao`, `target_entry_match=SIM`, `name_match_status=DIVERGENTE`). AUD-906 documents that target's `cboProgramacao` DataSourceList/Bookmark/Value updates, Text-to-date parse into `Me+0x44`, and `lblProxSorteio` update. The caller pushes the form pointer as an explicit argument to the slot; the semantic role of that extra stack argument is not separately assigned here.
- After the binder returns, it writes `0xFFFF` to `[Me+0x34]` and zero to `[Me+0x36]` and `[Me+0x38]`, then performs further late-bound writes through getter candidates `+0x3C0`, `+0x3B8`, `+0x3B4`, `+0x3B0`, and `+0x3C8`. Do not assign names/semantics to these fields or members without independent evidence.

The error-context BSTRs `"CancelarRodada"` (`004B1038`) and `"frmSorteioRandomico"` (`004B1046`) strongly support the MethodLinks alias but do not prove the original VB6 source name.

## 4. Reconciliation and limits

AUD-646 already contained an addendum attributing `004AA570` to `sp_InterrompeRodada`. The referenced AUD-652/AUD-388 documents are not present under `docs/audits` in this checkout; AUD-918 independently re-establishes the core correlation from the current source listing and records the exact caller stack and ADO parameter ABI.

Confirmed client contract: `sp_InterrompeRodada` with one input `ID_Rodada` (`adInteger`, size 4, `VT_I4` from `Me+0x70`). The server-side T-SQL body, transaction semantics and database effects are not recovered. No database call was executed.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` at `004B086C`-`004B0DA9`.
- `Nova pasta/qryBINGO.bas` `Proc_11_12_4AA570`, `004AA570`-`004AAEC6`.
- AUD-458, AUD-646, AUD-727, AUD-898, AUD-315.


### ProximaProgramacao callsite refinement

The call at `004B0D86` is not an unidentified COM slot: the form's MethodLinks `+0x7C8` resolves to native target `004D6DA0`, `Proc_15_46_4D6DA0`, alias candidate `ProximaProgramacao`. AUD-906 documents the target's combo and next-program label effects. It is invoked immediately before the `sp_InterrompeRodada` binder call at `004B0D9A`; the preceding `004A3230` helper is classified in AUD-919 as an `adCmdText` Programacao update, not a stored procedure.


### Programacao status update before interruption (AUD-919)

The call at `004B0D68` is `qryBINGO.Proc_11_4_4A3230`, which executes `UPDATE Programacao SET Situacao = ? WHERE Data = ?` with `Situacao=6` and a Date Variant selected by the caller. It is an `adCmdText` update; `sp_AtualizaSituacaoProgramacao` is only error-context text. See AUD-919 for the parameter ABI.


### Candidate SQL body and distinction from sp_CancelaRodada (AUD-932)

The `decompiler` branch has a candidate body for `sp_InterrompeRodada`: set `Rodadas.StatusRodada=255`, `Fl_Interrompida=-1`, `Dt_FimRodada=GETDATE()`, disable `Rodada_Config.Fl_HabilitarPreVenda`, and mark `Rodada_Jogadas` played except `Cd_Jogada=255`. This aligns with the caller's interruption/pre-sale UI, but the `dbBingo` versus `dbBingo_Origem_2004` provenance is unresolved. Do not confuse it with `sp_CancelaRodada`, a distinct four-parameter procedure that sets status 254 and inserts `Rodadas_Canceladas`; no callsite for that procedure was found in the available decompiled listings. See AUD-932.
