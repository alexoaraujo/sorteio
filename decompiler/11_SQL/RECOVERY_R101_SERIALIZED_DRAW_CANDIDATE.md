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

## SQL Server 2008 R2 SP3 compatibility smoke

A separate Windows-authenticated SQLCMD run executed the same candidate lock contract against the local SQL Server 2008 R2 SP3 engine (`10.50.6220.0`). The test was confined to isolated user tables created and dropped in `tempdb`; it did not connect to `dbBingo`, `dbBingo_origem_2004`, or any application database.

- First worker acquired the transaction-owned application lock immediately (`sp_getapplock` return 0) and held it while the second worker attempted the same resource.
- Second worker received return 1, confirming acquisition after waiting.
- The two sessions produced distinct sequence values 1 and 2; verification rows were `SEQ|1|1|1` and `SEQ|2|1|1`.
- The test-state row reached 2; an intentional error after a later update was caught and rolled back, preserving state at 2.
- Temporary test tables were dropped; a follow-up catalog check found zero matching tables.

Reproducer: `run_sql2008r2_applock_candidate_smoke.ps1`. Result: `sql2008r2-applock-candidate-smoke.json`. This validates availability and behavior of the candidate synchronization pattern on the SQL Server 2008 R2 SP3 engine, but it still does not call or modify the legacy `sp_SORTEIO` procedure or establish full application equivalence.

## Unchanged legacy procedure under a test-only transaction/application-lock wrapper

The next SQL Server 2022 disposable run added a second, stronger fixture: two independent sessions call the unchanged versioned `dbo.sp_SORTEIO` procedure, but each call is enclosed by an outer transaction that acquires the same exclusive transaction-owned `sp_getapplock` resource for the round. The first session holds the lock while the second attempts acquisition; the DMV confirms the second session waits on `LCK_M_X` for the `APPLICATION` resource.

Run `51362532788` passed. The first worker received application-lock result 0 and the second received 1 after waiting. Both legacy procedure outputs matched the no-winner fixture contract. Distinct balls 7 and 8 persisted as active `BolaNum` 1 and 2 (`[[1,1,1],[2,1,1]]`), and the card state was `[3,2]`. This demonstrates that the candidate wrapper serializes the actual versioned `sp_SORTEIO` writer in the disposable SQL Server 2022 schema.

The wrapper is test-only: `sp_SORTEIO` was not changed. The versioned schema fixture does not install the original 31 triggers, so this is not yet a full trigger-side-effect integration proof. The SQL Server 2008 R2 SP3 run remains a primitive-level synthetic test; it did not invoke `sp_SORTEIO`. Artifact: `sorteio-full-dbBingo-schema-smoke`.


## SQL Server 2008 R2 SP3 — unchanged legacy procedure wrapper

A second Windows-authenticated test ran the actual versioned dbo.sp_SORTEIO procedure on SQL Server 2008 R2 SP3 (10.50.6220.0), inside a test-only outer transaction and per-round transaction-owned sp_getapplock. It used the authorized dbBingo test copy only; dbBingo_origem_2004 was never opened. The database had zero pre-existing rows in the fixture tables and zero user triggers.

- Worker 1 acquired the lock immediately (return 0); worker 2 waited and acquired it afterward (return 1).
- Both unchanged sp_SORTEIO calls returned the expected no-winner outputs.
- Distinct balls 7 and 8 persisted as active BolaNum 1 and 2; card state was [3,2].
- Cleanup returned zero remaining rows for the created Rodadas, Cartelas, Programacao, BolasRodada, IndiceBolas, Rodada_Jogadas, and GanhadoresRodada fixture rows.
- DBCC CHECKDB(dbBingo) completed without reported errors; a follow-up catalog/count query confirmed all fixture tables empty and user triggers still zero.

Reproducer: run_sql2008r2_legacy_sp_sorteio_applock_smoke.ps1. Evidence: sql2008r2-legacy-sp-sorteio-applock-smoke.json. The legacy procedure itself was not edited. The test copy has no original triggers, so trigger integration remains a separate outstanding validation.


## SQL Server 2008 R2 SP3 — actual procedure with four draw-relevant triggers

