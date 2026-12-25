# Isolated Draw Engine

Status: isolated implementation and SQL integration tests; not yet connected to the production application.

## Safety boundary
- The only configured database is `Sorteio_Validation_20261224`.
- The module checks `DB_NAME()` on every connection and refuses other databases.
- It creates only `dbo.RebuildDraw*` tables in that disposable database.
- It does not call legacy procedures or write to `dbBingo`, `dbBingo_Origem_2004`, or `dbVideoBingo`.
- It does not alter `C:\loto\Sorteio.exe`.

## Semantics
1. Create a cryptographically shuffled permutation of 1..90 with descending Fisher-Yates and unbiased `secrets.randbelow`.
2. Persist the sequence and SHA-256 digest before the round is active.
3. Consume one sequence slot per draw event, in increasing index order.
4. Require a caller-supplied UUID idempotency key. Replays return the original event without advancing the round.
5. Serialize draw operations for a round using SQL Server `UPDLOCK,HOLDLOCK`.
6. Commit the event, audit row, projection, and round cursor in one database transaction.
7. Cancellation changes ACTIVE to CANCELLED once and appends one CANCEL audit row in the same transaction. Repeated cancellation is a no-op and never rewinds the cursor or duplicates audit.
8. SQL constraints enforce the range 1..90, unique sequence positions, unique balls per round, event/projection references to the exact persisted slot, and one audit row per event/action.
9. Audit history is append-only through the engine contract: DRAW and CANCEL transitions are independently traceable by idempotency UUID.

## Files
- `001_schema.sql`: SQL Server 2008 R2 compatible isolated schema.
- `draw_engine.py`: Python/pyodbc reference implementation and integration adapter.
- `test_draw_engine.py`: SQL integration tests.
- `test-results-final.log`: latest test output.
- `schema_install.log`: latest schema installation output.

## Run
From this directory, with SQL Server running and Windows Integrated Authentication:
```powershell
& 'C:\Program Files\Microsoft SQL Server\100\Tools\Binn\SQLCMD.EXE' -S localhost -E -d Sorteio_Validation_20261224 -b -i .\001_schema.sql
python -m unittest -v test_draw_engine
```

## Important limitations
- This is an isolated backend reference implementation, not a production deployment.
- It has not been wired into the legacy VB6 UI, the timer, Cartelas, winner processing, or live payment flows.
- The production contract still needs an authenticated host/service boundary, operational logging, round lifecycle authorization, backup/recovery, load testing, and a migration/reconciliation plan.
- The legacy executable was not modified or used as a write target.

## Local service adapter (development only)
- `draw_service.py` exposes a JSON HTTP adapter on loopback (127.0.0.1:8765 by default).
- The process refuses to start without `SORTEIO_DRAW_API_TOKEN` containing at least 32 characters.
- Every route requires `Authorization: Bearer <token>`; comparisons use constant-time comparison.
- The adapter limits request bodies to 4 KiB, does not log request headers/bodies, disables caching, and does not expose SQL errors.
- Routes: `POST /v1/rounds`, `POST /v1/rounds/{round_id}/draw`, `POST /v1/events/{idempotency_key}/cancel`, `GET /v1/rounds/{round_id}`.
- This is a loopback development adapter, not an internet-facing production service. It has no TLS, durable secret manager, Windows service wrapper, rate limiter, or production identity integration. Do not bind it to a LAN interface.
- Start with a securely generated secret in the process environment; never commit or write the secret to source files.
- `test_draw_service.py` tests the auth/routing contract without making real draws.
- `http-sql-e2e-20261225.log` records a successful real HTTP-to-SQL disposable-database flow: create round, draw, replay the same idempotency key, snapshot, cancel, repeat cancel, and verify the cursor is not rewound. The flow was rerun after the concurrency fix; SQL independently confirmed zero remaining fixture rows and the temporary loopback listener was closed.
- `test-results-concurrency-20261225.log` records the cross-round idempotency race hardening and 24/24 passing tests.
- `draw_engine.py` now locks the unique idempotency-key range as well as the round cursor, preventing concurrent reuse of one UUID across different rounds from surfacing as an unhandled SQL uniqueness error.
- Latest re-run of `py_compile` and `python -m unittest -v test_draw_engine test_draw_service test_draw_http`: 24/24 tests passed (2026-12-25).


