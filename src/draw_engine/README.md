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
5. Serialize draw operations for a round and lock the unique idempotency-key range using SQL Server `UPDLOCK,HOLDLOCK`.
6. Commit the event, projection, and round cursor in one database transaction.
7. Cancellation changes ACTIVE to CANCELLED once. Repeated cancellation is a no-op and never rewinds the cursor.
8. SQL constraints enforce the range 1..90, unique sequence positions, unique balls per round, and event/projection references to the exact persisted slot.

## Files
- `001_schema.sql`: SQL Server 2008 R2 compatible isolated schema.
- `draw_engine.py`: Python/pyodbc reference implementation and integration adapter.
- `test_draw_engine.py`: SQL integration tests.
- `test-results-final.log`: latest test output.
- `schema_install.log`: latest schema installation output.
- `http-sql-e2e-20261225.log`: successful live HTTP-to-SQL test using a disposable round; includes idempotent replay, cancellation repeat, cursor assertions, and cleanup.
- `test-results-concurrency-20261225.log`: cross-round idempotency race hardening and 24/24 passing test results.

## Run
From this directory, with SQL Server running and Windows Integrated Authentication:
```powershell
& 'C:\Program Files\Microsoft SQL Server\100\Tools\Binn\SQLCMD.EXE' -S localhost -E -d Sorteio_Validation_20261224 -b -i .\001_schema.sql
python -m unittest -v test_draw_engine
```

## Important limitations
- This is an isolated backend reference implementation, not a production deployment.
- It has not been wired into the legacy VB6 UI, the timer, Cartelas, winner processing, or live payment flows.
- The production contract still needs production-grade hosting/security, operational logging, round lifecycle authorization, backup/recovery, load testing, and a migration/reconciliation plan.
- The legacy executable was not modified or used as a write target.

## Local service adapter (development only)
- `draw_service.py` exposes a JSON HTTP adapter on loopback (127.0.0.1:8765 by default).
- The process refuses to start without `SORTEIO_DRAW_API_TOKEN` containing at least 32 characters.
- Every route requires `Authorization: Bearer <token>`; comparisons use constant-time comparison.
- The adapter limits request bodies to 4 KiB, does not log request headers/bodies, disables caching, and does not expose SQL errors.
- Routes: `POST /v1/rounds`, `POST /v1/rounds/{round_id}/draw`, `POST /v1/events/{idempotency_key}/cancel`, `GET /v1/rounds/{round_id}`.
- This is a loopback development adapter, not an internet-facing production service. It has no TLS, durable secret manager, Windows service wrapper, rate limiter, or production identity integration. Do not bind it to a LAN interface.
- Start with a securely generated secret in the process environment; never commit or write the secret to source files.
- `test_draw_service.py` tests auth/routing; `test_draw_http.py` tests the HTTP wire boundary.
- Latest `py_compile` plus `python -m unittest -v test_draw_engine test_draw_service test_draw_http`: 24/24 passed on 2026-12-25, including concurrent reuse of one idempotency UUID across different rounds.
- The live HTTP-to-SQL flow is recorded in `http-sql-e2e-20261225.log` and was rerun after the concurrency fix; SQL independently confirmed zero remaining fixture rows and the temporary port was closed.

## VB6 client adapter prototype
- The three VBScript.RegExp patterns for string, numeric, and boolean fields passed independent tests through Windows VBScript.RegExp against representative service JSON. This does not prove VB6 compilation or constitute a full JSON parser.
- The local staging workspace contains `modDrawServiceClient.bas`, a late-bound WinHTTP client for create-round, draw, cancel, and snapshot routes.
- It reads `SORTEIO_DRAW_API_TOKEN` from the process environment and targets loopback only.
- VB6 compilation is not yet verified: the command-line attempt returned exit code 1 without a useful compiler diagnostic while multiple VB6 build processes were open. Do not integrate this prototype until it compiles in a clean controlled VB6 session.
- The three VBScript.RegExp patterns used for JSON string, numeric, and boolean fields were independently exercised through the Windows VBScript.RegExp COM component against representative service JSON and passed. This is parser-pattern validation only, not a VB6 compile or full JSON parser validation.

## Ticket projection prototype (isolated)
- `ticket_projection.py` rebuilds the 15-position card bitmap and row counters from active draw events; no SQL connection is used.
- `test_ticket_projection.py` covers bitmap, rows, line/bingo thresholds, cancellation by full rebuild, assigned-card eligibility, and invalid mappings.
- Historical read-only audit of `dbBingo_Origem_2004`: 24,000 cards and 360,000 index rows; exactly 15 distinct balls and positions 1..15 per card; no null positions; all 24,000 `Bola16` values were NULL. The queried `dbBingo` tables were empty at that time.
- Latest pure unit validation: 14/14 tests passed. See `test-results-ticket-projection-20261225.log` in the validation workspace.
- This is a projection prototype only. No SQL card loader, prize ledger, money split, accumulated prize, game-phase transition, or VB6 integration is implemented.

- Full regression after adding ticket projection: `py_compile` passed for seven modules and all 38 tests passed in 84.109s: 13 SQL integration, 9 API contract, 2 HTTP wire, 14 ticket projection. See `test-results-full-20261225.log`.

## Game-phase transition helper (isolated)
- `phase_transition.py` selects the next pending action by `Rodada_Jogadas.Ordem`, not numeric `Cd_Jogada`.
- Skips already played actions and sentinel `Cd_Jogada=255`; preserves the current phase when no winner exists and ends at 255 when no pending action remains.
- Rejects duplicate `Ordem` values because the legacy `TOP 1 ORDER BY Ordem` has no tie-breaker.
- `test_phase_transition.py`: 6/6 tests passed. This helper does not persist transitions; transactional idempotency remains unimplemented.

- Latest expanded full regression: nine modules passed `py_compile`; 44/44 tests passed in 20.740s (13 SQL integration, 9 API contract, 2 HTTP wire, 14 ticket projection, 6 phase transition). A prior transient SQL login timeout was isolated, the affected test passed alone, and the complete rerun passed. See `test-results-full-20261225.log`.

## Legacy prize precision helper (isolated)
- `prize_allocation.py` uses Decimal with four decimal places and truncation toward zero to match observed SQL `money` division; it does not redistribute the residual.
- Historical audit: 103,476 of 358,721 award rows contain fractional-cent values; SQL checks show 1.0000/3 = 0.3333 and three shares total 0.9999.
- `test_prize_allocation.py`: 7/7 passed. No prize ledger, payment, or PIX integration is implemented.

- Latest expanded regression after prize precision helper: 11 modules passed `py_compile`; 51/51 tests passed in 43.293s (13 SQL integration, 9 API contract, 2 HTTP wire, 14 ticket projection, 6 phase transition, 7 prize allocation). See `test-results-full-20261225.log`.

- Latest rerun after money helper validation fix: 11 modules passed `py_compile`; 51/51 tests passed in 34.053s, exit code 0. SQL Server positive and negative `money` division behavior is covered by read-only arithmetic checks. See `test-results-full-20261225.log`.
