# R99 — Full-schema legacy SQL regression contracts

Date: 2026-12-23  
Base: `decompiler` at `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`  
Work branch: `work/full-schema-legacy-regressions-20261223`

## Scope and safety

This change is limited to the disposable SQL Server smoke test and this evidence note. It does not alter the legacy stored procedures, triggers, schema source, production data, or the original database `dbBingo_origem_2004`.

The observed database used for prior reproductions was the authorized test copy `dbBingo`. The smoke test itself is configured for a disposable SQL Server database and must not be pointed at the original database.

## Reproduced legacy behavior

A prior controlled two-session experiment against the full-schema `dbBingo` copy executed the unmodified `dbo.sp_SORTEIO` concurrently:

1. A blocker session held an exclusive lock on the target card row.
2. Two independent sessions entered `sp_SORTEIO` for the same round and distinct balls.
3. DMV observations showed session B waiting on the blocker and session C waiting behind session B at the card update.
4. Both procedure calls completed after the blocker was released.
5. The resulting `BolasRodada` rows both had `BolaNum=1`, while the balls differed.
6. The duplicate active sequence group count was one.

This establishes a real race in the observed legacy procedure/schema combination. It does not establish that every deployment has identical triggers, indexes, isolation settings, or execution plans.

## Full-schema contracts now asserted

`full_schema_smoke.py` now checks before the fixture runs:

- `BolasRodada.Chave` is an `int IDENTITY`, non-null and primary key.
- `BolasRodada.BolaNum` is non-null `tinyint`.
- The five legacy `Cartelas` counters remain non-null `tinyint`.
- No unique two-column key index enforces `(ID_Rodada, BolaNum)`.

It also upgrades repeated-cancellation characterization to a required assertion:

- First cancellation produces the known full-schema state.
- Second cancellation must fail with the SQL Server tinyint overflow (native error 220; attempted value -1).
- The card and ball state must remain equal to the state after the first cancellation.

The separate simplified-fixture tests remain characterization aids and are not treated as proof of full-schema equivalence.

## Known limitation / next regression

The concurrent `sp_SORTEIO` race is documented from an actual controlled reproduction but is not yet automated in this smoke test. A future integration harness must use two independent connections and deterministic lock coordination, verify the duplicate active sequence, and guarantee cleanup in a disposable database. Do not "fix" the procedure or add a uniqueness constraint until the legacy behavior and intended business contract have been reviewed.

## Validation status

- Source schema confirms all seven asserted columns are non-null; `BolasRodada.Chave` is identity and primary key.
- The updated Python smoke test has not yet been executed in CI or against SQL Server in this commit.
- No production database was accessed or modified as part of this repository update.