## VB6 client adapter prototype
- `modDrawServiceClient.bas` contains late-bound WinHTTP calls for create-round, draw, cancel, and snapshot routes.
- It reads `SORTEIO_DRAW_API_TOKEN` from the process environment and targets loopback only.
- This module remains a staging prototype, but its clean VB6 6.00.8176 compile is now verified (`DrawServiceClientCompile3.exe`). A separate loopback runtime smoke also passed through create/draw/cancel/repeat-cancel/snapshot. It is not yet integrated into the legacy form/application and is not a production service.
- The three VBScript.RegExp patterns used for JSON string, numeric, and boolean fields were independently exercised through the Windows VBScript.RegExp COM component against representative service JSON and passed. This validates the individual regex patterns only; it does not establish full JSON parser correctness.

## Ticket projection prototype (isolated)
- `ticket_projection.py` rebuilds the 15-position card bitmap and row counters from active draw events; no SQL connection is used.
- `test_ticket_projection.py` covers bitmap, rows, line/bingo thresholds, cancellation by full rebuild, assigned-card eligibility, and invalid mappings.
- Historical read-only audit of `dbBingo_Origem_2004`: 24,000 cards and 360,000 index rows; exactly 15 distinct balls and positions 1..15 per card; no null positions; all 24,000 `Bola16` values were NULL. The queried `dbBingo` tables were empty at that time.
- Latest pure unit validation: 14/14 tests passed. See `test-results-ticket-projection-20261225.log`.
- This is a projection prototype only. No SQL card loader, prize ledger, money split, accumulated prize, game-phase transition, or VB6 integration is implemented.

- Full regression after adding ticket projection: `py_compile` passed for seven modules and all 38 tests passed in 84.109s: 13 SQL integration, 9 API contract, 2 HTTP wire, 14 ticket projection. See `test-results-full-20261225.log`.

## Transição de fase (helper puro)
- `phase_transition.py` escolhe a próxima ação pendente por `Rodada_Jogadas.Ordem`, nunca pelo valor numérico de `Cd_Jogada`.
- Ignora ações já marcadas como executadas e o sentinela `Cd_Jogada=255`.
- Sem vencedor, preserva a fase atual; com vencedor e sem ação pendente, encerra em 255.
- Rejeita empates em `Ordem` para não simular determinismo onde o SQL legado usa `TOP 1 ORDER BY Ordem` sem desempate.
- `test_phase_transition.py`: 6/6 testes aprovados.
- A função é apenas uma decisão pura; persistência transacional, idempotência por evento e ledger ainda não foram implementados.

- Latest expanded full regression: nine modules passed `py_compile`; 44/44 tests passed in 20.740s (13 SQL integration, 9 API contract, 2 HTTP wire, 14 ticket projection, 6 phase transition). A prior transient SQL login timeout was isolated, the affected test passed alone, and the complete rerun passed. See `test-results-full-20261225.log`.

## Legacy round lifecycle effect model (pure)
- `round_lifecycle.py` separates four observed SQL operations without executing them: cancellation (status 254 + `Rodadas_Canceladas` audit), interruption (status 255 + `Fl_Interrompida=-1`, end timestamp, pre-sale disabled, non-sentinel actions marked played), sales restart (status 1, flag cleared, actions 10 and 12 reopened), and finalization (end timestamp, non-sentinel actions marked played, `Programacao.Situacao=4`; the procedure itself does not set `StatusRodada`).
- This avoids treating 254 as interruption or treating every 255 as interruption; normal completion also uses 255.
- `test_round_lifecycle.py`: 8 pure tests. The module is an effect description only: no SQL writes, no inferred state guards, and no integration with the transactional engine yet.

## Legacy prize precision helper (isolated)
- `prize_allocation.py` uses Decimal with four decimal places and truncation toward zero to match observed SQL `money` division; it does not redistribute the residual.
- Historical audit: 103,476 of 358,721 award rows contain fractional-cent values; SQL checks show 1.0000/3 = 0.3333 and three shares total 0.9999.
- `test_prize_allocation.py`: 7/7 passed. No prize ledger, payment, or PIX integration is implemented.

- Latest expanded regression after prize precision helper: 11 modules passed `py_compile`; 51/51 tests passed in 43.293s (13 SQL integration, 9 API contract, 2 HTTP wire, 14 ticket projection, 6 phase transition, 7 prize allocation). See `test-results-full-20261225.log`.

- Final full regression after positive/negative SQL `money` verification: 11 modules passed `py_compile`; 51/51 tests passed in 34.053s, exit code 0. See `test-results-full-20261225.log`.

- Latest rerun after money helper validation fix: 11 modules passed `py_compile`; 51/51 tests passed in 34.053s, exit code 0. SQL Server positive and negative `money` division behavior is covered by read-only arithmetic checks. See `test-results-full-20261225.log`.