The four draw-relevant trigger definitions were extracted read-only from dbBingo_Origem_2004, reviewed for credential-keyword and external-database flags, and installed temporarily only in the authorized dbBingo test copy. The exact source definitions and hashes are preserved under decompiler/SQL/scripts/triggers_draw_subset/ and trigger_inventory_dbBingo_2004.json.

The SQL Server 2008 R2 SP3 test ran the unchanged dbo.sp_SORTEIO through the same transaction-owned per-round application-lock wrapper while tr_NovaRodada, tr_CompraMeta, tr_Qt_BolasTotal, and tr_CartelasAUX were installed. Worker 1 acquired the lock immediately (0); worker 2 waited and acquired it afterward (1). Both procedure outputs matched the no-winner fixture. Active sequence groups were [[1,1,1],[2,1,1]], and card state was Sorteado=3, Qt_BolasLinha1=2, Qt_BolasTotal=2. The Qt_BolasTotal result confirms the trigger's recalculation path ran.

The fixture did not enter the status conditions for tr_CompraMeta (old status 11) or tr_CartelasAUX (transition to 255); those two triggers were installed but their guarded branches were not exercised. tr_NovaRodada ran on round insertion. Cleanup removed the round, card, program, config, ball/index rows, and all four triggers. Follow-up counts for all relevant tables and user triggers were zero; DBCC CHECKDB(dbBingo) reported no errors.

Reproducer: run_sql2008r2_legacy_sp_sorteio_draw_triggers_smoke.ps1. Evidence: sql2008r2-legacy-sp-sorteio-draw-triggers-smoke.json. Only dbBingo was modified temporarily; dbBingo_Origem_2004 was never modified or used for execution. dbo.sp_SORTEIO was not changed.


## SQL Server 2008 R2 SP3 — isolated trigger-branch characterization

A separate transaction-only test exercised the guarded branches of the same four original trigger definitions in dbBingo. It confirmed: tr_NovaRodada populated the matching Programacao ID and SuperBingo value; tr_CompraMeta created two Cd_Jogada=12 rows with prizes 100 and 0 after the two specified Rodadas updates and reset Rodada_Config.Vl_Acumulado to 0; tr_Qt_BolasTotal recalculated Qt_BolasTotal to 1; and tr_CartelasAUX copied one card snapshot with Qt_BolasTotal=1 after the status transition to 255. All test state was rolled back, all four triggers were dropped, and follow-up counts for Rodada_Config, Rodadas, Programacao, Cartelas, GanhadoresRodada, CartelasAux and user triggers were zero.

Reproducer: run_sql2008r2_draw_trigger_branch_smoke.ps1. Evidence: sql2008r2-draw-trigger-branches-smoke.json. This test runs only on the authorized dbBingo copy; it does not execute triggers on or modify dbBingo_Origem_2004.


## Full trigger dependency inventory

A names-only, hash-locked regex inventory was generated from all 31 read-only extracted trigger definitions. It identifies seven triggers touching draw/card/round/winner/prize objects: tr_AtualizaVendidas, tr_CartelasAUX, tr_CompraMeta, tr_NovaRodada, tr_Premiacao, tr_Qt_BolasTotal, and tr_SacaPremiacao. Four trigger definitions were selected as the core round/card subset and exercised above. The other three are downstream: tr_AtualizaVendidas has a credential-keyword flag; tr_Premiacao and tr_SacaPremiacao have prize/credit side effects and require separate fixture review. Across all 31 definitions, four contain credential-related keywords and six contain external database references.

The inventory records only object names, procedure-call names, Boolean review flags, and source hashes; it does not expose string literal values. It is a regex-based dependency aid, not a complete SQL parser. Reproducer: trigger_dependency_audit.py. Output: trigger_dependency_inventory.json.


## Complete trigger-source preservation and literal review

All 31 active trigger definitions are now preserved under decompiler/SQL/scripts/triggers_original/, with original source hashes, ANSI_NULLS/QUOTED_IDENTIFIER settings, and explicit USE dbBingo guards. A lexical review found four credential-related terms only in SQL identifiers/column names; it found zero credential-keyword string literals, zero connection-string literals, zero long high-entropy non-space literal candidates, and zero dynamic-SQL trigger definitions. Six definitions reference external dbVideoBingo objects and need that database for runtime integration tests. The four core draw/card triggers remain the only subset installed and exercised together with sp_SORTEIO so far. Re-run the names-only audit with trigger_dependency_audit.py; the full report is trigger_dependency_inventory.json.


