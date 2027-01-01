# AUD-915 - sp_SORTEIO ADO parameter contract and SortearBola caller mapping

Date: 2027-01-01
Caller: `frmSorteioRandomico.Proc_15_38_4D0750` (MethodLinks alias candidate `SortearBola`).
Binder: `qryBINGO.Proc_11_0_49EF10`.

## 1. Caller ABI at 004D13CF

`Proc_15_38_4D0750` calls `0049EF10` at `004D13CF` with seven arguments. In callee order:

| Callee argument | Caller storage | Role established by binder |
|---|---|---|
| `arg_8` | `Me+0x70` | `ID_Rodada` input (DWORD / VT_I4) |
| `arg_C` | `&var_EC` | `BolaSorteada` input (byte / VT_UI1); initial byte is derived from `Me+0xA0` at `004D138C`-`004D13A4` |
| `arg_10` | `&var_F0` | `Fl_Cancelar` input (VT_BOOL); initialized to zero at `004D1383` |
| `arg_14` | `&var_30` | `Cd_Jogada` output (I2) |
| `arg_18` | `&var_28` | `Qt_JogadoresParaBater` output (I2) |
| `arg_1C` | `&var_24` | `Cartela` output (BSTR) |
| `arg_20` | `&var_2C` | `FimRodada` output (Boolean) |

The stack order is directly visible at `004D13AA`-`004D13CF`. Do not assign a semantic name to form field `Me+0xA0` beyond its role as the source of the byte passed as `BolaSorteada`; its independent field identity remains open.

## 2. ADO command setup and caching

`Proc_11_0_49EF10` checks global `[004DC138]`. If null, it creates an `ADODB.Command` using descriptor `0041C3E0` and stores it in `[004DC138]`. It separately checks global Connection cache `[004DC0A8]`; if null, it creates the object using descriptor `00419654`. The cached Connection is assigned to Command.ActiveConnection through vtable slot `+0x28`.

The binder configures:

- `CommandType=4` (`adCmdStoredProc`) through Command vtable `+0x50` at `0049F09F`.
- `CommandText="sp_SORTEIO"` through Command vtable `+0x30` at `0049F0F8`.
- `Parameters` collection through `+0x4C`; `CreateParameter` through `+0x48`; `Parameters.Append` through collection slot `+0x28`.
- The command object is reused on later calls; the cached path updates parameter values by `Parameters.Item(name).Value` rather than recreating the command and parameters.

## 3. Stored-procedure parameter contract

The first-use `CreateParameter` calls establish the following ADO metadata. The `Value` column records the Variant type passed from the caller; it is distinct from the ADO DataTypeEnum and Direction columns.

| Parameter | ADO DataTypeEnum | ADO direction | Size | Initial Variant value | Caller value |
|---|---:|---:|---:|---|---|
| `ID_Rodada` | `3` (`adInteger`) | `1` (`adParamInput`) | `0` | `VT_I4` | DWORD at `Me+0x70` |
| `BolaSorteada` | `17` (`adUnsignedTinyInt`) | `1` (`adParamInput`) | `0` | `VT_UI1` | byte `var_EC`, derived from `Me+0xA0` |
| `Fl_Cancelar` | `3` (`adInteger`) | `1` (`adParamInput`) | `0` | `VT_BOOL` | `var_F0`, initialized to zero |
| `Cd_Jogada` | `3` (`adInteger`) | `2` (`adParamOutput`) | `0` | `VT_I2` | caller output storage `var_30` |
| `Qt_JogadoresParaBater` | `3` (`adInteger`) | `2` (`adParamOutput`) | `0` | `VT_I2` | caller output storage `var_28` |
| `Cartela` | `200` (`adVarChar`) | `2` (`adParamOutput`) | `255` | `VT_BSTR` | caller output storage `var_24` |
| `FimRodada` | `3` (`adInteger`) | `2` (`adParamOutput`) | `0` | `VT_BOOL` | caller output storage `var_2C` |

The parameter names and CreateParameter arguments are visible at:

- `ID_Rodada`: `0049F1ED`-`0049F207`.
- `BolaSorteada`: `0049F36D`-`0049F387`.
- `Fl_Cancelar`: `0049F4EF`-`0049F509`.
- `Cd_Jogada`: `0049F67D`-`0049F697`.
- `Qt_JogadoresParaBater`: `0049F7FF`-`0049F819`.
- `Cartela`: `0049F97F`-`0049F99F`.
- `FimRodada`: `0049FB07`-`0049FB21`.

`BolaSorteada` and `Fl_Cancelar` are ADO input-direction parameters even though the binder subsequently reads their Parameter.Value and copies it back to `arg_C` and `arg_10`. This copy-back does not change their declared ADO direction to Output/InputOutput.

## 4. Execute and output extraction

The command execution call is at `0049FC0B` through the command interface vtable slot `+0x40`; the call frame includes literal `-1`. The returned object is released. No Recordset field access is present in this binder's output path.

After execution, values are obtained through `Parameters.Item(name).Value`:

- `BolaSorteada` is copied back to `arg_C` at `0049FFC0` onward.
- `Fl_Cancelar` is copied back to `arg_10` at `004A015F` onward.
- `Cd_Jogada` is converted with `__vbaI2Var` and written to `arg_14` at `004A0ABA`-`004A0ABD`.
- `Qt_JogadoresParaBater` is converted with `__vbaI2Var` and written to `arg_18` at `004A0C30`-`004A0C39`.
- `Cartela` is moved as a BSTR to `arg_1C` at `004A0DB6` onward.
- `FimRodada` is converted with `__vbaBoolVar` and written to `arg_20` at `004A0F31`-`004A0F3A`.

Therefore, the client-visible result contract is four output parameters (`Cd_Jogada`, `Qt_JogadoresParaBater`, `Cartela`, `FimRodada`), plus copy-back of the two input parameters. `BolaSorteada` is not an output-direction parameter in this call shape. The binder does not use a returned Recordset to obtain these values.

## 5. Relationship to earlier SQL-string audit

AUD-305 mapped static SQL fragments and the `SortearBola` method string in the same form. AUD-915 supplements that string audit with the concrete ADO command/parameter ABI. It does not recover the server-side T-SQL body of `sp_SORTEIO`, prove database execution, or establish the algorithm that chooses the ball before the call.

## Limits

- `SortearBola` is a MethodLinks/string alias candidate; keep `Proc_15_38_4D0750` as the native procedure identity.
- ADO parameter metadata and caller dataflow are static client evidence only.
- The stored procedure body, transaction semantics and database effects remain unknown; no database call was executed.
- No VB6 source or executable was modified.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` at `004D1383`-`004D13CF`.
- `Nova pasta/qryBINGO.bas` `Proc_11_0_49EF10`, `0049EF10`-`004A115B`.
- `Sorteio/Sorteio.exe` and `Sorteio_strings.txt`.
- AUD-305, AUD-315, AUD-726, AUD-907, AUD-910, AUD-911.


### Downstream output consumers (AUD-917)

AUD-917 maps `Cd_Jogada` / `Qt_JogadoresParaBater` to `lblStatus` / `lblQtArmado` and resolves the `FimRodada` branch: zero re-enables `tmrSorteio`; nonzero calls `Proc_15_40_4D1D50` through slot `+0x7B0`. `Cartela` is traced separately in AUD-916.
