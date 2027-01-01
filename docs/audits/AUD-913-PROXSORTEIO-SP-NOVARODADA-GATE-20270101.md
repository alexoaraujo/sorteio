# AUD-913 - ProxSorteio return contract and sp_NovaRodada gate

Date: 2027-01-01
Primary caller: `frmSorteioRandomico.Proc_15_19_4BA3C0` (MethodLinks alias candidate `IniciaRodada`).

## 1. MethodLinks slot +0x7C0 is Proc_15_44_4D5EC0

`AUD-726-FORM-METHODLINKS-VA-122.csv` maps `frmSorteioRandomico` slot `+0x7C0` to native target `004D5EC0`, entry `Proc_15_44_4D5EC0`. The MethodLinks alias is `ProxSorteio`, but `name_match_status=DIVERGENTE`; retain the `Proc_15_44_4D5EC0` name in source reconstructions. The alias is strongly corroborated by the procedure's error-context BSTR `"ProxSorteio"` at `004D624B` and form name `"frmSorteioRandomico"` at `004D6259`.

## 2. ProxSorteio behavior

The method performs the following static sequence:

1. Reads the form date/time value at `Me+0x44` / `Me+0x48` and calls helper `004A4860` at `004D5F47`. AUD-315 maps that helper to `sp_AtuInfoRodada_Config`.
2. Calls helper `004A7190` at `004D5F9A`; AUD-315 maps it to the query that retrieves up to eight future `Programacao` rows. The returned object is stored in the form's recordset field at `Me+0x68`.
3. Obtains `cboProgramacao` through getter-slot candidate `+0x3A0` (ControlInfo ID 42) and assigns `DataSourceList` using member selector / TypeLib DISPID `0x3F1` at `004D601D`.
4. Reads the recordset `Bookmark` through vtable slot `+0x38` at `004D605B`, then assigns `cboProgramacao.Bookmark` using selector `0x09` at `004D60CA`.
5. Assigns `cboProgramacao.Value` using selector `0x2E` at `004D614B`, with the form's `Me+0x5C` value.
6. Calls `rtcTrimVar` at `004D6191` on the date/time Variant copied from `Me+0x44` / `Me+0x48`, then compares it at `004D61DC` with the BSTR literal `"Empty"` (string data at VA `00418F60`; length prefix `0x0A` at `00418F5C`). `rtcImmediateIf` and `__vbaBoolVar` convert the equality result to a Boolean.
7. Writes the resulting 16-bit Boolean from local `var_24` to the caller's ByRef output at `004D64A0`-`004D64A7` (`arg_C`).

Thus the observable return contract is exact: **output is nonzero when `Trim(Me+0x44)` compares equal to the literal `"Empty"`; otherwise it is zero**. This is a statement about the native comparison, not an assertion about all business meanings of an ?empty? schedule.

The three `cboProgramacao` selectors (`0x3F1`, `0x09`, `0x2E`) are TypeLib-confirmed members in AUD-906/AUD-907. As clarified by AUD-912, these member IDs are pushed as selectors to the form accessor before `__vbaObjSet`; the late-id helper operates on the returned wrapper.

## 3. IniciaRodada gate

In `Proc_15_19_4BA3C0`:

- The 16-bit `arg_C` mode is tested at `004BABA6`-`004BABAE`.
- If `arg_C != 0`, execution jumps to `004BABF7`, skipping both the `+0x7C0` call and the `sp_NovaRodada` binder.
- If `arg_C == 0`, the form calls slot `+0x7C0` at `004BABC7`, passing `&var_12C` as the ByRef result.
- A zero result branches to `004BC561`; a nonzero result continues to `004BABDD` and calls `Proc_11_1_4A11E0` at `004BABF2`.

This resolves the previously unknown contract in AUD-402: slot `+0x7C0` is the `Proc_15_44_4D5EC0` Boolean gate. The `sp_NovaRodada` binder is reached only when `arg_C==0` and this Boolean is nonzero.

## 4. sp_NovaRodada ADO binder

The call at `004BABF2` passes pointers in this order: `Me+0x64`, then `Me+0x44`. The callee `qryBINGO.Proc_11_1_4A11E0` receives them as `arg_8` and `arg_C` respectively.

Static ADO construction in `Proc_11_1_4A11E0`:

| Evidence | Recovered contract |
|---|---|
| `004A13CD` | CommandText BSTR `sp_NovaRodada` |
| `004A1385` / Command vtable `+0x50` | CommandType set to `4` (`adCmdStoredProc`) |
| `004A14C7` / `004A14DB` | Create input parameter `Cd_Rodada`, ADO type `3` (`adInteger`), direction `1` (`adParamInput`), size `0` |
| `004A184E`-`004A185B` | `Cd_Rodada` value read as a 16-bit I2 from `arg_8` (caller pointer `Me+0x64`) and wrapped as `VT_I2` before Parameter.Value assignment |
| `004A1649` / `004A165D` | Create input parameter `Dt_IniSorteio`, ADO type `0x87` (`adDBTimeStamp`), direction `1` (`adParamInput`), size `0` |
| `004A19EF`-`004A1A03` | `Dt_IniSorteio` value copied as an 8-byte `VT_DATE` from `arg_C` (caller pointer `Me+0x44`) before Parameter.Value assignment |
| `004A1AE8` | Calls Command.Execute; the argument frame includes literal `-1` and two `VT_ERROR`/`DISP_E_PARAMNOTFOUND` optional-argument values (`0x80020004`) |

The command binder and its error context (`sp_NovaRodada`, `qryBINGO`) establish the stored-procedure name and caller parameter contract. The database-side implementation/result of `sp_NovaRodada` is not present in this evidence and was not executed.

## 5. Field-offset caution

The `sp_NovaRodada` call uses `Me+0x64` as the source of the 16-bit `Cd_Rodada` parameter and `Me+0x44` as the source of `Dt_IniSorteio`. `ProxSorteio` / AUD-906 separately uses `Me+0x60` and `Me+0x66` in its next-program/configuration path. Do not collapse `Me+0x64` and `Me+0x66` into one field merely because both participate in `Cd_Rodada`-related flows; they are distinct offsets and their complete object-layout relationship remains open.

## Limits

- `ProxSorteio` is a strong MethodLinks/error-context alias, not proof of the original VB6 source procedure name.
- `Me+0x44` is shown to be treated as a DATE value and compared through `Trim` to the literal `Empty`; the report does not infer broader UI or database semantics.
- The SQL body of `sp_NovaRodada` is not recovered; no database call was executed.
- No VB6 source or executable was modified.

## Sources

- `Nova pasta/frmSorteioRandomico.frm`, `Nova pasta/qryBINGO.bas`, `Sorteio/Sorteio.exe`, `Sorteio_strings.txt`.
- AUD-315, AUD-396, AUD-402, AUD-649, AUD-726, AUD-906, AUD-907, AUD-912.


### Whole-form cboProgramacao member census (AUD-935)

The three `cboProgramacao` member selectors mapped here are also used in other native procedures. AUD-935 enumerates all 17 `+0x3A0` getter callsites: `DataSourceList` DISPID `0x3F1`, `Bookmark` `0x09`, `Value` `0x2E`, and `DroppedDown` `0x0F` are matched to `_DSSDBCombo` TypeLib. The remaining five `DISPID -5` calls are not equated to TypeLib `Text` (which is `-517`), and `0x8001000D` remains a form-accessor selector.
