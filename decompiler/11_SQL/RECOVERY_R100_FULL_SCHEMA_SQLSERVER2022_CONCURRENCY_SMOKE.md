# R100 — SQL Server 2022 full-schema and concurrency smoke

Date: 2026-12-23  
Branch: `work/full-schema-legacy-regressions-20261223`  
Test commit: `c5cdfb9bcd1d37629a0574b9299ab761d811121a`  
Workflow run: [51334619423](https://github.com/alexoaraujo/sorteio/actions/runs/51334619423)  
Artifact: `sorteio-full-dbBingo-schema-smoke` (artifact ID `17663900446`)

## Execution scope

The workflow created a disposable SQL Server 2022 instance and installed the versioned source `decompiler/SQL/scripts/schema_dbBingo_2004.sql`. It did not connect to the local SQL Server, `dbBingo_origem_2004`, or any production database. No legacy procedure, trigger, or source DDL was changed.

Source identity:
- Git blob SHA-1: `bd9ee06d43ce9c04a6534a5e85ca7847bfb5edb2`
- SHA-256: `58e9ad380095b5b29ccb3a1aec01b623346d472a49aed33c6ae2a2520516413d`
- Batches: 988 total; 984 executed.
- Installed catalog: 161 tables, 41 procedures, 4 views, 4 user-defined types, 2 rules.
- Four views were skipped because they reference external `dbVideoBingo` objects or depend on those skipped views; four local views were created.

## Legacy column and index contracts

All seven assertions passed:
- `BolasRodada.Chave`: `int IDENTITY NOT NULL`, primary key.
- `BolasRodada.BolaNum`: `tinyint NOT NULL`, not identity and not primary key.
- `Cartelas.Qt_BolasLinha1`, `Qt_BolasLinha2`, `Qt_BolasLinha3`, `Qt_BolasLinhaProvavel`, and `Qt_LinhasFechadas`: `tinyint NOT NULL`.
- No unique two-key index on `(ID_Rodada, BolaNum)`.

## Procedure behavior exercised

The synthetic smoke passed:
- `sp_SORTEIO` draw and cancel fixtures.
- `sp_FinalizaRodada` finalization fixture.
- Line winner and bingo winner branches through the versioned procedures.
- Repeated cancellation: SQLSTATE `22003`, native SQL Server error 220, `tinyint` overflow at value `-1`; the persisted card and ball state remained equal to the state after the first cancellation.

The observed line and bingo fixtures persisted the expected winner rows and round states. These are controlled synthetic fixtures, not a claim of full application equivalence.

## Automated two-session race reproduction

The new harness uses two independent ODBC connections and a separate blocker transaction:
1. A synthetic round and one synthetic card were inserted.
2. The blocker session (SPID 54) acquired and retained an exclusive row lock by issuing a no-op update to the target card.
3. Worker sessions 55 and 56 called the unmodified `dbo.sp_SORTEIO` concurrently for distinct balls 7 and 8.
4. Before releasing the blocker, DMV observations showed both sessions waiting on `LCK_M_U` for the same resource `RID: 5:1:552:3`; session 55 was blocked by 54 and session 56 was queued behind 55.
5. The blocker was rolled back; both procedure calls completed successfully.
6. The resulting active sequence group was `BolaNum=1, COUNT(*)=2, COUNT(DISTINCT BolaSorteada)=2`.
7. The card state was `Sorteado=3, Qt_BolasLinha1=2`.

This is a deterministic reproduction of the previously observed race in the versioned SQL Server 2022 schema using the unmodified legacy procedure. It does not prove that every deployment has identical trigger sets, isolation options, or execution plans. No repair or uniqueness constraint was added because that would change legacy behavior and requires a separate business-contract decision.

## Result and limits

Workflow run `51334619423` completed with conclusion `success`; all job steps, including schema install, procedure smoke, concurrency assertions, artifact upload, and container cleanup, succeeded.

This validates the tested database contracts and the reproduced race on the disposable SQL Server 2022 fixture. It does not establish application-level equivalence, runtime behavior of the original PE, or correctness of any proposed persistence fix.
