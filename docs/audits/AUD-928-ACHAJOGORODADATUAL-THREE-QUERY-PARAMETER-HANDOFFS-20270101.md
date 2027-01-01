# AUD-928 - AchaJogoRodadaAtual: three DataEnvironment query-parameter handoffs

Date: 2027-01-01
Procedure: `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, entry `004CE2B0`.

## 1. Consolidated command/parameter map

The DSX query records and native calls now give three strong parameter correlations:

| Native DISPID call | Arguments observed | DSX command and SQL parameter contract | Following accessor / effect |
|---|---|---|---|
| `0x4D6` at `004CE535` | sole procedure argument `pID_Rodada`, I4 Variant | `qryBuscaJogoRodada`, one parameter `ID_Rodada` | `0x583` -> `rsqryBuscaJogoRodada` |
| `0x4F1` at `004CEBB6` | two I4 Variants: `pID_Rodada` and current `Cd_Jogada` read from Field.Value | `qryAtuJogoRodadaAtual`, parameters `pID_Rodada`, `pCd_Jogada`; SQL updates `Rodada_Jogadas.Fl_Jogou = -1` where `ID_Rodada = ?` and `Cd_Jogada = ?` | command call is an update operation; no recordset accessor is required by this SQL |
| `0x4DC` at `004CF37C` | one I4 Variant derived from current `Cd_Jogada` Field.Value | `qryBuscaCadJogada`, one parameter `pCd_Jogada` | `0x4E1` -> `rsqryBuscaCadJogada` later in the same procedure |

The DISPIDs `0x583` and `0x4E1` are independently mapped to their recordset properties by AUD-274. The command-side DISPIDs `0x4D6`, `0x4F1`, and `0x4DC` are correlated by (a) the argument values prepared immediately before each call, (b) DSX SQL parameter counts/names, and (c) the matching command/recordset retrieval flow. Their exact COM member names and signatures have not been independently decoded.

## 2. Native value provenance

### `0x4D6` / `qryBuscaJogoRodada`

- `004CE4E5`: `[EBP+0x0C]` (`arg_C`, `pID_Rodada`) copied into `var_90`.
- `004CE4EE`: Variant type `0x4003` (BYREF I4 representation).
- `004CE527`-`004CE535`: one-argument late-bound call, DISPID `0x4D6`.
- `004CE545`-`004CE55C`: retrieve recordset property `0x583` (`rsqryBuscaJogoRodada`).
- DSX query `qryBuscaJogoRodada` has exactly one parameter, `ID_Rodada`, and selects `Cd_Jogada`/`Descricao` as fields.

Assessment: strong structural mapping of `pID_Rodada` to the query's `ID_Rodada` parameter.

### `0x4F1` / `qryAtuJogoRodadaAtual`

- `004CE963`-`004CE976`: `pID_Rodada` copied into a BYREF I4 Variant (`var_A8` block).
- `004CEABE`: `Field20.get_Value` reads `Cd_Jogada` from the current `rsqryBuscaJogoRodada` row.
- `004CEB03`: `__vbaI4Var` converts that field value to I4 (`var_B0`).
- `004CEB77`-`004CEBA3`: two 16-byte I4 Variant argument blocks are prepared: `pID_Rodada` and the current `Cd_Jogada` value.
- `004CEBA6`-`004CEBB6`: late-bound call with argument count 2, DISPID `0x4F1`.
- DSX `qryAtuJogoRodadaAtual` SQL is `UPDATE Rodada_Jogadas SET Fl_Jogou = -1 WHERE ID_Rodada = ? AND Cd_Jogada = ?`; its parameter names are `pID_Rodada` and `pCd_Jogada`.

Assessment: strong structural mapping of the two arguments to the update command's two SQL parameters. Do not infer database success/commit from the static call.

### `0x4DC` / `qryBuscaCadJogada`

- `004CF2EB`: `Field20.get_Value` reads `Cd_Jogada` from a Field object.
- `004CF330`: `__vbaI4Var` converts it to I4 (`var_A0`).
- `004CF375`-`004CF37C`: one-argument late-bound call, DISPID `0x4DC`, with that I4 Variant.
- `004CF58E`-`004CF59E`: retrieve recordset property `0x4E1`, independently mapped by AUD-274 to `rsqryBuscaCadJogada`.
- DSX `qryBuscaCadJogada` SQL is `SELECT * FROM CadJogada WHERE Cd_Jogada = ?`, parameter `pCd_Jogada`.

Assessment: strong structural mapping of the current `Cd_Jogada` to `pCd_Jogada`. The `0x4E1` recordset retrieval follows additional code (including a `0x583` retrieval); the intervening work does not change the source of the single I4 argument to `0x4DC`.

## 3. Remaining limitations

1. `0x4D6`, `0x4F1`, and `0x4DC` are not assigned human-readable COM member names; the audit records command-level correlations, not decoded method names.
2. The static evidence does not prove the update command at `0x4F1` succeeded, that the DB accepted it, or that a transaction committed.
3. The BOF/EOF object identity checks remain based on repeated command-property retrievals; no pointer equality comparison is present.
4. The business semantics/range of `Cd_Jogada`, including comparison to `255`, remain unknown.

## Sources

- `Nova pasta/frmSorteioRandomico.frm`, `AchaJogoRodadaAtual`, `004CE4E5`-`004CF59E`.
- `Nova pasta/envJogoBingo.dsx`, UTF-16LE records for `qryBuscaJogoRodada`, `qryAtuJogoRodadaAtual`, and `qryBuscaCadJogada`.
- AUD-274, AUD-924, AUD-925, AUD-926, AUD-927.
