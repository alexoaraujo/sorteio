# AUD-916 - SortearBola Cartela output to Cartela15.NumerosCartela

Date: 2027-01-01
Source: `frmSorteioRandomico.Proc_15_38_4D0750` (alias candidate `SortearBola`).
Consumer: `frmSorteioRandomico.Proc_15_41_4D38A0` (alias candidate `MostraBilheteMaisAvancado`).

## 1. Static dataflow chain

The `Cartela` output is traceable from the ADO binder to the ActiveX control:

1. In `qryBINGO.Proc_11_0_49EF10`, output parameter `Cartela` is declared as ADO `adVarChar` (200), `adParamOutput` (2), size 255. Its `Parameter.Value` is moved as a BSTR to `arg_1C` at `004A0DB6` onward (AUD-915).
2. `SortearBola` calls `0049EF10` at `004D13CF`, passing `&var_24` as callee `arg_1C` (the `Cartela` output pointer).
3. Immediately after the binder returns, `SortearBola` pushes `&var_24` and calls form slot `+0x7B4` at `004D13E8`.
4. AUD-726 maps slot `+0x7B4` to target `004D38A0`, procedure `Proc_15_41_4D38A0`, `target_entry_match=SIM`. The MethodLinks alias is `MostraBilheteMaisAvancado`, with `name_match_status=DIVERGENTE`; the procedure's own error-context BSTR at `004D3CCA` is exactly `"MostraBilheteMaisAvancado"`, and the form context at `004D3CD8` is `"frmSorteioRandomico"`. Treat the alias as strongly corroborated, not as recovered original VB6 source text.
5. `Proc_15_41_4D38A0` receives the BSTR through `arg_C`. It trims and parses the string using `rtcTrimVar`, `__vbaLenBstr`, `rtcMidCharVar`, `rtcRightCharVar`, `__vbaI2Var` and string move/copy helpers.
6. The method constructs a SAFEARRAY of BSTR values (15 elements, per the array bounds and element population documented in AUD-911), derives the I2 and BSTR companion values, and calls the Bilhete control's `NumerosCartela` member at `004D3C87`.

## 2. Cartela15 receiver and member

At `004D3C87`, the method pushes explicit argument count `3`, then DISPID `0x6003000D`, obtains the object through form getter candidate `+0x39C`, and invokes `__vbaLateIdCall`. AUD-898 correlates getter candidate `+0x39C` with ControlInfo ID 41 `Bilhete` (`Cartela15.ctrlCartela15`); AUD-911 records the matching TypeLib member:

- Interface: `_ctrlCartela15`, IID `0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E`.
- Member: `NumerosCartela`, DISPID `0x6003000D`, vtable byte offset `0x07AC`.
- Signature: `p_NumerosBilhete: ByRef SAFEARRAY(BSTR)`, `p_Sorteado: I2`, `p_Bilhete: optional ByRef BSTR`.
- The callsite supplies three explicit arguments; the optional BSTR is therefore supplied at this call.

The native body builds the array and derives the two scalar/string arguments from the incoming `Cartela` BSTR. This report does not assign additional business meaning to those values beyond the TypeLib signature and observed dataflow.

## 3. Reconciliation with AUD-915 and AUD-911

- AUD-915 establishes `Cartela` as one of four `sp_SORTEIO` output parameters, ADO `adVarChar(255)`, and maps it to caller local `var_24`.
- AUD-911 establishes the `NumerosCartela` TypeLib signature and the strong structural identity of the Bilhete receiver.
- AUD-916 joins these into one continuous static chain: `sp_SORTEIO.Cartela` -> `SortearBola.var_24` -> slot `+0x7B4` / `Proc_15_41_4D38A0` -> `Bilhete.NumerosCartela`.

## Limits

- The stored procedure's server-side T-SQL and the business meaning/format specification of its `Cartela` output are not recovered.
- The `MostraBilheteMaisAvancado` alias is strongly supported by MethodLinks plus the error-context string, but `name_match_status` remains divergent.
- The `Bilhete` object identity is structural (ControlInfo ID 41 + getter candidate `+0x39C`), not runtime pointer proof.
- No application execution, OCX activation/registration, database call or binary/source modification occurred.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` at `004D13CF`, `004D13E8`, `004D38A0`-`004D3C87`.
- `Nova pasta/qryBINGO.bas` `Proc_11_0_49EF10`, `004A0DB6`.
- AUD-726, AUD-898, AUD-911, AUD-915.
