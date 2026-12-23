#!/usr/bin/env python3
"""Install the versioned dbBingo schema into a disposable SQL Server and inventory it."""
import concurrent.futures
import hashlib
import json
import os
import pathlib
import re
import threading
import time
import pyodbc

ROOT = pathlib.Path(__file__).resolve().parents[4]
SCHEMA = ROOT / "decompiler/SQL/scripts/schema_dbBingo_2004.sql"


def connect(database):
    return pyodbc.connect(
        "DRIVER={ODBC Driver 18 for SQL Server};"
        "SERVER=localhost,1433;"
        f"DATABASE={database};UID=sa;PWD={os.environ['MSSQL_SA_PASSWORD']};"
        "Encrypt=no;TrustServerCertificate=yes;",
        autocommit=True,
        timeout=30,
    )


def split_batches(source):
    source = source.lstrip("\ufeff")
    return [
        batch.strip()
        for batch in re.split(r"(?im)^\s*GO\s*(?:--.*)?$", source)
        if batch.strip()
    ]


def run_concurrency_smoke():
    """Reproduce the legacy duplicate BolaNum race with two independent sessions."""
    setup = connect("dbBingo")
    cur = setup.cursor()
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Programacao
            (TipoRodada, Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada, Fl_Estornada, Situacao)
        VALUES (0, 0, 0, 0, 0);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """)
    program_id = cur.fetchone()[0]
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Rodadas
            (Dt_IniRodada, Cd_Rodada, Qt_Jogadores, Qt_Cartelas,
             Qt_BolaMaxima, Qt_BolaSuperBingo, CartInicial, CartFinal,
             Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo,
             Qt_BolasLinha, Qt_BolasBingo, StatusRodada, Vl_Serie, TipoSerie,
             Qt_CartJogador, TipoRodada, Fl_Interrompida, ID_Programacao)
        VALUES
            (GETDATE(), 4, 1, 1, 90, 90, 1, 1,
             1, 1, 1, 0, 0,
             0, 0, 0, 1, 0, 1, 0, 0, ?);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, program_id)
    round_id = cur.fetchone()[0]
    ball_columns = ", ".join(f"Bola{i:02d}" for i in range(1, 17))
    placeholders = ", ".join("?" for _ in range(16))
    card_balls = [7, 8, *range(9, 23)]
    cur.execute(f"""
        SET NOCOUNT ON;
        INSERT INTO dbo.Cartelas
            ({ball_columns}, Sorteado, Qt_BolasLinha1, Qt_BolasLinha2,
             Qt_BolasLinha3, Qt_BolasLinhaProvavel, Qt_LinhasFechadas,
             Qt_BolasTotal, Cd_Jogador)
        VALUES ({placeholders}, 0, 0, 0, 0, 0, 0, 0, 4);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, *card_balls)
    card_id = cur.fetchone()[0]
    cur.executemany(
        "INSERT INTO dbo.IndiceBolas (Cd_Cartela, Num, Pos) VALUES (?, ?, ?)",
        [(card_id, 7, 1), (card_id, 8, 2)],
    )
    setup.close()

    blocker = connect("dbBingo")
    blocker.autocommit = False
    blocker_cursor = blocker.cursor()
    blocker_cursor.execute(
        "UPDATE dbo.Cartelas WITH (ROWLOCK) SET Sorteado=Sorteado WHERE Cd_Cartela=?",
        card_id,
    )
    if blocker_cursor.rowcount != 1:
        blocker.rollback()
        blocker.close()
        raise RuntimeError("concurrency fixture card was not updated by blocker lock")
    blocker_cursor.execute("SELECT @@SPID, @@TRANCOUNT")
    blocker_spid, blocker_trancount = map(int, blocker_cursor.fetchone())
    if blocker_trancount < 1:
        blocker.rollback()
        blocker.close()
        raise RuntimeError("blocker session did not retain an open transaction")

    barrier = threading.Barrier(3)
    spids = []
    spids_lock = threading.Lock()

    def draw_worker(ball):
        conn = connect("dbBingo")
        try:
            cursor = conn.cursor()
            cursor.execute("SELECT @@SPID")
            spid = int(cursor.fetchone()[0])
            with spids_lock:
                spids.append(spid)
            barrier.wait(timeout=15)
            cursor.execute("""
                SET NOCOUNT ON;
                DECLARE @Cd_Jogada int, @Qt_JogadoresParaBater int;
                DECLARE @Cartela varchar(255), @FimRodada smallint;
                EXEC dbo.sp_SORTEIO
                    @Id_Rodada=?, @BolaSorteada=?, @Cancelar=0,
                    @Cd_Jogada=@Cd_Jogada OUTPUT,
                    @Qt_JogadoresParaBater=@Qt_JogadoresParaBater OUTPUT,
                    @Cartela=@Cartela OUTPUT,
                    @FimRodada=@FimRodada OUTPUT;
                SELECT @Cd_Jogada, @Qt_JogadoresParaBater, @Cartela, @FimRodada;
            """, round_id, ball)
            row = cursor.fetchone()
            return {
                "spid": spid, "ball": ball, "cd_jogada": row[0],
                "jogadores": row[1], "cartela": row[2], "fim": row[3],
            }
        finally:
            conn.close()

    executor = concurrent.futures.ThreadPoolExecutor(max_workers=2)
    futures = []
    observer = None
    released = False
    try:
        futures = [executor.submit(draw_worker, 7), executor.submit(draw_worker, 8)]
        barrier.wait(timeout=15)
        deadline = time.monotonic() + 20
        observer = connect("dbBingo")
        observer_cursor = observer.cursor()
        blocked = []
        blocker_locks = []
        block_error = None
        while time.monotonic() < deadline:
            if len(spids) == 2:
                observer_cursor.execute("""
                    SELECT session_id, blocking_session_id, wait_type, wait_resource
                    FROM sys.dm_exec_requests
                    WHERE session_id IN (?, ?) AND wait_type LIKE 'LCK_M_%'
                    ORDER BY session_id
                """, *spids)
                blocked = [
                    {"spid": int(row[0]), "blocking_spid": int(row[1]),
                     "wait_type": row[2], "wait_resource": row[3]}
                    for row in observer_cursor.fetchall()
                ]
                if len(blocked) == 2:
                    break
            time.sleep(0.05)
        if len(blocked) != 2:
            observer_cursor.execute("""
                SELECT resource_type, request_mode, request_status, resource_description
                FROM sys.dm_tran_locks WHERE request_session_id=?
                ORDER BY resource_type, request_mode
            """, blocker_spid)
            blocker_locks = [list(row) for row in observer_cursor.fetchall()]
            completed = [future.done() for future in futures]
            early_results = []
            for future in futures:
                if future.done():
                    try:
                        early_results.append(future.result())
                    except Exception as exc:
                        early_results.append(f"{type(exc).__name__}: {exc}")
            block_error = (
                f"both draw sessions did not reach lock wait; blocker_spid={blocker_spid}, "
                f"blocker_trancount={blocker_trancount}, blocker_locks={blocker_locks}, "
                f"spids={spids}, completed={completed}, early_results={early_results}, "
                f"blocked={blocked}"
            )
    finally:
        blocker.rollback()
        released = True

    try:
        results = [future.result(timeout=30) for future in futures]
    finally:
        executor.shutdown(wait=True, cancel_futures=True)
        if observer is not None:
            observer.close()
        if not released:
            blocker.rollback()
        blocker.close()
    if block_error:
        raise RuntimeError(block_error)

    if any(
        (row["cd_jogada"], row["jogadores"], row["cartela"], row["fim"])
        != (0, -1, "", 0)
        for row in results
    ):
        raise RuntimeError(f"concurrent legacy draw outputs mismatch: {results}")

    verify = connect("dbBingo")
    verify_cursor = verify.cursor()
    verify_cursor.execute("""
        SELECT BolaNum, COUNT(*), COUNT(DISTINCT BolaSorteada)
        FROM dbo.BolasRodada
        WHERE ID_Rodada=? AND Fl_Cancelada=0
        GROUP BY BolaNum ORDER BY BolaNum
    """, round_id)
    sequence_groups = [list(row) for row in verify_cursor.fetchall()]
    verify_cursor.execute(
        "SELECT Sorteado, Qt_BolasLinha1 FROM dbo.Cartelas WHERE Cd_Cartela=?",
        card_id,
    )
    card_state = list(verify_cursor.fetchone())
    verify.close()
    if sequence_groups != [[1, 2, 2]]:
        raise RuntimeError(
            f"expected two distinct active balls with duplicated BolaNum=1; got {sequence_groups}"
        )
    if card_state != [3, 2]:
        raise RuntimeError(f"concurrent card state mismatch: {card_state}")
    return {
        "fixture": "one synthetic round/card; two independent sessions; blocker X-lock released after both wait",
        "round_id": round_id,
        "card_id": card_id,
        "worker_results": results,
        "blocked_sessions_before_release": blocked,
        "active_sequence_groups": sequence_groups,
        "card_state": card_state,
        "observed_duplicate_bola_num": 1,
    }