## Downstream sales and prize trigger branches — SQL Server 2008 R2 SP3

A rollback-only fixture exercised the remaining three draw-related triggers in dbBingo. tr_AtualizaVendidas assigned one card to a synthetic player, updated Rodadas and Rodada_Jogadores counters, debited one credit, and inserted ContaCorrente movement type 11. tr_Premiacao rounded a synthetic prize of 12.345 to 12.35 and added it to Jogador.Premios. tr_SacaPremiacao with TipoOperacao=4 marked the request status 2 and reduced the prize balance from 12.35 to 2.35; this path did not call the credit/conversion procedures. The full fixture was rolled back, all three triggers were dropped, and follow-up counts for all affected tables and user triggers were zero.

Reproducer: run_sql2008r2_downstream_sales_prize_triggers_smoke.ps1. Evidence: sql2008r2-downstream-sales-prize-triggers-smoke.json. The TipoOperacao=1 credit/conversion path in tr_SacaPremiacao remains untested. The 24 non-draw triggers have source preservation and dependency inventory only, not behavioral coverage. Consolidated coverage: trigger_test_coverage.json.


## R102 — Remaining trigger validation plan (static dependency triage)

The versioned coverage manifest reports 7 of 31 original triggers behaviorally exercised in isolated fixtures. The remaining 24 are not implicitly considered safe or covered. A static read of `trigger_dependency_inventory.json` partitions the outstanding set as follows:

### External database dependency — 6 triggers

- `tr_AtualizaAssociado`
- `tr_NovoAssociado`
- `tr_NovoAssociadoCadAcesso`
- `tr_VideoBingo`
- `tr_VideoBingo_NovoJogador`
- `tr_VideoBingoTransf`

These require a disposable, schema-compatible `dbVideoBingo` fixture before behavioral execution. Do not point tests at the live external database. Three of these definitions (`tr_NovoAssociadoCadAcesso`, `tr_VideoBingo`, `tr_VideoBingo_NovoJogador`) have credential-related keyword matches in SQL identifiers only; the inventory reports zero credential-related string literals and zero connection-string literals. This is a review flag, not evidence of an embedded secret.

### Procedure-coupled triggers — 3 triggers

- `tr_BonificaCompra` calls `sp_BonusCompraConversao`.
- `tr_PromocaoCredito` calls `sp_Creditos`.
- `tr_RetornoTecBan` calls `sp_Creditos`.

These should be tested only after the called procedure contracts and their transitive side effects have isolated fixtures. In particular, do not trigger payment/credit conversion paths against a live account or production-like balance.

### Remaining local trigger candidates — 15 triggers

`tr_BonificaAmigo`, `tr_Chat_Usuarios_Entrada`, `tr_Chat_Usuarios_Saida`, `tr_ComissaoAssociado`, `tr_CortesiaIndicacao`, `tr_EmailAlterado`, `tr_Jogador`, `tr_JogadorPremioLiquido`, `tr_JogIndicacao`, `tr_Pagto`, `tr_PesqFormaPagto`, `tr_SaldoPremiacao`, `tr_TransfBradesco`, `tr_Transferencia`, and `tr_TransfHSBC`.

These have no external database reference or direct procedure call in the current names-only inventory. That makes them better candidates for isolated table-level fixtures, but does not establish that their full transitive dependency graph is local.

### Execution gates

1. Read and hash-lock each source definition and its ANSI/quoted-identifier settings.
2. Resolve referenced tables, procedures, views, and cross-database objects from the disposable catalog; do not infer dependencies solely from regex names.
3. Build one rollback-only fixture per trigger family, with explicit before/after assertions and cleanup checks.
4. For credit, payment, transfer, and prize paths, use synthetic accounts and non-production ledgers only; verify both balance and ledger invariants.
5. For external dependencies, provision a disposable matching `dbVideoBingo` schema or mark the trigger blocked; never silently skip a dependency and claim coverage.
6. Update `trigger_test_coverage.json` only after behavioral evidence exists. Keep static inventory status separate from behavioral test status.

This triage is documentation derived from the versioned names-only dependency inventory. It executes no SQL, changes no trigger, and does not upgrade any of the 24 remaining triggers to behaviorally tested.
