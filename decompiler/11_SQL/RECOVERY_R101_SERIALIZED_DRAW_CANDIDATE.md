# R101 — Serialized draw candidate contract (disposable SQL only)

## Observed legacy condition

The existing full-schema race harness reproduces two independent `sp_SORTEIO` sessions computing `BolaNum=1` before the card-row update serializes them. The current PR remains a characterization of legacy behavior; it does not alter `sp_SORTEIO`, add a production index, or claim that a remediation is already validated.

## Candidate synchronization contract

A candidate writer must hold one per-round exclusive lock from before the `COUNT(*) + 1` calculation until both the card-state update and `BolasRodada` insert have committed. Two candidate lock strategies are retained for later review:

1. `sys.sp_getapplock` with `@LockMode='Exclusive'`, `@LockOwner='Transaction'`, and a stable resource key derived from `ID_Rodada`.
2. A transaction-scoped `UPDLOCK, HOLDLOCK` on a stable `Rodadas` row for that round before calculating the sequence.

A unique filtered index on `(ID_Rodada, BolaNum) WHERE Fl_Cancelada=0` is a possible final invariant, but it is not a substitute for the transaction: the legacy writer updates card state before inserting the ball, so a uniqueness failure without a surrounding transaction could leave partial state. Existing duplicate active rows and cancellation semantics must be assessed before any index is proposed for a real database.

## New test-only model

`run_serialized_candidate_smoke()` in `full_schema_smoke.py` exercises only a synthetic writer against the disposable `dbBingo` created by the SQL Server 2022 workflow. It does not call or patch `dbo.sp_SORTEIO`. It:

- creates a synthetic round and isolated test-state row;
- holds a transaction-owned application lock in one session while a second independent session waits on the same per-round resource;
- recalculates `COUNT(*) + 1` after lock acquisition, updates test state, inserts `BolasRodada`, and commits in one transaction;
- asserts the two distinct balls receive sequence numbers 1 and 2, and that the test state advances twice;
- injects an error after a test-state update and verifies rollback preserves the committed state.

The expected output is a test-only candidate contract, not proof of equivalence to the legacy application. SQL Server 2022 CI results do not establish SQL Server 2008 R2 runtime behavior. No production database or original schema is modified.

## CI evidence — 2026-12-23

SQL Server 2022 disposable workflow run `51359825903` passed. The candidate's second independent session (SPID 56) was observed waiting on `LCK_M_X` for the `APPLICATION` resource while blocked by SPID 55. After release, the first worker received `BolaNum=1` and the second received `BolaNum=2`; persisted active sequence groups were `[[1,1,1],[2,1,1]]`. The test-only card state advanced to 2. The intentional post-update error was observed, rollback ran, and the state remained 2. Artifact: `sorteio-full-dbBingo-schema-smoke`.

This demonstrates the candidate synchronization contract in the isolated model only. It is not a patch or behavioral certification of `sp_SORTEIO`, and it does not validate execution on SQL Server 2008 R2.
