# AUD-920 - sp_AtuTempoRodada and sp_RestartaVendaRodada ADO contracts

Date: 2027-01-01
Callers: `frmSorteioRandomico.tmrIniSorteio_Timer` and `Proc_15_19_4BA3C0` (alias candidate `IniciaRodada`).

## 1. sp_AtuTempoRodada from tmrIniSorteio_Timer

At `004B9ADD`-`004B9AE4`, `tmrIniSorteio_Timer` pushes the address `Me+0x70` and calls binder `004AB930` (`qryBINGO.Proc_11_14_4AB930`). This is the only explicit argument; callee `arg_8` points to the form's DWORD `ID_Rodada`.

Binder contract:

- `CommandType=4` (`adCmdStoredProc`) at `004ABAC4` (Command vtable `+0x50`).
- `CommandText="sp_AtuTempoRodada"` at `004ABB1D` (Command vtable `+0x30`).
- One parameter `ID_Rodada`: ADO type `3` (`adInteger`), direction `1` (`adParamInput`), size `4`, value `VT_I4` from `[arg_8]`.
- `Parameters.Append` at `004ABC9E` (collection vtable `+0x28`).
- First-use and cached execution callsites `004ABD0A` (vtable `+0x40`) and `004ABD94` (vtable `+0x44`).
- Command cache `[004DC138+0x74]`; shared Connection cache `[004DC0A8]`, created with descriptor `00419654` when absent.

The caller invokes this binder on the path reaching `004B9AE4` in the timer event. The stored procedure's server-side body and exact time fields changed are not recovered.

## 2. sp_RestartaVendaRodada from IniciaRodada

At `004BBF23`-`004BBF3B`, `Proc_15_19_4BA3C0` reads the I2 value pointed to by `arg_C`; if it is zero, it skips the binder. If nonzero, it pushes `Me+0x70` and calls `004AAF50` (`qryBINGO.Proc_11_13_4AAF50`). Callee `arg_8` points to the form's DWORD `ID_Rodada`.

Binder contract:

- `CommandType=4` (`adCmdStoredProc`) at `004AB0E4` (Command vtable `+0x50`).
- `CommandText="sp_RestartaVendaRodada"` at `004AB13D` (Command vtable `+0x30`).
- One parameter `ID_Rodada`: ADO type `3` (`adInteger`), direction `1` (`adParamInput`), size `4`, value `VT_I4` from `[arg_8]`.
- `Parameters.Append` at `004AB2BE` (collection vtable `+0x28`).
- First-use and cached execution callsites `004AB32A` (vtable `+0x40`) and `004AB3B4` (vtable `+0x44`).
- Command cache `[004DC138+0x70]`; shared Connection cache `[004DC0A8]`.

After the conditional restart binder, `IniciaRodada` calls form slot `+0x7C8` at `004BBF50`, target `004D6DA0` / `Proc_15_46_4D6DA0` (alias candidate `ProximaProgramacao`, AUD-906/AUD-726).

The semantic name of `arg_C` is not assigned here; the condition `arg_C != 0` is the observed gate for the `sp_RestartaVendaRodada` call.

## 3. Comparison and limits

Both binders accept the same client argument contract: one `ID_Rodada` input (`adInteger`, size 4, `VT_I4` from `Me+0x70`). They use distinct Command cache fields (`+0x74` for `sp_AtuTempoRodada`; `+0x70` for `sp_RestartaVendaRodada`) and share the Connection cache `[004DC0A8]`.

These are static client-side ADO contracts only. No server-side T-SQL, transaction behavior, or database effects are recovered; no application/database call was executed.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` at `004B9ADD`-`004B9AE4` and `004BBF23`-`004BBF50`.
- `Nova pasta/qryBINGO.bas` `Proc_11_14_4AB930` and `Proc_11_13_4AAF50`.
- AUD-315, AUD-458, AUD-726, AUD-906.


### tmrIniSorteio_Timer control-flow context (AUD-921)

AUD-921 maps the caller's timer event: countdown from global Date `[004DC284]` to `Me+0x44`, missed-schedule SQL update to `Rodadas.Fl_Interrompida`, Programacao status updates, `ProximaProgramacao`, `tmrSorteio` enable, and the `sp_AtuTempoRodada` call at `004B9AE4`. The binder contract itself remains as specified above.


### Timer Qt gate refinement (AUD-921)

In `tmrIniSorteio_Timer`, the due-time branch obtains `rsQtJogadorRodada.Qt` (`Count(Distinct Cd_Jogador)`) and compares it with 2. `Qt>=2` takes the `Situacao=3` / `tmrSorteio.Enabled=True` path; `Qt<2` calls `AtuInfoRodada` and then follows the `Fl_Interrompida=-1` / `Situacao=2` path. These timer-event values are distinct from the cancellation caller's `Situacao=6`.
