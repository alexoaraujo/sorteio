# AUD-929 - IniciaRodada: program schedule, sp_NovaRodada and state/UI flow

Date: 2027-01-01
Procedure candidate: `frmSorteioRandomico.Proc_15_19_4BA3C0`, MethodLinks alias `IniciaRodada` (candidate; keep native procedure identifier).

## 1. Entry and gating

- The procedure begins by setting `lblRodada` (getter slot `+0x390`, ControlInfo ID 38) Caption to `Aguarde... Inicializando rodada` at `004BA43B`-`004BA44F`; `_Label.put_Caption` is slot `+0x54` (AUD-900).
- It tests the 16-bit form field `[Me+0x3A]` at `004BA526`-`004BA52F`. Zero branches to `004BA9EB`; nonzero enters the schedule-field reads. The field's business meaning is not named.
- A later gate tests a local I2 (`var_12C`) at `004BABD6`-`004BABDD`; only the nonzero path calls `Proc_11_1_4A11E0` (`sp_NovaRodada`) with form state. The zero path skips the subsequent main sequence.

## 2. Current program schedule fields

The procedure reads from the object held in `Me+0x68` using `Fields.Item` (`+0x28`) and `Field.Value` (`+0x34`):

| Field name | Native read/conversion | Form destination |
|---|---|---|
| `ID_Programacao` | `004BA5A9` name; `Field.Value` `004BA65C`; `__vbaI4Var` `004BA6A1` | `[Me+0x5C]` (I4) |
| `Cd_Rodada` | `004BA72D` name; `Field.Value` `004BA7E0`; `__vbaI2Var` `004BA825` | `[Me+0x64]` (I2) |
| `Dt` | `004BA8B2` name; `Field.Value` `004BA965`; `__vbaDateVar` `004BA9AA` | `[Me+0x44]` (DATE/Double); copied to `[Me+0x4C]` at `004BA9D2` |

The receiver is the object referenced by `Me+0x68`; this audit does not assign it a DataEnvironment command name. The source-field names and resulting form offsets are directly visible in the native sequence.

## 3. Stored procedure `sp_NovaRodada`

At `004BABEA`-`004BABF2`, the caller passes pointers to `[Me+0x44]` and `[Me+0x64]` to `Proc_11_1_4A11E0` (`qryBINGO.bas`, entry `004A11E0`). Callee argument flow plus ADO parameter names establishes:

| Stored procedure parameter | Callee evidence | Caller value |
|---|---|---|
| `Cd_Rodada` | BSTR parameter name at `004A14C7`; value from `arg_8` is placed into the parameter at `004A1851`-`004A18A3` | `[Me+0x64]` |
| `Dt_IniSorteio` | BSTR parameter name at `004A1649`; value from `arg_C` is placed into the parameter at `004A19EF`-`004A1A4B` | `[Me+0x44]` |

The callee opens/uses the `qryBINGO` connection, creates the stored-procedure command `sp_NovaRodada`, appends those named parameters, assigns the two values, and reaches the command execution path at `004A1AE8`. This is static evidence of an execution attempt, not proof of server acceptance or commit.

## 4. Latest-round refresh and form state

After the `sp_NovaRodada` helper, the caller invokes `Proc_11_15_4AC310` at `004BAC0E` and receives an object through `__vbaObjSet`. The callee contains the SQL:

```sql
SELECT TOP 1 ID_Rodada, Cd_Rodada, Dt_IniRodada, TipoRodada,
       StatusRodada, Vl_Linha, Vl_Bingo, Tempo_Ini_Rodada, Tempo_Fim_Venda
FROM Rodadas
ORDER BY ID_Rodada DESC
```

The callee also references the DataEnvironment recordset name `rsInfoRodadaAtual`. IniciaRodada then reads these fields from the returned object:

| Field | Native destination |
|---|---|
| `ID_Rodada` | `[Me+0x70]` (I4), conversion at `004BB36C`-`004BB376` |
| `Dt_IniRodada` | `[Me+0x3C]` (DATE/Double), conversion at `004BB4F0`-`004BB4FD` |
| `Cd_Rodada` | `[Me+0x74]` (I2), conversion at `004BB674`-`004BB681` |
| `TipoRodada` | `[Me+0x78]` (I4), conversion at `004BB7F9`-`004BB806` |
| `Vl_Linha` | copied into local Variant `var_34` at `004BB920`-`004BB946` |
| `Vl_Bingo` | copied into local Variant `var_44` at `004BBA50`-`004BBA76` |

