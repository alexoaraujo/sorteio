# AUD-933 - Cross-branch candidate SQL body for sp_FinalizaRodada

Date: 2027-01-01
Client procedure: `frmSorteioRandomico.Proc_15_40_4D1D50` (MethodLinks alias candidate `FinalizarRodada`).

## 1. Candidate SQL artifact and catalog match

The `decompiler` branch (`b1dcefca3f9e28227c91d5b49edd0e5bcad50248`) contains `decompiler/SQL/scripts/dbo.sp_FinalizaRodada.StoredProcedure.sql`:

- Bytes: 1,306.
- SHA-256: `5daaa5a788c406a9a20e138575b31c53be159f49e6ca8177640759af0574588e`.
- Git blob: `1530ac03c614f0c69a0d90f904af35d07233edce`.
- Header: `USE [dbBingo]`; script date `12/16/2026 15:51:05`.

The `audit/dbbingo-origem-2004-20261215` catalog branch (`676640f6769edf5c572ab3751fb934d3bc69eaf7`) records `dbo.sp_FinalizaRodada`, object_id `462`, as a stored procedure with one input parameter `@ID_Rodada int`. Its body is marked `REEXPORT_REQUIRED_SQLCMD_TRUNCATED`. This matches the one-parameter client ADO contract in AUD-914 exactly.

As with AUD-931/AUD-932, the candidate script's database name `dbBingo` differs from the catalog identity `dbBingo_Origem_2004`; no DBID/export manifest ties the uploaded script to that catalog. The SQL body is a high-concordance candidate, not certified original text.

## 2. Candidate T-SQL behavior

The candidate body is:

```sql
DECLARE @ID_Programacao int;
SELECT @ID_Programacao = ID_Programacao
FROM Rodadas
WHERE ID_Rodada = @ID_Rodada;

UPDATE Rodada_Jogadas
SET Fl_Jogou = -1
WHERE ID_Rodada = @ID_Rodada
  AND Cd_Jogada <> 255;

UPDATE Rodadas
SET Dt_FimRodada = GETDATE()
WHERE ID_Rodada = @ID_Rodada;

UPDATE Programacao
SET Situacao = 4 -- Marca a programa??o como efetuada
WHERE ID_Programacao = @ID_Programacao;
```

Consequences in this candidate:

1. Resolves the round's `ID_Programacao` from `Rodadas`.
2. Marks every `Rodada_Jogadas` row in the round as played except sentinel `Cd_Jogada=255`.
3. Writes `Rodadas.Dt_FimRodada=GETDATE()`.
4. Sets the related `Programacao.Situacao=4`; the candidate SQL comment describes this as marking the schedule as completed.

It does not update `Rodadas.StatusRodada`, does not write `Rodadas_Canceladas`, and has no output parameters. These are important distinctions from `sp_InterrompeRodada` and `sp_CancelaRodada` candidate bodies (AUD-932).

## 3. Reconciliation with client flow

AUD-914 proves that `FinalizarRodada` passes only `[Me+0x70]` (`ID_Rodada`) to `sp_FinalizaRodada` as one `adInteger` input (`VT_I4`). The candidate SQL signature matches that ABI.

AUD-917 proves that `SortearBola` calls `FinalizarRodada` when the `FimRodada` output is nonzero. The candidate finalizer then marks all game rows except `Cd_Jogada=255` as played and preserves the sentinel. This is consistent with the DSX `qryBuscaJogoRodada` filter `Fl_Jogou=0` and the terminal `Cd_Jogada=255` handling in AUD-925, insofar as the sentinel row remains eligible.

The candidate's `Programacao.Situacao=4` is a distinct raw value from the client-observed values `1` (IniciaRodada update), `2`/`3` (timer branches), and `6` (CancelarRodada interruption update). Only the candidate SQL comment gives the business gloss ?efetuada? for status 4; no complete enum mapping is asserted.

## 4. Limits

- The body is from the `decompiler` branch upload, not a verified re-export of `dbBingo_Origem_2004`.
- The origin catalog's module payload for object_id 462 is truncated/unverifiable.
- No database or application execution was performed; no commit/transaction behavior is proven.
- This candidate body is not counted as 100% original server-side source recovery.

## Sources

- `origin/decompiler` at `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`: `decompiler/SQL/scripts/dbo.sp_FinalizaRodada.StoredProcedure.sql`.
- `origin/audit/dbbingo-origem-2004-20261215` at `676640f6769edf5c572ab3751fb934d3bc69eaf7`: catalog pending modules and parameter inventory.
- AUD-904, AUD-914, AUD-917, AUD-926, AUD-932.