def run_serialized_candidate_smoke():
    """Test a transaction-owned application-lock candidate, not the legacy procedure."""
    setup = connect("dbBingo")
    cur = setup.cursor()
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Programacao
            (TipoRodada, Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada, Fl_Estornada, Situacao)
        VALUES (0, 0, 0, 0, 0);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """)
    program_id = cur.fetchone()[0]
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Rodadas
            (Dt_IniRodada, Cd_Rodada, Qt_Jogadores, Qt_Cartelas,
             Qt_BolaMaxima, Qt_BolaSuperBingo, CartInicial, CartFinal,
             Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo,
             Qt_BolasLinha, Qt_BolasBingo, StatusRodada, Vl_Serie, TipoSerie,
             Qt_CartJogador, TipoRodada, Fl_Interrompida, ID_Programacao)
        VALUES
            (GETDATE(), 5, 1, 1, 90, 90, 1, 1,
             1, 1, 1, 0, 0,
             0, 0, 0, 1, 0, 1, 0, 0, ?);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, program_id)
    round_id = int(cur.fetchone()[0])
    cur.execute("""
        IF OBJECT_ID(N'dbo.__SorteioSerializationTestState', N'U') IS NOT NULL
            DROP TABLE dbo.__SorteioSerializationTestState;
        CREATE TABLE dbo.__SorteioSerializationTestState (
            ID_Rodada int NOT NULL PRIMARY KEY,
            CardState int NOT NULL
        );
        INSERT INTO dbo.__SorteioSerializationTestState (ID_Rodada, CardState)
        VALUES (?, 0);
    """, round_id)
    setup.close()

    resource = f"SorteioCandidate:Round:{round_id}"
    first_lock_acquired = threading.Event()
    second_lock_attempting = threading.Event()
    release_first = threading.Event()
    spids = {}
    spids_lock = threading.Lock()

    def worker(ball, hold_lock=False):
        conn = connect("dbBingo")
        try:
            cursor = conn.cursor()
            cursor.execute("SELECT @@SPID")
            spid = int(cursor.fetchone()[0])
            with spids_lock:
                spids["first" if hold_lock else "second"] = spid
            if not hold_lock:
                second_lock_attempting.set()
            cursor.execute("""
                SET NOCOUNT ON;
                DECLARE @lock_result int;
                BEGIN TRANSACTION;
                EXEC @lock_result = sys.sp_getapplock
                    @Resource=?, @LockMode='Exclusive',
                    @LockOwner='Transaction', @LockTimeout=15000;
                IF @lock_result < 0
                BEGIN
                    ROLLBACK TRANSACTION;
                    RAISERROR('candidate application lock acquisition failed', 16, 1);
                END;
                SELECT @lock_result;
            """, resource)
            lock_result = int(cursor.fetchone()[0])
            if hold_lock:
                first_lock_acquired.set()
                if not release_first.wait(timeout=15):
                    raise TimeoutError("candidate lock holder was not released")
            cursor.execute("""
                SELECT COUNT(*) + 1
                FROM dbo.BolasRodada WITH (UPDLOCK, HOLDLOCK)
                WHERE ID_Rodada=? AND Fl_Cancelada=0
            """, round_id)
            bola_num = int(cursor.fetchone()[0])
            cursor.execute("""
                UPDATE dbo.__SorteioSerializationTestState
                SET CardState=CardState+1 WHERE ID_Rodada=?
            """, round_id)
            if cursor.rowcount != 1:
                raise RuntimeError("candidate test-state row was not updated exactly once")
            cursor.execute("""
                INSERT INTO dbo.BolasRodada
                    (ID_Rodada, BolaNum, BolaSorteada, Fl_Cancelada)
                VALUES (?, ?, ?, 0)
            """, round_id, bola_num, ball)
            cursor.execute("COMMIT TRANSACTION")
            return {
                "spid": spid, "ball": ball, "bola_num": bola_num,
                "application_lock_result": lock_result,
            }
        except Exception:
            try:
                cursor.execute("IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION")
            except Exception:
                conn.rollback()
            raise
        finally:
            conn.close()

    executor = concurrent.futures.ThreadPoolExecutor(max_workers=2)
    first = executor.submit(worker, 7, True)
    second = None
    observer = None
    blocked = []
    try:
        if not first_lock_acquired.wait(timeout=15):
            raise RuntimeError("first candidate session did not acquire its application lock")
        second = executor.submit(worker, 8, False)
        if not second_lock_attempting.wait(timeout=15):
            raise RuntimeError("second candidate session did not start its lock attempt")
        observer = connect("dbBingo")
        observer_cursor = observer.cursor()
        deadline = time.monotonic() + 20
        while time.monotonic() < deadline:
            with spids_lock:
                second_spid = spids.get("second")
                first_spid = spids.get("first")
            if second_spid is not None:
                observer_cursor.execute("""
                    SELECT session_id, blocking_session_id, wait_type, wait_resource
                    FROM sys.dm_exec_requests
                    WHERE session_id=? AND wait_type LIKE 'LCK_M_%'
                """, second_spid)
                blocked = [
                    {"spid": int(row[0]), "blocking_spid": int(row[1]),
                     "wait_type": row[2], "wait_resource": row[3]}
                    for row in observer_cursor.fetchall()
                ]
                if blocked and blocked[0]["blocking_spid"] == first_spid:
                    break
            time.sleep(0.05)
    finally:
        release_first.set()
        if observer is not None:
            observer.close()
        first_result = first.result(timeout=30)
        second_result = second.result(timeout=30) if second is not None else None
        executor.shutdown(wait=True, cancel_futures=True)

    if not blocked or second_result is None:
        raise RuntimeError(
            f"candidate application lock did not produce the expected waiter: "
            f"spids={spids}, blocked={blocked}, results={[first_result, second_result]}"
        )
    results = [first_result, second_result]
    if sorted(row["bola_num"] for row in results) != [1, 2]:
        raise RuntimeError(f"serialized candidate produced duplicate sequence values: {results}")

    verify = connect("dbBingo")
    verify_cursor = verify.cursor()
    verify_cursor.execute("""
        SELECT BolaNum, COUNT(*), COUNT(DISTINCT BolaSorteada)
        FROM dbo.BolasRodada
        WHERE ID_Rodada=? AND Fl_Cancelada=0
        GROUP BY BolaNum ORDER BY BolaNum
    """, round_id)
    sequence_groups = [list(row) for row in verify_cursor.fetchall()]
    verify_cursor.execute(
        "SELECT CardState FROM dbo.__SorteioSerializationTestState WHERE ID_Rodada=?",
        round_id,
    )
    card_state = int(verify_cursor.fetchone()[0])
    verify.close()
    if sequence_groups != [[1, 1, 1], [2, 1, 1]] or card_state != 2:
        raise RuntimeError(
            f"serialized candidate state mismatch: sequences={sequence_groups}, card={card_state}"
        )

    # Force an error after the test-state update; the explicit transaction must roll back.
    probe = connect("dbBingo")
    probe_error = None
    try:
        probe.cursor().execute("""
            SET NOCOUNT ON;
            DECLARE @lock_result int;
            BEGIN TRANSACTION;
            EXEC @lock_result = sys.sp_getapplock
                @Resource=?, @LockMode='Exclusive',
                @LockOwner='Transaction', @LockTimeout=10000;
            IF @lock_result < 0
                RAISERROR('candidate rollback probe could not acquire lock', 16, 1);
            UPDATE dbo.__SorteioSerializationTestState
            SET CardState=CardState+10 WHERE ID_Rodada=?;
            RAISERROR('intentional candidate rollback probe', 16, 1);
        """, resource, round_id)
    except pyodbc.Error as exc:
        probe_error = str(exc)
        probe.cursor().execute("IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION")
    finally:
        probe.close()
    if not probe_error or "intentional candidate rollback probe" not in probe_error.lower():
        raise RuntimeError(f"candidate rollback probe did not raise its expected error: {probe_error!r}")

    verify = connect("dbBingo")
    verify_cursor = verify.cursor()
    verify_cursor.execute(
        "SELECT CardState FROM dbo.__SorteioSerializationTestState WHERE ID_Rodada=?",
        round_id,
    )
    state_after_rollback = int(verify_cursor.fetchone()[0])
    verify_cursor.execute("DROP TABLE dbo.__SorteioSerializationTestState")
    verify.close()
    if state_after_rollback != 2:
        raise RuntimeError(f"candidate transaction did not roll back partial state: {state_after_rollback}")

    return {
        "fixture": "test-only serialized COUNT+1/update/insert model; does not call or patch dbo.sp_SORTEIO",
        "round_id": round_id,
        "worker_results": results,
        "blocked_second_session_before_release": blocked,
        "active_sequence_groups": sequence_groups,
        "test_card_state": card_state,
        "rollback_probe_error_observed": True,
        "test_card_state_after_rollback": state_after_rollback,
        "contract": "transaction-owned exclusive sp_getapplock per round; recalculate count inside lock; update and insert in same transaction",
    }


def run_serialized_legacy_wrapper_smoke():
    """Call the unchanged legacy procedure inside a test-only lock/transaction wrapper."""
    setup = connect("dbBingo")
    cur = setup.cursor()
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Programacao
            (TipoRodada, Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada, Fl_Estornada, Situacao)
        VALUES (0, 0, 0, 0, 0);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """)
    program_id = cur.fetchone()[0]
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Rodadas
            (Dt_IniRodada, Cd_Rodada, Qt_Jogadores, Qt_Cartelas,
             Qt_BolaMaxima, Qt_BolaSuperBingo, CartInicial, CartFinal,
             Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo,
             Qt_BolasLinha, Qt_BolasBingo, StatusRodada, Vl_Serie, TipoSerie,
             Qt_CartJogador, TipoRodada, Fl_Interrompida, ID_Programacao)
        VALUES
            (GETDATE(), 6, 1, 1, 90, 90, 1, 1,
             1, 1, 1, 0, 0,
             0, 0, 0, 1, 0, 1, 0, 0, ?);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, program_id)
    round_id = int(cur.fetchone()[0])
    ball_columns = ", ".join(f"Bola{i:02d}" for i in range(1, 17))
    placeholders = ", ".join("?" for _ in range(16))
    card_balls = [7, 8, *range(9, 23)]
    cur.execute(f"""
        SET NOCOUNT ON;
        INSERT INTO dbo.Cartelas
            ({ball_columns}, Sorteado, Qt_BolasLinha1, Qt_BolasLinha2,
             Qt_BolasLinha3, Qt_BolasLinhaProvavel, Qt_LinhasFechadas,
             Qt_BolasTotal, Cd_Jogador)
        VALUES ({placeholders}, 0, 0, 0, 0, 0, 0, 0, 6);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, *card_balls)
    card_id = int(cur.fetchone()[0])
    cur.executemany(
        "INSERT INTO dbo.IndiceBolas (Cd_Cartela, Num, Pos) VALUES (?, ?, ?)",
        [(card_id, 7, 1), (card_id, 8, 2)],
    )
    setup.close()

    resource = f"SorteioLegacyWrapper:Round:{round_id}"
    first_lock_acquired = threading.Event()
    second_lock_attempting = threading.Event()
    release_first = threading.Event()
    spids = {}
    spids_lock = threading.Lock()

    def worker(ball, hold_lock=False):
        conn = connect("dbBingo")
        try:
            cursor = conn.cursor()
            cursor.execute("SELECT @@SPID")
            spid = int(cursor.fetchone()[0])
            with spids_lock:
                spids["first" if hold_lock else "second"] = spid
            if not hold_lock:
                second_lock_attempting.set()
            cursor.execute("""
                SET NOCOUNT ON;
                DECLARE @lock_result int;
                BEGIN TRANSACTION;
                EXEC @lock_result = sys.sp_getapplock
                    @Resource=?, @LockMode='Exclusive',
                    @LockOwner='Transaction', @LockTimeout=15000;
                IF @lock_result < 0
                BEGIN
                    ROLLBACK TRANSACTION;
                    RAISERROR('legacy wrapper application lock acquisition failed', 16, 1);
                END;
                SELECT @lock_result;
            """, resource)
            lock_result = int(cursor.fetchone()[0])
            if hold_lock:
                first_lock_acquired.set()
                if not release_first.wait(timeout=15):
                    raise TimeoutError("legacy wrapper lock holder was not released")
            cursor.execute("""
                SET NOCOUNT ON;
                DECLARE @Cd_Jogada int, @Qt_JogadoresParaBater int;
                DECLARE @Cartela varchar(255), @FimRodada smallint;
                EXEC dbo.sp_SORTEIO
                    @Id_Rodada=?, @BolaSorteada=?, @Cancelar=0,
                    @Cd_Jogada=@Cd_Jogada OUTPUT,
                    @Qt_JogadoresParaBater=@Qt_JogadoresParaBater OUTPUT,
                    @Cartela=@Cartela OUTPUT,
                    @FimRodada=@FimRodada OUTPUT;
                SELECT @Cd_Jogada, @Qt_JogadoresParaBater, @Cartela, @FimRodada;
            """, round_id, ball)
            row = cursor.fetchone()
            output = {
                "cd_jogada": row[0], "jogadores": row[1],
                "cartela": row[2], "fim": row[3],
            }
            cursor.execute("COMMIT TRANSACTION")
            return {
                "spid": spid, "ball": ball, "application_lock_result": lock_result,
                "procedure_output": output,
            }
        except Exception:
            try:
                cursor.execute("IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION")
            except Exception:
                conn.rollback()
            raise
        finally:
            conn.close()

    executor = concurrent.futures.ThreadPoolExecutor(max_workers=2)
    first = executor.submit(worker, 7, True)
    second = None
    observer = None
    blocked = []
    try:
        if not first_lock_acquired.wait(timeout=15):
            raise RuntimeError("first legacy wrapper session did not acquire its application lock")
        second = executor.submit(worker, 8, False)
        if not second_lock_attempting.wait(timeout=15):
            raise RuntimeError("second legacy wrapper session did not start its lock attempt")
        observer = connect("dbBingo")
        observer_cursor = observer.cursor()
        deadline = time.monotonic() + 20
        while time.monotonic() < deadline:
            with spids_lock:
                second_spid = spids.get("second")
                first_spid = spids.get("first")
            if second_spid is not None:
                observer_cursor.execute("""
                    SELECT session_id, blocking_session_id, wait_type, wait_resource
                    FROM sys.dm_exec_requests
                    WHERE session_id=? AND wait_type LIKE 'LCK_M_%'
                """, second_spid)
                blocked = [
                    {"spid": int(row[0]), "blocking_spid": int(row[1]),
                     "wait_type": row[2], "wait_resource": row[3]}
                    for row in observer_cursor.fetchall()
                ]
                if blocked and blocked[0]["blocking_spid"] == first_spid:
                    break
            time.sleep(0.05)
    finally:
        release_first.set()
        if observer is not None:
            observer.close()
        try:
            first_result = first.result(timeout=30)
            second_result = second.result(timeout=30) if second is not None else None
        finally:
            executor.shutdown(wait=True, cancel_futures=True)

    if not blocked or second_result is None:
        raise RuntimeError(
            f"legacy wrapper application lock did not produce the expected waiter: "
            f"spids={spids}, blocked={blocked}, results={[first_result, second_result]}"
        )
    results = [first_result, second_result]
    expected_output = {"cd_jogada": 0, "jogadores": -1, "cartela": "", "fim": 0}
    if any(row["procedure_output"] != expected_output for row in results):
        raise RuntimeError(f"serialized legacy wrapper outputs mismatch: {results}")
    if sorted(row["application_lock_result"] for row in results) != [0, 1]:
        raise RuntimeError(f"serialized legacy wrapper lock results mismatch: {results}")

    verify = connect("dbBingo")
    verify_cursor = verify.cursor()
    verify_cursor.execute("""
        SELECT BolaNum, COUNT(*), COUNT(DISTINCT BolaSorteada)
        FROM dbo.BolasRodada
        WHERE ID_Rodada=? AND Fl_Cancelada=0
        GROUP BY BolaNum ORDER BY BolaNum
    """, round_id)
    sequence_groups = [list(row) for row in verify_cursor.fetchall()]
    verify_cursor.execute(
        "SELECT Sorteado, Qt_BolasLinha1 FROM dbo.Cartelas WHERE Cd_Cartela=?",
        card_id,
    )
    card_state = list(verify_cursor.fetchone())
    verify.close()
    if sequence_groups != [[1, 1, 1], [2, 1, 1]]:
        raise RuntimeError(f"serialized legacy wrapper still duplicated active sequence: {sequence_groups}")
    if card_state != [3, 2]:
        raise RuntimeError(f"serialized legacy wrapper card state mismatch: {card_state}")
    return {
        "fixture": "unchanged dbo.sp_SORTEIO invoked inside test-only transaction-owned applock wrapper",
        "round_id": round_id,
        "card_id": card_id,
        "worker_results": results,
        "blocked_second_session_before_release": blocked,
        "active_sequence_groups": sequence_groups,
        "card_state": card_state,
        "legacy_procedure_modified": False,
        "contract": "acquire exclusive per-round application lock before invoking dbo.sp_SORTEIO; retain through outer transaction commit",
    }


def main():
    raw = SCHEMA.read_bytes()
    git_blob_sha = hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\x00" + raw).hexdigest()
    schema_sha256 = hashlib.sha256(raw).hexdigest()
    if raw.startswith((bytes.fromhex("fffe"), bytes.fromhex("feff"))):
        source = raw.decode("utf-16")
    else:
        source = raw.decode("utf-8-sig")
    batches = split_batches(source)
    master = connect("master")
    cur = master.cursor()
    cur.execute("IF DB_ID(N'dbBingo') IS NULL CREATE DATABASE [dbBingo];")
    master.close()

    conn = connect("dbBingo")
    cur = conn.cursor()
    executed = 0
    skipped_views = []
    local_view_batches = []
    external_view_names = set()
    executed_views = []
    for index, batch in enumerate(batches, 1):
        view_match = re.search(
            r"\b(?:CREATE|ALTER)\s+(?:OR\s+ALTER\s+)?VIEW\s+\[?([^\s\].]+)\]?\.\[?([^\s\]]+)\]?",
            batch,
            re.I,
        )
        if view_match:
            view_name = view_match.group(2)
            if re.search(r"\bdbVideoBingo\b", batch, re.I):
                external_view_names.add(view_name)
                skipped_views.append({"batch": index, "view": view_name, "reason": "external_dbVideoBingo"})
            else:
                # Defer local views until all base tables and functions exist.
                local_view_batches.append((index, batch, view_name))
            continue
        try:
            cur.execute(batch)
            executed += 1
        except pyodbc.Error as exc:
            first = next((line.strip() for line in batch.splitlines() if line.strip()), "")
            raise RuntimeError(
                f"schema batch {index} failed; first_line={first!r}; error={exc}"
            ) from exc

    eligible_view_batches = []
    for index, batch, view_name in local_view_batches:
        dependencies = [
            name for name in external_view_names
            if re.search(r"\b" + re.escape(name) + r"\b", batch, re.I)
        ]
        if dependencies:
            skipped_views.append({
                "batch": index,
                "view": view_name,
                "reason": "depends_on_skipped_view",
                "dependencies": dependencies,
            })
        else:
            eligible_view_batches.append((index, batch, view_name))

    pending_views = eligible_view_batches
    while pending_views:
        deferred = []
        last_error = None
        for index, batch, view_name in pending_views:
            try:
                cur.execute(batch)
                executed += 1
                executed_views.append(view_name)
            except pyodbc.Error as exc:
                message = str(exc)
                if "Invalid object name" in message or "Could not find object" in message:
                    deferred.append((index, batch, view_name))
                    last_error = message
                else:
                    raise RuntimeError(
                        f"view batch {index} ({view_name}) failed: {exc}"
                    ) from exc
        if len(deferred) == len(pending_views):
            unresolved = [name for _, _, name in deferred]
            raise RuntimeError(
                f"local views unresolved after dependency retries: {unresolved}; last_error={last_error}"
            )
        pending_views = deferred

    cur.execute("""
        SELECT
          (SELECT COUNT(*) FROM sys.tables) AS tables_count,
          (SELECT COUNT(*) FROM sys.procedures) AS procedures_count,
          (SELECT COUNT(*) FROM sys.views) AS views_count,
          (SELECT COUNT(*) FROM sys.types WHERE is_user_defined=1) AS user_types_count,
          (SELECT COUNT(*) FROM sys.objects WHERE type='R') AS rules_count
    """)
    counts = cur.fetchone()
    objects = {}
    for name, typ in [
        ("Cartelas", "U"), ("BolasRodada", "U"), ("Programacao", "U"),
        ("sp_SORTEIO", "P"), ("sp_SORTEIO_Ganhadores", "P"),
        ("sp_FinalizaRodada", "P"),
    ]:
        cur.execute("SELECT OBJECT_ID(?, ?)", f"dbo.{name}", typ)
        objects[name] = cur.fetchone()[0] is not None

    columns = {}
    for table in ("Cartelas", "BolasRodada", "Programacao"):
        cur.execute("""
            SELECT c.name
            FROM sys.columns c
            JOIN sys.objects o ON o.object_id=c.object_id
            WHERE o.schema_id=SCHEMA_ID('dbo') AND o.name=?
            ORDER BY c.column_id
        """, table)
        columns[table] = [row[0] for row in cur.fetchall()]

    # Assert the restored legacy schema's physical contracts before exercising writers.
    cur.execute("""
        SELECT
          c.name,
          TYPE_NAME(c.user_type_id) AS type_name,
          c.is_nullable,
          CASE WHEN ic.column_id IS NULL THEN 0 ELSE 1 END AS is_identity,
          CASE WHEN pk.column_id IS NULL THEN 0 ELSE 1 END AS is_primary_key
        FROM sys.columns c
        JOIN sys.objects o ON o.object_id=c.object_id
        LEFT JOIN sys.identity_columns ic
          ON ic.object_id=c.object_id AND ic.column_id=c.column_id
        LEFT JOIN (
          SELECT ic.object_id, ic.column_id
          FROM sys.indexes i
          JOIN sys.index_columns ic
            ON ic.object_id=i.object_id AND ic.index_id=i.index_id
          WHERE i.is_primary_key=1
        ) pk ON pk.object_id=c.object_id AND pk.column_id=c.column_id
        WHERE o.schema_id=SCHEMA_ID('dbo') AND (
          (o.name='BolasRodada' AND c.name IN ('Chave','BolaNum')) OR
          (o.name='Cartelas' AND c.name IN
            ('Qt_BolasLinha1','Qt_BolasLinha2','Qt_BolasLinha3',
             'Qt_BolasLinhaProvavel','Qt_LinhasFechadas'))
        )
    """)
    column_contracts = {
        row[0]: {
            "type": row[1], "nullable": bool(row[2]),
            "identity": bool(row[3]), "primary_key": bool(row[4]),
        }
        for row in cur.fetchall()
    }
    required_contracts = {
        "Chave": ("int", True, False, True),
        "BolaNum": ("tinyint", False, False, False),
        "Qt_BolasLinha1": ("tinyint", False, False, False),
        "Qt_BolasLinha2": ("tinyint", False, False, False),
        "Qt_BolasLinha3": ("tinyint", False, False, False),
        "Qt_BolasLinhaProvavel": ("tinyint", False, False, False),
        "Qt_LinhasFechadas": ("tinyint", False, False, False),
    }
    for name, expected in required_contracts.items():
        actual = column_contracts.get(name)
        if actual is None or (
            actual["type"], actual["identity"], actual["nullable"], actual["primary_key"]
        ) != expected:
            raise RuntimeError(
                f"legacy column contract mismatch for {name}: "
                f"expected={expected}, actual={actual}"
            )

    cur.execute("""
        SELECT COUNT(*)
        FROM sys.indexes i
        WHERE i.object_id=OBJECT_ID('dbo.BolasRodada')
          AND i.is_unique=1
          AND (
            SELECT COUNT(*)
            FROM sys.index_columns ic
            WHERE ic.object_id=i.object_id AND ic.index_id=i.index_id
              AND ic.key_ordinal > 0
          )=2
          AND EXISTS (
            SELECT 1 FROM sys.index_columns ic
            JOIN sys.columns c ON c.object_id=ic.object_id AND c.column_id=ic.column_id
            WHERE ic.object_id=i.object_id AND ic.index_id=i.index_id
              AND ic.key_ordinal=1 AND c.name='ID_Rodada'
          )
          AND EXISTS (
            SELECT 1 FROM sys.index_columns ic
            JOIN sys.columns c ON c.object_id=ic.object_id AND c.column_id=ic.column_id
            WHERE ic.object_id=i.object_id AND ic.index_id=i.index_id
              AND ic.key_ordinal=2 AND c.name='BolaNum'
          )
    """)
    unique_sequence_indexes = cur.fetchone()[0]
    if unique_sequence_indexes:
        raise RuntimeError(
            "legacy schema unexpectedly enforces uniqueness on (ID_Rodada, BolaNum)"
        )

    # Synthetic, isolated fixture: execute the versioned writers on the restored schema.
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Programacao
            (TipoRodada, Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada, Fl_Estornada, Situacao)
        VALUES (0, 0, 0, 0, 0);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """)
    program_id = cur.fetchone()[0]

    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Rodadas
            (Dt_IniRodada, Cd_Rodada, Qt_Jogadores, Qt_Cartelas,
             Qt_BolaMaxima, Qt_BolaSuperBingo, CartInicial, CartFinal,
             Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo,
             Qt_BolasLinha, Qt_BolasBingo, StatusRodada, Vl_Serie, TipoSerie,
             Qt_CartJogador, TipoRodada, Fl_Interrompida, ID_Programacao)
        VALUES
            (GETDATE(), 1, 1, 1, 90, 90, 1, 1,
             1, 1, 1, 0, 0,
             0, 0, 0, 1, 0, 1, 0, 0, ?);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, program_id)
    round_id = cur.fetchone()[0]

    ball_columns = ", ".join(f"Bola{i:02d}" for i in range(1, 17))
    ball_placeholders = ", ".join("?" for _ in range(16))
    cur.execute(f"""
        SET NOCOUNT ON;
        INSERT INTO dbo.Cartelas
            ({ball_columns}, Sorteado, Qt_BolasLinha1, Qt_BolasLinha2,
             Qt_BolasLinha3, Qt_BolasLinhaProvavel, Qt_LinhasFechadas,
             Qt_BolasTotal, Cd_Jogador)
        VALUES ({ball_placeholders}, 0, 0, 0, 0, 0, 0, 0, 1);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, *range(1, 17))
    card_id = cur.fetchone()[0]
    cur.execute(
        "INSERT INTO dbo.IndiceBolas (Cd_Cartela, Num, Pos) VALUES (?, 1, 1)",
        card_id,
    )

    def call_draw(target_round_id, cancel):
        cur.execute("""
            SET NOCOUNT ON;
            DECLARE @Cd_Jogada int, @Qt_JogadoresParaBater int;
            DECLARE @Cartela varchar(255), @FimRodada smallint;
            EXEC dbo.sp_SORTEIO
                @Id_Rodada=?, @BolaSorteada=1, @Cancelar=?,
                @Cd_Jogada=@Cd_Jogada OUTPUT,
                @Qt_JogadoresParaBater=@Qt_JogadoresParaBater OUTPUT,
                @Cartela=@Cartela OUTPUT,
                @FimRodada=@FimRodada OUTPUT;
            SELECT @Cd_Jogada, @Qt_JogadoresParaBater, @Cartela, @FimRodada;
        """, target_round_id, cancel)
        row = cur.fetchone()
        return {"cd_jogada": row[0], "jogadores": row[1], "cartela": row[2], "fim": row[3]}

    draw_output = call_draw(round_id, 0)
    cur.execute("""
        SELECT Sorteado, Qt_BolasLinha1, Qt_BolasLinha2, Qt_BolasLinha3,
               Qt_BolasLinhaProvavel, Qt_LinhasFechadas
        FROM dbo.Cartelas WHERE Cd_Cartela=?
    """, card_id)
    after_draw = list(cur.fetchone())
    cur.execute("""
        SELECT BolaNum, BolaSorteada, Fl_Cancelada
        FROM dbo.BolasRodada WHERE ID_Rodada=?
    """, round_id)
    ball_after_draw = list(cur.fetchone())

    cancel_output = call_draw(round_id, 1)
    cur.execute("""
        SELECT Sorteado, Qt_BolasLinha1, Qt_BolasLinha2, Qt_BolasLinha3,
               Qt_BolasLinhaProvavel, Qt_LinhasFechadas
        FROM dbo.Cartelas WHERE Cd_Cartela=?
    """, card_id)
    after_cancel = list(cur.fetchone())
    cur.execute("""
        SELECT BolaNum, BolaSorteada, Fl_Cancelada
        FROM dbo.BolasRodada WHERE ID_Rodada=?
    """, round_id)
    ball_after_cancel = list(cur.fetchone())

    # Characterize a repeated legacy cancellation; do not assume it is idempotent.
    repeated_cancel_error = None
    try:
        repeated_cancel_output = call_draw(round_id, 1)
    except pyodbc.Error as exc:
        repeated_cancel_output = None
        repeated_cancel_error = str(exc)
    cur.execute("""
        SELECT Sorteado, Qt_BolasLinha1, Qt_BolasLinha2, Qt_BolasLinha3,
               Qt_BolasLinhaProvavel, Qt_LinhasFechadas
        FROM dbo.Cartelas WHERE Cd_Cartela=?
    """, card_id)
    after_repeated_cancel = list(cur.fetchone())
    cur.execute("""
        SELECT BolaNum, BolaSorteada, Fl_Cancelada
        FROM dbo.BolasRodada WHERE ID_Rodada=?
    """, round_id)
    ball_after_repeated_cancel = list(cur.fetchone())
    repeated_error_lower = (repeated_cancel_error or "").lower()
    if repeated_cancel_output is not None:
        raise RuntimeError(
            "second legacy cancellation unexpectedly succeeded; "
            "the full-schema characterization changed"
        )
    if not all(token in repeated_error_lower for token in ("220", "tinyint", "-1")):
        raise RuntimeError(
            "second legacy cancellation did not produce the expected tinyint "
            f"overflow (SQL error 220, value -1): {repeated_cancel_error!r}"
        )
    if after_repeated_cancel != after_cancel or ball_after_repeated_cancel != ball_after_cancel:
        raise RuntimeError(
            "repeated cancellation changed persisted state after the expected overflow: "
            f"cartela={after_repeated_cancel}, balls={ball_after_repeated_cancel}"
        )

    cur.execute("""
        INSERT INTO dbo.Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem, Fl_Jogou)
        VALUES (?, 1, 1, 0)
    """, round_id)
    cur.execute("EXEC dbo.sp_FinalizaRodada @ID_Rodada=?", round_id)
    cur.execute("SELECT Situacao FROM dbo.Programacao WHERE ID_Programacao=?", program_id)
    finalized_program_status = cur.fetchone()[0]
    cur.execute("SELECT Dt_FimRodada FROM dbo.Rodadas WHERE ID_Rodada=?", round_id)
    finalized_at = cur.fetchone()[0]
    cur.execute("SELECT Fl_Jogou FROM dbo.Rodada_Jogadas WHERE ID_Rodada=?", round_id)
    finalized_play_status = cur.fetchone()[0]

    # Line-winner fixture: the draw advances one row from four to five.
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Programacao
            (TipoRodada, Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada, Fl_Estornada, Situacao)
        VALUES (0, 0, 0, 0, 0);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """)
    line_program_id = cur.fetchone()[0]
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Rodadas
            (Dt_IniRodada, Cd_Rodada, Qt_Jogadores, Qt_Cartelas,
             Qt_BolaMaxima, Qt_BolaSuperBingo, CartInicial, CartFinal,
             Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo,
             Qt_BolasLinha, Qt_BolasBingo, StatusRodada, Vl_Serie, TipoSerie,
             Qt_CartJogador, TipoRodada, Fl_Interrompida, ID_Programacao)
        VALUES
            (GETDATE(), 2, 1, 1, 90, 90, 1, 1,
             1, 100, 200, 100, 0,
             0, 0, 10, 1, 0, 1, 0, 0, ?);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, line_program_id)
    line_round_id = cur.fetchone()[0]
    cur.execute(f"""
        SET NOCOUNT ON;
        INSERT INTO dbo.Cartelas
            ({ball_columns}, Sorteado, Qt_BolasLinha1, Qt_BolasLinha2,
             Qt_BolasLinha3, Qt_BolasLinhaProvavel, Qt_LinhasFechadas,
             Qt_BolasTotal, Cd_Jogador)
        VALUES ({ball_placeholders}, 0, 4, 0, 0, 4, 0, 4, 2);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, *range(1, 17))
    line_card_id = cur.fetchone()[0]
    cur.execute(
        "INSERT INTO dbo.IndiceBolas (Cd_Cartela, Num, Pos) VALUES (?, 1, 1)",
        line_card_id,
    )
    cur.execute(
        "INSERT INTO dbo.Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem, Fl_Jogou) VALUES (?, 11, 2, 0)",
        line_round_id,
    )
    line_output = call_draw(line_round_id, 0)
    cur.execute("""
        SELECT Cd_Jogada, Cd_Jogador, Cd_Cartela, Vl_Premio
        FROM dbo.GanhadoresRodada WHERE ID_Rodada=?
    """, line_round_id)
    line_winners = [[row[0], row[1], row[2], int(row[3])] for row in cur.fetchall()]
    cur.execute("SELECT StatusRodada, Qt_BolasLinha FROM dbo.Rodadas WHERE ID_Rodada=?", line_round_id)
    line_round_state = list(cur.fetchone())
    cur.execute("SELECT Fl_Jogou FROM dbo.Rodada_Jogadas WHERE ID_Rodada=? AND Cd_Jogada=11", line_round_id)
    line_next_play_state = cur.fetchone()[0]
    if line_output["cd_jogada"] != 11 or line_output["jogadores"] != -1 or line_output["fim"] != 0:
        raise RuntimeError(f"line winner output mismatch: {line_output}")
    if len(line_winners) != 1 or line_winners[0][0] != 10 or line_winners[0][3] != 100:
        raise RuntimeError(f"line winner rows mismatch: {line_winners}")
    if line_round_state != [11, 1] or line_next_play_state != -1:
        raise RuntimeError(f"line winner state mismatch: {line_round_state}, {line_next_play_state}")

    # Bingo-winner fixture: call the versioned winner procedure on a fully marked synthetic card.
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Programacao
            (TipoRodada, Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada, Fl_Estornada, Situacao)
        VALUES (0, 0, 0, 0, 0);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """)
    bingo_program_id = cur.fetchone()[0]
    cur.execute("""
        SET NOCOUNT ON;
        INSERT INTO dbo.Rodadas
            (Dt_IniRodada, Cd_Rodada, Qt_Jogadores, Qt_Cartelas,
             Qt_BolaMaxima, Qt_BolaSuperBingo, CartInicial, CartFinal,
             Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo,
             Qt_BolasLinha, Qt_BolasBingo, StatusRodada, Vl_Serie, TipoSerie,
             Qt_CartJogador, TipoRodada, Fl_Interrompida, ID_Programacao)
        VALUES
            (GETDATE(), 3, 1, 1, 90, 90, 1, 1,
             1, 100, 200, 100, 0,
             0, 0, 11, 1, 0, 1, 0, 0, ?);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, bingo_program_id)
    bingo_round_id = cur.fetchone()[0]
    cur.execute(f"""
        SET NOCOUNT ON;
        INSERT INTO dbo.Cartelas
            ({ball_columns}, Sorteado, Qt_BolasLinha1, Qt_BolasLinha2,
             Qt_BolasLinha3, Qt_BolasLinhaProvavel, Qt_LinhasFechadas,
             Qt_BolasTotal, Cd_Jogador)
        VALUES ({ball_placeholders}, 32767, 5, 5, 5, 5, 3, 15, 3);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, *range(1, 17))
    bingo_card_id = cur.fetchone()[0]
    cur.execute("""
        INSERT INTO dbo.Rodada_Config
            (Vl_Acumulado, Fl_ValorPremioFixo, TipoRodada, Fl_HabilitarPreVenda)
        VALUES (100, 0, 0, 0)
    """)
    cur.execute(
        "INSERT INTO dbo.Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem, Fl_Jogou) VALUES (?, 255, 1, 0)",
        bingo_round_id,
    )
    cur.execute("""
        SET NOCOUNT ON;
        DECLARE @Cd_Jogada int, @Qt_JogadoresParaBater int;
        DECLARE @Cartela varchar(255), @FimRodada smallint;
        EXEC dbo.sp_SORTEIO_Ganhadores
            @ID_Rodada=?, @BolaNum=1,
            @Cd_Jogada=@Cd_Jogada OUTPUT,
            @Qt_JogadoresParaBater=@Qt_JogadoresParaBater OUTPUT,
            @Cartela=@Cartela OUTPUT,
            @FimRodada=@FimRodada OUTPUT;
        SELECT @Cd_Jogada, @Qt_JogadoresParaBater, @Cartela, @FimRodada;
    """, bingo_round_id)
    bingo_output_row = cur.fetchone()
    bingo_output = {
        "cd_jogada": bingo_output_row[0],
        "jogadores": bingo_output_row[1],
        "cartela": bingo_output_row[2],
        "fim": bingo_output_row[3],
    }
    cur.execute("""
        SELECT Cd_Jogada, Cd_Jogador, Cd_Cartela, Vl_Premio
        FROM dbo.GanhadoresRodada WHERE ID_Rodada=?
        ORDER BY Cd_Jogada
    """, bingo_round_id)
    bingo_winners = [[row[0], row[1], row[2], int(row[3])] for row in cur.fetchall()]
    cur.execute("SELECT Qt_BolasBingo, StatusRodada FROM dbo.Rodadas WHERE ID_Rodada=?", bingo_round_id)
    bingo_round_state = list(cur.fetchone())
    cur.execute("SELECT Vl_Acumulado FROM dbo.Rodada_Config")
    accumulated_values = [int(row[0]) for row in cur.fetchall()]
    cur.execute("SELECT Fl_Jogou FROM dbo.Rodada_Jogadas WHERE ID_Rodada=? AND Cd_Jogada=255", bingo_round_id)
    bingo_final_play_state = cur.fetchone()[0]
    if bingo_output["cd_jogada"] != 255 or bingo_output["jogadores"] != -1 or bingo_output["fim"] != -1:
        raise RuntimeError(f"bingo winner output mismatch: {bingo_output}")
    if len(bingo_winners) != 2 or [row[0] for row in bingo_winners] != [11, 90] or [row[3] for row in bingo_winners] != [200, 100]:
        raise RuntimeError(f"bingo winner rows mismatch: {bingo_winners}")
    if bingo_round_state != [1, 255] or any(value != 0 for value in accumulated_values) or bingo_final_play_state != -1:
        raise RuntimeError(f"bingo winner state mismatch: {bingo_round_state}, {accumulated_values}, {bingo_final_play_state}")

    winner_smoke = {
        "line": {
            "round_id": line_round_id, "card_id": line_card_id, "output": line_output,
            "winners": line_winners, "round_state": line_round_state,
            "next_play_state": line_next_play_state,
        },
        "bingo": {
            "round_id": bingo_round_id, "card_id": bingo_card_id, "output": bingo_output,
            "winners": bingo_winners, "round_state": bingo_round_state,
            "accumulated_values": accumulated_values,
            "final_play_state": bingo_final_play_state,
        },
    }

    procedure_smoke = {
        "fixture": "single synthetic round/card, status 0 to avoid winner branches",
        "round_id": round_id,
        "card_id": card_id,
        "draw_output": draw_output,
        "after_draw": after_draw,
        "ball_after_draw": ball_after_draw,
        "cancel_output": cancel_output,
        "after_cancel": after_cancel,
        "ball_after_cancel": ball_after_cancel,
        "repeated_cancel": {
            "output": repeated_cancel_output,
            "error": repeated_cancel_error,
            "cartela_state": after_repeated_cancel,
            "ball_state": ball_after_repeated_cancel,
        },
        "finalization": {
            "program_status": finalized_program_status,
            "round_finished": finalized_at is not None,
            "play_status": finalized_play_status,
        },
    }
    expected_outputs = {"cd_jogada": 0, "jogadores": -1, "cartela": "", "fim": 0}
    if draw_output != expected_outputs or after_draw != [1, 1, 0, 0, 1, 0] or ball_after_draw != [1, 1, 0]:
        raise RuntimeError(f"sp_SORTEIO draw fixture failed: {procedure_smoke}")
    if cancel_output != expected_outputs or after_cancel != [0, 0, 0, 0, 0, 0] or ball_after_cancel != [1, 1, -1]:
        raise RuntimeError(f"sp_SORTEIO cancel fixture failed: {procedure_smoke}")
    if finalized_program_status != 4 or finalized_at is None or finalized_play_status != -1:
        raise RuntimeError(f"sp_FinalizaRodada fixture failed: {procedure_smoke}")

    concurrency_smoke = run_concurrency_smoke()
    serialized_candidate_smoke = run_serialized_candidate_smoke()
    serialized_legacy_wrapper_smoke = run_serialized_legacy_wrapper_smoke()

    report = {
        "database": "dbBingo",
        "schema_source": "decompiler/SQL/scripts/schema_dbBingo_2004.sql",
        "schema_git_blob_sha": git_blob_sha,
        "schema_sha256": schema_sha256,
        "batches_total": len(batches),
        "batches_executed": executed,
        "view_batches_skipped": skipped_views,
        "views_executed": executed_views,
        "counts": {
            "tables": counts[0],
            "procedures": counts[1],
            "views": counts[2],
            "user_types": counts[3],
            "rules": counts[4],
        },
        "required_objects": objects,
        "core_columns": columns,
        "legacy_column_contracts": column_contracts,
        "unique_sequence_indexes": unique_sequence_indexes,
        "procedure_smoke": procedure_smoke,
        "winner_smoke": winner_smoke,
        "concurrency_smoke": concurrency_smoke,
        "serialized_candidate_smoke": serialized_candidate_smoke,
        "serialized_legacy_wrapper_smoke": serialized_legacy_wrapper_smoke,
        "scope": (
            "Disposable SQL Server 2022 only. Views referencing dbVideoBingo or "
            "depending on skipped dbVideoBingo views are skipped; other local views "
            "are installed. No production database is accessed."
        ),
    }
    out = pathlib.Path(os.environ.get("GITHUB_WORKSPACE", ".")) / "schema-smoke.json"
    out.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print("SORTEIO_FULL_SCHEMA_SMOKE " + json.dumps(report, sort_keys=True))
    conn.close()


if __name__ == "__main__":
    main()