The SELECT includes additional columns, but this routine's visible reads above are the ones mapped here. Do not infer that `StatusRodada` or the two timing fields are consumed by this particular method unless another read is established.

## 5. Conditional restart and program status update

- If the second native I2 argument (`arg_C`) is nonzero, `004BBF23`-`004BBF3B` calls `Proc_11_13_4AAF50` with `[Me+0x70]` (`ID_Rodada`). The callee builds and executes stored procedure `sp_RestartaVendaRodada` with parameter `ID_Rodada` (name at `004AB238`; argument assignment at `004AB1F6` / `004AB541`). The meaning of the I2 flag itself is not recovered.
- `004BC34C` prepares I2 value `1` and calls `Proc_11_4_4A3230` with `[Me+0x44]`. Its SQL is `UPDATE Programacao SET Situacao = ? WHERE Data = ?`; callee parameter mapping is `Situacao <- arg_C` and `Data <- arg_8`. Thus the call corresponds to `Situacao=1` for the schedule date held at `[Me+0x44]`. Database success/commit is not proven.

## 6. Visible UI effects

- `lblRodada` (`+0x390`, ID 38) receives `Rodada N? ` plus the formatted round number based on `[Me+0x74]` at `004BBAB6`-`004BBB3C`.
- `lblTipoRodada` (`+0x394`, ID 39) receives the result of `Proc_5_2_4872C0([Me+0x78])` at `004BBBC9`-`004BBBF0`. That helper compares the `DescTipoRodada` value and has these observed strings: `Teste`, `Especial`, `Padr?o`, `Pr?mio Garantido`, `Especial (Pr?mio Garantido)`. The numeric code-to-string mapping is not enumerated in this audit.
- `lblAviso` (`+0x304`, ID 3) receives `Venda de Bilhetes Iniciada !!!` at `004BC2C3`-`004BC2EE`.
- A control getter at `+0x31C` (candidate ControlInfo ID 9 by the `0x2F8 + 4*ID` formula; name not resolved) receives `Pr?x ` + formatted `[Me+0x44]` using `dd/mm` and `hh:mm:ss` at `004BBFDF`-`004BC128`.
- `lblRodada` also receives `Rodada [Me+0x74] - Aguardando p/in?cio do sorteio` at `004BC410`-`004BC47E`.

The control identities for `lblRodada`, `lblTipoRodada`, and `lblAviso` are from AUD-899; Caption setter semantics are from AUD-900.

## 7. Remaining unknowns and boundaries

1. The business meaning of `[Me+0x3A]` and the second I2 argument (`arg_C`) is not recovered.
2. The exact identity/name of the object in `[Me+0x68]` and its query producer are not proven here.
3. The `Proc_11_15_4AC310` helper performs additional franchise/configuration work beyond the latest-round SELECT; not all of that helper is reconstructed in this audit.
4. The numeric mapping for `TipoRodada` values is not enumerated.
5. `Vl_Linha` and `Vl_Bingo` are proven to be read into local Variants, but their subsequent semantic use is not claimed here.
6. Static ADO calls do not prove transaction commit or persistent database state.
7. Keep the public alias `IniciaRodada` qualified as a MethodLinks candidate; the native `Proc_15_19_4BA3C0` identifier remains authoritative until independent name confirmation.

## Sources

- `Nova pasta/frmSorteioRandomico.frm`, `Proc_15_19_4BA3C0`, `004BA3C0`-`004BC778`.
- `Nova pasta/qryBINGO.bas`: `Proc_11_1_4A11E0`, `Proc_11_15_4AC310`, `Proc_11_13_4AAF50`, `Proc_11_4_4A3230`.
- `Nova pasta/basRotinasBingo.bas`: `Proc_5_2_4872C0`.
- AUD-889, AUD-899, AUD-900.
