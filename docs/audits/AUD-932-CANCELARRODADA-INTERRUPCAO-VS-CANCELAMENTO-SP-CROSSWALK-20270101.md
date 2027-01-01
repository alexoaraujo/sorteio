# AUD-932 - CancelarRodada versus sp_InterrompeRodada / sp_CancelaRodada

Date: 2027-01-01
Caller: `frmSorteioRandomico.Proc_15_18_4B0730` (MethodLinks alias candidate `CancelarRodada`).

## 1. Native client call is sp_InterrompeRodada

AUD-918 establishes the exact call:

- `004B0D9A` calls `qryBINGO.Proc_11_12_4AA570`.
- The sole explicit argument is the address of `[Me+0x70]`, the form's `ID_Rodada`.
- The binder configures `CommandType=4` (`adCmdStoredProc`) and `CommandText="sp_InterrompeRodada"`.
- It creates/reuses one `ID_Rodada` input parameter (`adInteger`, size 4, `VT_I4`).

The available external `.frm/.bas/.cls/.dsr/.dsx` listings contain the `sp_InterrompeRodada` literal in the binder at `004AA75D`/`004AACD0`. No `sp_CancelaRodada` literal or callsite was found in those available listings. This is a scoped negative search, not proof that the procedure is unused elsewhere.

## 2. Candidate SQL body for sp_InterrompeRodada

The `decompiler` branch (`b1dcefca3f9e28227c91d5b49edd0e5bcad50248`) contains `decompiler/SQL/scripts/dbo.sp_InterrompeRodada.StoredProcedure.sql`:

- Bytes: 1,554.
- SHA-256: `ba03b3efeb25731293f96f14d2231a4346a6a63c5872c2db31c1fbd577799e19`.
- Git blob: `59a13c04019f6b64aae30b073be731d9b5217324`.
- Header: `USE [dbBingo]`, script date `12/16/2026 15:51:05`.

The candidate body performs:

1. `UPDATE Rodadas SET StatusRodada=255, Fl_Interrompida=-1, Dt_FimRodada=GETDATE() WHERE ID_Rodada=@ID_Rodada`.
2. `UPDATE Rodada_Config SET Fl_HabilitarPreVenda=0`.
3. `UPDATE Rodada_Jogadas SET Fl_Jogou=-1 WHERE ID_Rodada=@ID_Rodada AND Cd_Jogada<>255`.

The body aligns closely with the client evidence: the UI displays `Interrompida !!!`, states that pre-sale was disabled, and calls this one-parameter stored procedure after the `Programacao.Situacao=6` update (AUD-918/AUD-919). The SQL leaves the `Cd_Jogada=255` sentinel row untouched; combined with `qryBuscaJogoRodada` filtering `Fl_Jogou=0` (AUD-926), that row can remain available to signal the terminal/interrupted state.

## 3. Distinct candidate SQL body for sp_CancelaRodada

The same branch contains `decompiler/SQL/scripts/dbo.sp_CancelaRodada.StoredProcedure.sql`:

- Bytes: 1,056.
- SHA-256: `d844112c7053e1b0e9dc62fcee024122161f341b488db8418e6a85f231baccb0`.
- Git blob: `11bc86c2b74eceeaf563ccc31670f248665a3074`.
- Header: `USE [dbBingo]`, script date `12/16/2026 15:51:05`.

Its body is materially different:

- Four inputs: `@Id_Rodada int`, `@Dt_Cancelamento datetime`, `@Cd_Usuario char(4)`, `@Motivo varchar(1024)`.
- Sets `Rodadas.StatusRodada=254` for the round.
- Inserts an audit row into `Rodadas_Canceladas` with round ID, cancellation timestamp, user code, and reason.

The `dbBingo_Origem_2004` catalog parameter inventory independently records the same signatures: `sp_InterrompeRodada` has one input `@ID_Rodada int`; `sp_CancelaRodada` has four inputs with the types above. This distinction is therefore not based solely on the candidate SQL text.

## 4. Interpretation and limits

The native procedure alias `CancelarRodada` describes a user-facing action, but its observed client call is an interruption workflow through `sp_InterrompeRodada`, not a call to `sp_CancelaRodada`. The two server procedures have different parameter contracts and different state effects (`StatusRodada=255` + interruption/pre-sale flags versus `StatusRodada=254` + cancellation log).

The candidate SQL files come from a branch whose scripts say `USE [dbBingo]`, while the catalog audit identifies `dbBingo_Origem_2004` (DBID 8). Their exact source-database identity is not proven. The origin catalog's module payload for `sp_InterrompeRodada` and `sp_CancelaRodada` was truncated/unverifiable; therefore the candidate bodies are not promoted as authoritative original SQL.

No database execution, application execution, DML, or source modification occurred. The static client ABI is confirmed by AUD-918; the server-side effects are candidate semantics with strong catalog/signature concordance, not runtime proof.

## Sources

- AUD-918, AUD-919, AUD-926, AUD-931.
- `origin/decompiler` at `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`: `dbo.sp_InterrompeRodada.StoredProcedure.sql`, `dbo.sp_CancelaRodada.StoredProcedure.sql`.
- `origin/audit/dbbingo-origem-2004-20261215` at `676640f6769edf5c572ab3751fb934d3bc69eaf7`: `DBBINGO_ORIGEM_2004_PARAMETERS_20261215.csv`, catalog audit/summary.
- `Nova pasta/frmSorteioRandomico.frm` `004B0730`-`004B1283`; `Nova pasta/qryBINGO.bas` `Proc_11_12_4AA570`.
