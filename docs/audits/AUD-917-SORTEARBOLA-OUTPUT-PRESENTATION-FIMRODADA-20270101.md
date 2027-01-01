# AUD-917 - SortearBola output presentation and end-of-round transition

Date: 2027-01-01
Procedure: `frmSorteioRandomico.Proc_15_38_4D0750` (MethodLinks/error-context alias candidate `SortearBola`).

## 1. Output mapping from sp_SORTEIO

AUD-915 establishes the seven-parameter ADO contract and the caller locals. AUD-916 connects `Cartela` to the Bilhete control. This audit resolves the remaining presentation and state-transition uses:

| Caller local | sp_SORTEIO parameter | Native use after call |
|---|---|---|
| `var_30` | `Cd_Jogada` (I2 output) | passed to helper `00486EA0` (`DescJogada` alias candidate); returned BSTR goes to `lblStatus.Caption` and is reused for `lblQtArmado.Caption` |
| `var_28` | `Qt_JogadoresParaBater` (I2 output) | appended to the `lblQtArmado` message when positive |
| `var_24` | `Cartela` (BSTR output) | passed through slot `+0x7B4` to `Proc_15_41_4D38A0` / `Bilhete.NumerosCartela` (AUD-916) |
| `var_2C` | `FimRodada` (Boolean output) | controls whether the timer is re-enabled or `FinalizarRodada` is called |

## 2. DescJogada mapping and labels

`00486EA0` is `basRotinasBingo.Proc_5_1_486EA0`. Its error context at `00487044` is `"DescJogada"` and module context at `00487052` is `"basRotinasBingo"`; treat `DescJogada` as a strongly supported alias, not recovered source text.

The helper converts the input to I2 and maps these observed values:

| `Cd_Jogada` | Returned BSTR |
|---:|---|
| 3 | `Quina` |
| 4 | `Loto` |
| 5 | `Cancel.` |
| 6 | `Em Venda` |
| 7 | `Encerrada` |
| 8 | `Proces. Pr?-Venda` |

No additional numeric values are assigned a meaning by this audit.

The returned description is assigned to `lblStatus.Caption` through control getter candidate `+0x334` (ControlInfo ID 15) and `_Label.put_Caption` slot `+0x54` at `004D1446`. The same label object is then called through vtable slot `+0x1C8` at `004D14CF`; this member is not named here.

For `lblQtArmado` (getter candidate `+0x310`, ControlInfo ID 6), the method uppercases the same `DescJogada(Cd_Jogada)` result, concatenates literal `" para bater o pr?mio "` and `CStr(Qt_JogadoresParaBater)`, and assigns Caption at `004D1628` when `Qt_JogadoresParaBater > 0`. When the count is not positive, `rtcImmediateIf` selects the empty BSTR backed at `00418F58`. The label is then called through vtable slot `+0x1C8` at `004D16EE`; member name remains unresolved.

## 3. FimRodada state transition

At `004D1745`-`004D174B`, the procedure sign-extends `var_2C` and tests it:

- **`FimRodada == 0`:** obtains `tmrSorteio` through getter candidate `+0x30C` (ControlInfo ID 5, `VB.Timer`) and calls vtable slot `+0x5C` at `004D1789` with `-1`. AUD-727 maps IID `33AD4F29-6699-11CF-B70C-00AA0060D393` / `VB6._Timer` slot `+0x5C` to `put_Enabled`. Thus this branch sets `tmrSorteio.Enabled = True`.
- **`FimRodada != 0`:** branches to `004D17D5` and calls form slot `+0x7B0` at `004D17E5`. AUD-726 maps this slot to target `004D1D50` (`Proc_15_40_4D1D50`), entry match `SIM`; MethodLinks alias `FinalizarRodada` still has `name_match_status=DIVERGENTE`. Retain the native procedure name in source reconstructions.

`Proc_15_40_4D1D50` itself disables `tmrSorteio` through `VB6._Timer.put_Enabled` at `004D1EE7` (AUD-727/AUD-904), consistent with the end-of-round branch.

## 4. Integrated flow

The resulting statically supported path is:

`sp_SORTEIO` outputs -> `SortearBola` presentation (`lblStatus`, `lblQtArmado`, Bilhete) -> `FimRodada` branch -> either re-enable `tmrSorteio` or call `FinalizarRodada` -> `sp_FinalizaRodada` client binder (AUD-914).

This closes the client-side call chain from the stored-procedure Boolean output to the finalization method, without claiming the SQL-side semantics of either stored procedure.

## Limits

- `DescJogada`, `SortearBola` and `FinalizarRodada` remain aliases/candidates; retain native `Proc_*` names where name_match_status is divergent.
- `lblStatus` and `lblQtArmado` are resolved through ControlInfo + getter-slot correlation; no runtime object-pointer identity was observed.
- The two calls at vtable slot `+0x1C8` are left unnamed.
- The server-side SQL bodies and database effects are unknown; no application or database execution occurred.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` at `004D13CF`-`004D17E5`.
- `Nova pasta/basRotinasBingo.bas` `Proc_5_1_486EA0`, `00486EA0`-`0048729D`.
- AUD-726, AUD-727, AUD-898, AUD-915, AUD-916, AUD-904, AUD-914.


### Candidate SQL semantics and provenance (AUD-931)

A SQL candidate for `sp_SORTEIO`/`sp_SORTEIO_Ganhadores` exists on branch `decompiler`; its 7/7 and 6/6 parameter signatures match the `dbBingo_Origem_2004` catalog, and all 41 procedure names/37 parameterized signatures match after type-alias normalization. The original catalog payload still marks both bodies truncated, and the candidate script says `USE [dbBingo]` rather than the catalog name `dbBingo_Origem_2004`; therefore the body is not promoted to authoritative original SQL. In that candidate, `FimRodada=-1` only when a prize is detected and no next unplayed game exists. The candidate also has a potential conflict: it sets `Fl_Jogou=-1` on the selected next game, while `qryBuscaJogoRodada` filters `Fl_Jogou=0`. See AUD-931.


### Candidate finalization SQL semantics (AUD-933)

When the `FimRodada` output is nonzero, the client calls `FinalizarRodada`; its one-parameter binder is `sp_FinalizaRodada`. A candidate SQL body on branch `decompiler` marks the round's `Rodada_Jogadas` played except sentinel `Cd_Jogada=255`, sets `Rodadas.Dt_FimRodada`, and marks the related `Programacao.Situacao=4` (comment: completed). The candidate is not certified as the exact `dbBingo_Origem_2004` body. See AUD-933.
