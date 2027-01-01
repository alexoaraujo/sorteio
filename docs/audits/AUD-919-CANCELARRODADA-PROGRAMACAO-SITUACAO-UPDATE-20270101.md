# AUD-919 - CancelarRodada Programacao.Situacao update contract

Date: 2027-01-01
Caller: `frmSorteioRandomico.Proc_15_18_4B0730`.
Binder: `qryBINGO.Proc_11_4_4A3230` (same VA labeled `Proc_14_1` in AUD-315).

## 1. Caller arguments and values

At `004B0D38`, the caller loads literal `6`, converts it to I2, and stores it in `var_D4`. It constructs a Variant selection from form fields at offsets `+0x44`, `+0x4C`, and `+0x38` using `rtcImmediateIf` at `004B0D32`, then converts that Variant to a Date at `004B0D4E`, storing the resulting date in `var_E0`.

At `004B0D60`-`004B0D68`, the caller pushes `&var_D4` and `&var_E0`, then calls `004A3230`. By stdcall argument order, callee `arg_8` is `&var_E0` (Date) and `arg_C` is `&var_D4` (I2 status). The actual caller values are therefore `Data=<selected form Date>` and `Situacao=6`.

## 2. ADO command contract

The target `Proc_11_4_4A3230` configures an `ADODB.Command` with:

- `CommandType=1` (`adCmdText`) at `004A33D5` (Command vtable `+0x50`).
- `CommandText="UPDATE Programacao SET Situacao = ? WHERE Data = ?"` at `004A341D` (Command vtable `+0x30`).
- Command cache `[004DC138+0x30]`; Connection cache `[004DC0A8]` (created with descriptor `00419654` when null).
- `Parameters` collection through `+0x4C`, `CreateParameter` through `+0x48`, `Parameters.Append` through collection slot `+0x28`.

The two input parameters are:

| SQL order/name | ADO DataTypeEnum | Direction | Size | Value Variant | Value source |
|---|---:|---:|---:|---|---|
| `Situacao` | `16` (`adTinyInt`) | `1` (`adParamInput`) | `0` | `VT_I2` | DWORD/I2 at `[arg_C]`, caller `var_D4=6` |
| `Data` | `7` (`adDate`) | `1` (`adParamInput`) | `0` | `VT_DATE` | Date at `[arg_8]`, caller `var_E0` |

`Situacao` is created at `004A352E` with name BSTR `0041D0FC`; `Data` is created at `004A36B4` with name BSTR `0041C864`. The binder reads the current caller values from `[arg_C]` and `[arg_8]` and binds them to the named parameters. The first-use and cached execution paths are at `004A37C3` and `004A3BEA`.

## 3. Exact command versus error-context string

The executed CommandText is the SQL `UPDATE` above and `CommandType=1` (`adCmdText`). The BSTR `"sp_AtualizaSituacaoProgramacao"` at `004A3C69` is written into error context, followed by module `"qryBINGO"` at `004A3C77`; it is not the CommandText and does not prove a stored-procedure invocation.

## 4. Cancellation sequence

The current source listing establishes this order in `Proc_15_18_4B0730`:

1. Disable `tmrSorteio` (`004B08E6`; AUD-918).
2. Execute the SQL update `Programacao.Situacao=6` for the selected Date (`004B0D68`).
3. Call form slot `+0x7C8` at `004B0D86`, target `004D6DA0` / `Proc_15_46_4D6DA0` (alias candidate `ProximaProgramacao`; AUD-906/AUD-918).
4. Call `sp_InterrompeRodada` binder `004AA570` at `004B0D9A`, passing `Me+0x70` as `ID_Rodada` (AUD-918).
5. Reset raw form fields and continue UI updates (AUD-646/AUD-918).

The selected Date is a Variant-derived value from form fields; this audit does not name those fields or infer which branch selects each one. The numeric status `6` is confirmed, but its database/business enum meaning is not.

## Limits

- This is static client evidence. The database schema, constraints, triggers, and meaning of `Programacao.Situacao=6` are unknown.
- The SQL update is not a stored procedure; the error-context name `sp_AtualizaSituacaoProgramacao` is not proof of one.
- No database or application execution occurred; no VB6 source or binary was modified.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` at `004B0D19`-`004B0D68`.
- `Nova pasta/qryBINGO.bas` `Proc_11_4_4A3230`, `004A3230`-`004A3EC3`.
- AUD-315, AUD-646, AUD-906, AUD-918.


### Additional timer-event callers (AUD-921)

The same `UPDATE Programacao SET Situacao = ? WHERE Data = ?` binder is called from `tmrIniSorteio_Timer` with raw status values 2 (`Data=var_38`) and 3 (`Data=Me+0x4C`). These are distinct from the cancellation caller's status 6. No business enum meanings are assigned. See AUD-921.


### Timer Qt gate refinement (AUD-921)

In `tmrIniSorteio_Timer`, the due-time branch obtains `rsQtJogadorRodada.Qt` (`Count(Distinct Cd_Jogador)`) and compares it with 2. `Qt>=2` takes the `Situacao=3` / `tmrSorteio.Enabled=True` path; `Qt<2` calls `AtuInfoRodada` and then follows the `Fl_Interrompida=-1` / `Situacao=2` path. These timer-event values are distinct from the cancellation caller's `Situacao=6`.


### Interruption procedure cross-check (AUD-932)

After `Programacao.Situacao=6` and `ProximaProgramacao`, the caller invokes `sp_InterrompeRodada(ID_Rodada)`. A candidate SQL body on branch `decompiler` sets `StatusRodada=255`, `Fl_Interrompida=-1`, `Dt_FimRodada=GETDATE()`, disables pre-sale, and marks all `Rodada_Jogadas` except sentinel `Cd_Jogada=255` as played. This matches the interruption label and pre-sale message; provenance remains candidate-only. The separate `sp_CancelaRodada` has four parameters and is not called by this client method in the available listings. See AUD-932.