## VB6 client compile and loopback runtime smoke — 2026-12-25
- With no concurrent `VB6.EXE` build processes present, `modDrawServiceClient.bas` compiled cleanly under VB6 6.00.8176 to `DrawServiceClientCompile3.exe` (20,480 bytes).
- A separate test-only harness compiled to `DrawServiceClientSmoke.exe` and exercised the real VB6 WinHTTP client against the loopback-only Python service and disposable SQL database.
- Runtime flow passed: create round, parse UUID response, draw, parse ball/index/replayed, cancel once, repeat cancel (no-op), and parse round snapshot.
- Ephemeral Bearer token was process-scoped; service stopped after test. All fixture rows including audit were deleted and independently verified as zero; port 8765 was closed.
- Files `modDrawServiceClientSmoke.bas`, `DrawServiceClientSmoke.vbp`, and its EXE are test harness artifacts only. This is not yet integrated into the legacy form/application and is not a production service.
- See `vb6-client-compile3.log`, `vb6-client-smoke-compile.log`, `vb6-client-smoke.result.txt`, and `test-results-full-20261225.log`.


## SQL ticket repository and atomic projection rebuild
- `002_ticket_projection_schema.sql` creates isolated `RebuildTicket`, `RebuildTicketPosition`, and `RebuildTicketProjection` tables in `Sorteio_Validation_20261224` only.
- `ticket_repository.py` validates exactly 15 distinct balls mapped to positions 1..15, stores synthetic card definitions, and recalculates all derived counters from ACTIVE draw events.
- `draw_engine.draw()` and `draw_engine.cancel()` invoke the rebuild using their existing SQL cursor before commit. Thus event, audit, draw projection, card counters, and round cursor are committed or rolled back together.
- Rebuild semantics deliberately avoid delta/XOR cancellation defects: cancelled events are excluded, and every projection is recomputed from the active-event set.
- Integration tests validate row-one completion, mask/counter values, cancellation rebuild, and rollback after an injected failure. The helper does not decide award eligibility or transition game phases.
- Last combined validation: 54/54 tests passed; post-suite SQL cleanup verified all eight validation tables empty. See `test-results-full-20261225.log`.


## Reconciliação do modelo de cartelas legado
- Inspeção read-only em `dbBingo_Origem_2004`: 24.000 cartões / 360.000 posições; todas as cartelas têm exatamente 15 posições 1..15, zero divergências de `IndiceBolas.Num` contra `Bola01..Bola15`, zero órfãos.
- `Bola16` NULL em todas as 24.000; não é posição jogável.
- A máscara `Sorteado` e os seis contadores geométricos armazenados coincidem em 24.000/24.000 cartelas; máscaras fora da faixa e divergências = zero.
- Ver `docs/MAPEAMENTO-CARTELAS-LEGADO-20261225.md`. Nenhum dado real foi copiado; o banco de validação continua com fixtures sintéticas.


## Exact-decimal isolated award ledger
- `003_award_ledger_schema.sql` adds `RebuildAwardBatch` and `RebuildAwardEntry` in the disposable validation DB, both using `DECIMAL(19,4)`.
- `award_ledger.py` accepts a caller-supplied phase key and already-validated synthetic winner UUIDs; it does not choose winners or infer phase semantics.
- Each batch stores total, winner count, legacy-truncated share and unallocated remainder. Batch UUID is idempotent for an identical payload; reuse with changed payload conflicts. Concurrent same-key requests are serialized.
- No money is paid, settled or sent to a PSP. PIX remains deferred to the final project phase.
- Five SQL integration tests pass. Combined suite: 59/59; all ten validation tables empty after tests. See `test-results-full-20261225.log`.
- After adding the pure lifecycle effect model, `py_compile` passed for 17 modules and the complete nine-module unittest suite passed **67/67** in 2.617s, exit code 0. A post-suite query confirmed all ten validation tables empty. Log: `test-results-round-lifecycle-20261225.log`.

