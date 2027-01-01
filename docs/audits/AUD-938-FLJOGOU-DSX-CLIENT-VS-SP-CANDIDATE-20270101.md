# AUD-938 - Fl_Jogou transition: DSX/client contract vs candidate sp_SORTEIO_Ganhadores

Date: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Base HEAD: `198dfbb074fadec8bbbbef02798ac4eb45d201d4`

## Executive result

The serialized DataEnvironment query and native client contain an explicit transition from `Fl_Jogou=0` to `Fl_Jogou=-1`. The cross-branch candidate body for `sp_SORTEIO_Ganhadores` independently marks the selected next `Cd_Jogada` as `-1` after updating `Rodadas.StatusRodada`. If that candidate body were the exact server implementation paired with this DSX/client version, the update could cause the next client query to filter out the game that the server just selected. This is a material compatibility conflict, but it is **not** proof of a defect in the original application: the SQL candidate's provenance/database identity is unresolved and version drift remains possible.

## Evidence A - serialized DSX query

`envJogoBingo.dsx` is a 15,356-byte serialized stream. Its layout was replayed read-only with the existing `verify_dsx_runtime_layout.py` parser: 1 connection, 34 commands, 79 parameters, exact EOF alignment. The command inventory at `DSX_COMANDOS_COMPLETO.csv` records:

- command `qryBuscaJogoRodada`, command DISPID `0x4D6`, recordset DISPID `0x583`;
- SQL: `SELECT Rodada_Jogadas.ID_Rodada, Rodada_Jogadas.Cd_Jogada, CadJogada.Descricao, Rodada_Jogadas.Ordem FROM Rodada_Jogadas LEFT JOIN CadJogada ON Rodada_Jogadas.Cd_Jogada = CadJogada.Cd_Jogada WHERE Rodada_Jogadas.ID_Rodada = ? AND Rodada_Jogadas.Fl_Jogou = 0 ORDER BY Rodada_Jogadas.Ordem`;
- one parameter, `ID_Rodada`.

This is serialized designer evidence, not a guess based on the candidate SQL.

## Evidence B - native client operation

`frmSorteioRandomico.frm`, procedure entry `004CE2B0` (`AchaJogoRodadaAtual` candidate):

1. `004CE527`-`004CE535`: invokes late-bound command DISPID `0x4D6` with the procedure's `pID_Rodada` argument.
2. `004CE545` and following: retrieves recordset DISPID `0x583` (`rsqryBuscaJogoRodada`); recordset state is checked and the row is navigated/read.
3. `004CEA0B`-`004CEABE`: prepares the `Cd_Jogada` field lookup and reads `Field.Value`; `004CEB03` converts the returned Variant to I4.
4. `004CEB77`-`004CEBB6`: prepares two I4 Variant arguments, `pID_Rodada` and the current row's `Cd_Jogada`, then invokes command DISPID `0x4F1`.
5. DSX command `qryAtuJogoRodadaAtual` (`0x4F1`) has the exact SQL contract `UPDATE Rodada_Jogadas SET Fl_Jogou = -1 WHERE ID_Rodada = ? AND Cd_Jogada = ?`, with parameters `pID_Rodada` and `pCd_Jogada`.
6. Later code navigates/reads the `qryBuscaJogoRodada` recordset and compares `Cd_Jogada` against the `255` sentinel.

The command correlation is structural: argument values/count, DSX parameter contract, and the surrounding recordset flow. The exact human-readable COM member name for `0x4F1` is not independently decoded. Static call evidence does not prove database success or commit.

## Evidence C - cross-branch SQL candidate

Candidate file on branch `decompiler`:
`decompiler/SQL/scripts/dbo.sp_SORTEIO_Ganhadores.StoredProcedure.sql` (blob `1530ac03c614f0c69a0d90f904af35d07233edce`, 1,306 bytes, header `USE [dbBingo]`, Script Date 12/16/2026). In the candidate body, after `@Fl_BateuJogo=-1`:

- it checks for a row in `Rodada_Jogadas` with `Fl_Jogou=0` and `Cd_Jogada<>255`;
- selects the first such `Cd_Jogada` ordered by `Ordem`;
- assigns that value to `Rodadas.StatusRodada`;
- then executes `UPDATE Rodada_Jogadas SET Fl_Jogou=-1 WHERE ID_Rodada=@ID_Rodada AND Cd_Jogada=@Cd_Jogada`.

The candidate body therefore marks the selected *next* game as played before returning control.

## Conflict model

Assuming a single shared database state and this candidate body being paired with the DSX/client version:

1. The server candidate chooses the next row where `Fl_Jogou=0`.
2. It writes `Fl_Jogou=-1` for that chosen `Cd_Jogada`.
3. The client query `qryBuscaJogoRodada` filters on `Fl_Jogou=0`, so that row is no longer eligible for its next query.
4. The client-side `qryAtuJogoRodadaAtual` independently marks the current row as `-1` after reading it.

This is a potential double-owner / early-consumption conflict. It may result from different software/database versions, a candidate SQL body that is not the matching source, or an undocumented lifecycle boundary. The static evidence does not select among these explanations.

## What is and is not established

**Established:** the DSX query filter, DSX update statement and parameters, native client argument flow, and the candidate SQL's update order.

**Not established:** that the candidate stored procedure is the original body deployed with this executable; that the branch `decompiler` SQL was deployed to `dbBingo_Origem_2004`; that both client and server updates run in the same transaction/version; the runtime order across server and client for every draw; or that the observed conflict caused an actual skipped game.

The candidate SQL was previously found under `USE [dbBingo]`, while the catalog branch represents `dbBingo_Origem_2004`; the source/upload provenance is not sufficient to certify identity. The candidate body must not be used to rewrite original SQL or client logic.

## Next evidence required

1. Obtain the exact deployed body/version of `sp_SORTEIO_Ganhadores` from a matching database backup/catalog or trusted deployment artifact.
2. Establish the exact executable and DSX versions paired with that database.
3. Trace the full `SortearBola` -> `sp_SORTEIO` -> `sp_SORTEIO_Ganhadores` -> client `AchaJogoRodadaAtual` lifecycle, including whether the client query is rerun after the server update and when `qryAtuJogoRodadaAtual` is invoked.
4. Only then decide whether this is version drift, a duplicate state transition, or a genuine logic defect.

## Validation and scope

The DSX structural parser completed successfully with 34 command records and 79 parameter records. This audit is documentation-only. No SQL was executed; no database, executable, OCX, VB6 source, DSX, or untracked form/FRX file was changed.


## Addendum AUD-951 — transição candidata de Fl_Jogou

O SQL candidate sp_SORTEIO_Ganhadores seleciona a próxima jogada não marcada (Fl_Jogou = 0, Cd_Jogada <> 255), atualiza Rodadas.StatusRodada e marca a jogada selecionada como Fl_Jogou = -1. Esse update ocorre no ramo de transição após vitória (Linha/Bingo). O binder cliente qryAtuJogoRodadaAtual também marca Fl_Jogou = -1 para o ID_Rodada/Cd_Jogada fornecidos.

As duas atualizações podem ser complementares: uma marca a jogada informada pelo cliente e a outra avança/consome a próxima jogada após uma vitória. Sem o SQL implantado e sem a ordem de execução confirmada, não é possível concluir que ambas atingem a mesma linha nem que exista defeito. A hipótese de conflito permanece ABERTA, mas NÃO CONFIRMADA. Ver AUD-951.