## Top Bola legacy writer — recovered from Gerencial.exe 2.04
- Static analysis of `D:\Loto\Gerencial.exe` (SHA-256 `6F344F525F51D8CDBF7A91868670B05E320C847BE385D76726A88B35A5A71233`) identified the `frmTopBola.cmdLiberar_Click` native routine at VA `0x00621ED0`. The executable was not run.
- The routine reads `Rodada_Config.Vl_SuperBingo`, obtains the candidate source RecordCount, performs VB6 Variant division `Vl_SuperBingo / RecordCount`, then converts the result through `__vbaCyVar` (Currency / CCur semantics, four decimal places).
- The same per-candidate share is added to `Jogador.Premios` and inserted into `GanhadoresRodada` as `Vl_Premio`. The INSERT column list is `ID_Rodada, Cd_Jogada, Cd_Jogador, Cd_Cartela, Vl_Premio`; the compiled SQL literal sets `Cd_Jogada=91`.
- A prepared query checks `Cd_Jogada=91 AND ID_Rodada=? AND Cd_Jogador=?`. The duplicate key is round + player, not card. Existing rows are skipped; a second card for the same player/round does not produce another award.
- The divisor is the full candidate RecordCount, before the per-row duplicate check. Therefore previously awarded or duplicate candidate rows remain in the divisor; skipped rows do not cause the share to be recalculated. No residual redistribution is visible in this routine.
- This VB6 Currency rounding is distinct from SQL Server `money` division truncation in `prize_allocation.py`. Synthetic CCur checks: 1/3 -> 0.3333, 1/6 -> 0.1667, 1/7 -> 0.1429, 2/3 -> 0.6667.
- `top_bola_legacy.py` is a pure compatibility model for this recovered behavior; `test_top_bola_legacy.py` covers Currency rounding, candidate-count divisor, existing awards, player-level duplicate suppression, and rounding over/under-allocation. It does not perform SQL writes and is not connected to winner selection or the award ledger.
- Read-only DB check: `Rodada_Config` in `dbBingo_Origem_2004` currently has one row with `Vl_SuperBingo=200.0000`; `Rodadas.Vl_SuperBingo` distribution is 0.0000 (82,625 rounds), 200.0000 (79,039), and 500.0000 (144). The Gerencial routine reads the configuration table, not the per-round field. The current configuration is not a historical audit trail.
- The prior 550/820 comparison against `Rodadas.Vl_SuperBingo / count(Cd_Jogada=91)` is therefore not a direct test of this routine: its divisor is the selected candidate RecordCount for the processing period, and its numerator comes from `Rodada_Config`. The 270 mismatches remain to be reconciled against historical release periods/configuration.
- The legacy form's candidate query includes a `Fl_Concedido` indicator through a left join to `GanhadoresRodada` code 91; the handler separately checks existing round/player awards. The exact historical grouping of operator-selected date ranges is not persisted in the award rows.
- The SQL balance UPDATE and award INSERT are separate statements in the recovered flow. No explicit transaction API string was found in this binary; atomicity should remain unassumed until a controlled disposable test or deeper call-level review.
- PIX remains deferred. No legacy database, original executable, registry entry, or installed component was modified.

- Full regression after adding the recovered Top Bola compatibility model: 19 Python modules passed `py_compile`; the complete ten-module unittest suite passed **76/76** in 2.685s, exit code 0. All ten validation tables were independently checked empty after the suite. See `test-results-top-bola-20261225.log` and `docs/RECONSTRUCAO-FLUXO-CMDLIBERAR-TOP-BOLA-20261225.md`.
- Clean rerun after writing the reproducible log: the same 76/76 tests passed in **2.375s**, exit code 0. The clean log contains only unittest output; the prior 2.685s run also passed. Final cleanup check is repeated after this rerun.

## Reconciliação histórica Top Bola (820/820)
- A análise read-only de `dbBingo_Origem_2004` particionou os 820 registros 91 em duas eras: 339 registros/336 rodadas com `TOPBola` (2002-03-16 a 2003-01-28) e 481 registros/481 rodadas sem essa tabela (2003-01-29 a 2004-04-11).
- Na era diária, `TOPBola.QtGanhadorDia` coincide com o número de rodadas por data; `auxtopbola` replica a agregação diária sem divergências. Os 339 prêmios se alinham com pools inferidos 200 (282 linhas), 198 (48) e 196 (9), divididos por `QtGanhadorDia`. O writer/binário dessa geração anterior ainda não foi localizado.
- Na era Gerencial 2.04, os 481 registros se alinham integralmente com pool 200 dividido pelo RecordCount ADO: 342 com divisor 1, 104 com divisor 2, 27 com divisor 3 e 8 com divisor 4.
- Assim, os 820/820 registros estão aritmeticamente explicados por duas gerações de divisor. Os 270 casos que não coincidiam com a divisão por rodada são 139 casos de RecordCount 2–4, 70 casos de divisor diário e 61 casos da era diária que usam pools inferidos 198/196 em vez do snapshot da rodada.
- `tr_NovaRodada` copia a configuração atual para `Rodadas.Vl_SuperBingo` na criação; Gerencial 2.04 lê `Rodada_Config.Vl_SuperBingo` na liberação. O histórico de alterações de configuração não foi encontrado.
- Ver `docs/RECONCILIACAO-HISTORICA-TOPBOLA-2002-2004-20261225.md`.
- Após incluir os vetores históricos diários (pools 198/196) na suíte, nova validação: 19 módulos aprovados em `py_compile`; **77/77 testes** passaram em 2.513s, exit code 0. Log atualizado em `test-results-top-bola-20261225.log`.
