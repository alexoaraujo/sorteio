"""Disposable SQL Server characterization tests for the versioned legacy procedures.

These tests execute only against an ephemeral SQL Server database created by CI.
They characterize the checked-in T-SQL; they do not certify production deployment,
VB6 equivalence, or the proposed Python adapter.
"""
from __future__ import annotations

import os
import re
import time
import threading
import uuid
import unittest
from pathlib import Path

import pyodbc


ROOT = Path(__file__).resolve().parents[4]
SQL = ROOT / "decompiler" / "SQL" / "scripts"
PASSWORD = os.environ["MSSQL_SA_PASSWORD"]
CONNECTION = (
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=127.0.0.1,1433;UID=sa;"
    f"PWD={PASSWORD};Encrypt=no;TrustServerCertificate=yes;"
)


def connect(database="master", autocommit=True):
    return pyodbc.connect(
        CONNECTION + f"DATABASE={database};",
        autocommit=autocommit,
        timeout=5,
    )


def wait_for_sql_server():
    last_error = None
    for _ in range(60):
        try:
            with connect() as conn:
                conn.cursor().execute("SELECT 1").fetchone()
            return
        except pyodbc.Error as exc:
            last_error = exc
            time.sleep(2)
    raise RuntimeError(f"SQL Server did not become ready: {last_error}")


def read_sql_source(path: Path) -> str:
    raw = path.read_bytes()
    if raw.startswith((b"\xff\xfe", b"\xfe\xff")):
        return raw.decode("utf-16")
    return raw.decode("utf-8-sig")


def batches(script: str):
    script = script.lstrip("\ufeff")
    script = re.sub(r"(?im)^\s*USE\s+\[[^]]+\]\s*$", "", script)
    return [
        part.strip()
        for part in re.split(r"(?im)^\s*GO\s*(?:--.*)?$", script)
        if part.strip()
    ]


class LegacyProcedureSqlServerTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        wait_for_sql_server()
        with connect() as conn:
            cur = conn.cursor()
            cur.execute(
                "IF DB_ID(N'SorteioContractTests') IS NULL "
                "CREATE DATABASE SorteioContractTests"
            )
        cls.conn = connect("SorteioContractTests", autocommit=True)
        cls.install_fixture()

    @classmethod
    def tearDownClass(cls):
        cls.conn.close()
        with connect() as conn:
            conn.cursor().execute(
                "ALTER DATABASE SorteioContractTests SET SINGLE_USER WITH ROLLBACK IMMEDIATE; "
                "DROP DATABASE SorteioContractTests"
            )

    @classmethod
    def install_fixture(cls):
        cur = cls.conn.cursor()
        cur.execute("""
            IF OBJECT_ID('dbo.sp_SORTEIO','P') IS NOT NULL DROP PROCEDURE dbo.sp_SORTEIO;
            IF OBJECT_ID('dbo.sp_SORTEIO_Ganhadores','P') IS NOT NULL DROP PROCEDURE dbo.sp_SORTEIO_Ganhadores;
            IF OBJECT_ID('dbo.trg_test_fail_insert','TR') IS NOT NULL DROP TRIGGER dbo.trg_test_fail_insert;
            DROP TABLE IF EXISTS dbo.BolasRodada;
            DROP TABLE IF EXISTS dbo.IndiceBolas;
            DROP TABLE IF EXISTS dbo.Cartelas;
            DROP TABLE IF EXISTS dbo.Rodadas;

            CREATE TABLE dbo.Rodadas(
                ID_Rodada int NOT NULL PRIMARY KEY,
                StatusRodada int NOT NULL,
                Qt_BolaMaxima int NOT NULL,
                Vl_Bingo money NULL,
                Vl_Acumulado money NULL,
                Vl_Linha money NULL,
                Qt_BolasBingo int NULL,
                Qt_BolasLinha int NULL,
                ID_Programacao int NULL,
                Dt_FimRodada datetime NULL
            );
            CREATE TABLE dbo.Cartelas(
                Cd_Cartela int NOT NULL PRIMARY KEY,
                Cd_Jogador int NULL,
                Sorteado int NOT NULL,
                Qt_BolasLinha1 int NOT NULL,
                Qt_BolasLinha2 int NOT NULL,
                Qt_BolasLinha3 int NOT NULL,
                Qt_BolasLinhaProvavel int NOT NULL,
                Qt_LinhasFechadas int NOT NULL,
                Qt_BolasTotal int NOT NULL,
                Bola01 tinyint NULL, Bola02 tinyint NULL, Bola03 tinyint NULL,
                Bola04 tinyint NULL, Bola05 tinyint NULL, Bola06 tinyint NULL,
                Bola07 tinyint NULL, Bola08 tinyint NULL, Bola09 tinyint NULL,
                Bola10 tinyint NULL, Bola11 tinyint NULL, Bola12 tinyint NULL,
                Bola13 tinyint NULL, Bola14 tinyint NULL, Bola15 tinyint NULL
            );
            CREATE TABLE dbo.IndiceBolas(
                Cd_Cartela int NOT NULL,
                Num tinyint NOT NULL,
                Pos int NOT NULL
            );
            CREATE TABLE dbo.BolasRodada(
                ID_Rodada int NOT NULL,
                BolaNum int NOT NULL,
                BolaSorteada tinyint NOT NULL,
                Fl_Cancelada int NOT NULL
            );
            CREATE TABLE dbo.GanhadoresRodada(
                Id_Rodada int, Cd_Jogada int, Cd_Jogador int,
                Cd_Cartela int, Vl_Premio money
            );
            CREATE TABLE dbo.Rodada_Config(Vl_Acumulado money NULL);
            CREATE TABLE dbo.Rodada_Jogadas(
                ID_Rodada int, Fl_Jogou int, Cd_Jogada int, Ordem int
            );
            CREATE TABLE dbo.Programacao(ID_Programacao int PRIMARY KEY, Situacao int NULL);
        """)
        for filename in (
            "dbo.sp_SORTEIO_Ganhadores.StoredProcedure.sql",
            "dbo.sp_SORTEIO.StoredProcedure.sql",
            "dbo.sp_FinalizaRodada.StoredProcedure.sql",
        ):
            source = read_sql_source(SQL / filename)
            for batch in batches(source):
                cur.execute(batch)
        cur.execute("""
            CREATE TABLE dbo.ContractRounds(
                RoundId int NOT NULL PRIMARY KEY,
                State varchar(16) NOT NULL,
                NextSequence int NOT NULL,
                Version int NOT NULL
            );
            CREATE TABLE dbo.ContractOperations(
                OperationId uniqueidentifier NOT NULL PRIMARY KEY,
                RequestHash varbinary(32) NOT NULL,
                RoundId int NOT NULL,
                SequenceNo int NOT NULL
            );
            CREATE TABLE dbo.ContractDrawEvents(
                OperationId uniqueidentifier NOT NULL UNIQUE,
                RoundId int NOT NULL,
                SequenceNo int NOT NULL,
                BallValue tinyint NOT NULL
            );
        """)
        cur.execute("""
            CREATE OR ALTER PROCEDURE dbo.usp_TestOnlyExecuteDraw
                @RoundId int,
                @OperationId uniqueidentifier,
                @BallValue tinyint,
                @ExpectedVersion int,
                @FailBeforeCommit bit = 0
            AS
            BEGIN
                SET NOCOUNT ON;
                SET XACT_ABORT ON;
                DECLARE @RequestHash varbinary(32);
                DECLARE @ExistingHash varbinary(32);
                DECLARE @ExistingSequence int;
                DECLARE @SequenceNo int;
                DECLARE @CurrentVersion int;
                SET @RequestHash = HASHBYTES(
                    'SHA2_256',
                    CONCAT(CONVERT(varchar(20), @RoundId), ':', CONVERT(varchar(3), @BallValue))
                );
                BEGIN TRY
                    BEGIN TRANSACTION;
                    SELECT @ExistingHash=RequestHash, @ExistingSequence=SequenceNo
                    FROM dbo.ContractOperations WITH (UPDLOCK,HOLDLOCK)
                    WHERE OperationId=@OperationId;
                    IF @ExistingHash IS NOT NULL
                    BEGIN
                        IF @ExistingHash <> @RequestHash
                            THROW 51001, 'operation id reused with different request', 1;
                        COMMIT TRANSACTION;
                        SELECT @ExistingSequence AS SequenceNo;
                        RETURN;
                    END;
                    SELECT @SequenceNo=NextSequence, @CurrentVersion=Version
                    FROM dbo.ContractRounds WITH (UPDLOCK,HOLDLOCK)
                    WHERE RoundId=@RoundId AND State='drawing';
                    IF @SequenceNo IS NULL
                        THROW 51002, 'round not found or not drawing', 1;
                    IF @CurrentVersion <> @ExpectedVersion
                        THROW 51004, 'stale expected version', 1;
                    UPDATE dbo.ContractRounds
                    SET NextSequence=NextSequence+1, Version=Version+1
                    WHERE RoundId=@RoundId;
                    INSERT dbo.ContractDrawEvents(OperationId,RoundId,SequenceNo,BallValue)
                    VALUES(@OperationId,@RoundId,@SequenceNo,@BallValue);
                    INSERT dbo.ContractOperations(OperationId,RequestHash,RoundId,SequenceNo)
                    VALUES(@OperationId,@RequestHash,@RoundId,@SequenceNo);
                    IF @FailBeforeCommit=1
                        THROW 51003, 'injected failure before commit', 1;
                    COMMIT TRANSACTION;
                    SELECT @SequenceNo AS SequenceNo;
                END TRY
                BEGIN CATCH
                    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
                    THROW;
                END CATCH;
            END;
        """)

    def setUp(self):
        cur = self.conn.cursor()
        cur.execute("IF OBJECT_ID('dbo.trg_test_fail_insert','TR') IS NOT NULL DROP TRIGGER dbo.trg_test_fail_insert;")
        cur.execute("DELETE FROM dbo.BolasRodada; DELETE FROM dbo.IndiceBolas; DELETE FROM dbo.Cartelas; DELETE FROM dbo.Rodada_Jogadas; DELETE FROM dbo.Programacao; DELETE FROM dbo.Rodadas;")
        cur.execute("INSERT dbo.Programacao(ID_Programacao,Situacao) VALUES(1,0);")
        cur.execute("INSERT dbo.Rodadas(ID_Rodada,StatusRodada,Qt_BolaMaxima,ID_Programacao) VALUES(1,0,75,1);")
        cur.execute("INSERT dbo.Rodada_Jogadas(ID_Rodada,Fl_Jogou,Cd_Jogada,Ordem) VALUES(1,0,10,1),(1,0,255,2);")
        cur.execute("""
            INSERT dbo.Cartelas(
                Cd_Cartela,Cd_Jogador,Sorteado,Qt_BolasLinha1,Qt_BolasLinha2,
                Qt_BolasLinha3,Qt_BolasLinhaProvavel,Qt_LinhasFechadas,Qt_BolasTotal
            ) VALUES(100,10,0,0,0,0,0,0,0);
            INSERT dbo.IndiceBolas(Cd_Cartela,Num,Pos) VALUES(100,7,1),(100,8,2);
        """)

    def execute_draw(self, ball, cancel=0, connection=None):
        conn = connection or self.conn
        cur = conn.cursor()
        cur.execute("""
            DECLARE @Cd_Jogada int, @Qt_JogadoresParaBater int;
            DECLARE @Cartela varchar(255), @FimRodada smallint;
            EXEC dbo.sp_SORTEIO
                @Id_Rodada=?, @BolaSorteada=?, @Cancelar=?,
                @Cd_Jogada=@Cd_Jogada OUTPUT,
                @Qt_JogadoresParaBater=@Qt_JogadoresParaBater OUTPUT,
                @Cartela=@Cartela OUTPUT, @FimRodada=@FimRodada OUTPUT;
            SELECT @Cd_Jogada, @Qt_JogadoresParaBater, @Cartela, @FimRodada;
        """, 1, ball, cancel)
        while cur.description is None and cur.nextset():
            pass
        if cur.description is not None:
            cur.fetchone()


    def execute_finalize(self, connection=None):
        cur = (connection or self.conn).cursor()
        cur.execute("EXEC dbo.sp_FinalizaRodada @ID_Rodada=1")
        while cur.nextset():
            pass

    def scalar(self, sql, *params, connection=None):
        conn = connection or self.conn
        return conn.cursor().execute(sql, *params).fetchone()[0]

    def test_normal_draw_updates_mask_counters_and_event(self):
        self.execute_draw(7)
        self.assertEqual(self.scalar("SELECT Sorteado FROM dbo.Cartelas WHERE Cd_Cartela=100"), 1)
        self.assertEqual(self.scalar("SELECT Qt_BolasLinha1 FROM dbo.Cartelas WHERE Cd_Cartela=100"), 1)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.BolasRodada WHERE ID_Rodada=1 AND BolaSorteada=7 AND Fl_Cancelada=0"), 1)
        self.assertEqual(self.scalar("SELECT BolaNum FROM dbo.BolasRodada WHERE ID_Rodada=1"), 1)

    def test_cancel_reverses_mask_and_marks_event(self):
        self.execute_draw(7)
        self.execute_draw(7, cancel=1)
        self.assertEqual(self.scalar("SELECT Sorteado FROM dbo.Cartelas WHERE Cd_Cartela=100"), 0)
        self.assertEqual(self.scalar("SELECT Qt_BolasLinha1 FROM dbo.Cartelas WHERE Cd_Cartela=100"), 0)
        self.assertEqual(self.scalar("SELECT Fl_Cancelada FROM dbo.BolasRodada WHERE ID_Rodada=1"), -1)

    def test_repeated_cancel_is_not_idempotent_in_legacy_sql(self):
        self.execute_draw(7)
        self.execute_draw(7, cancel=1)
        self.execute_draw(7, cancel=1)
        self.assertEqual(self.scalar("SELECT Sorteado FROM dbo.Cartelas WHERE Cd_Cartela=100"), 1)
        self.assertEqual(self.scalar("SELECT Qt_BolasLinha1 FROM dbo.Cartelas WHERE Cd_Cartela=100"), -1)
        self.assertEqual(self.scalar("SELECT Fl_Cancelada FROM dbo.BolasRodada WHERE ID_Rodada=1"), -1)

    def test_cancelled_ball_allows_count_plus_one_ordinal_reuse(self):
        self.execute_draw(7)
        self.execute_draw(7, cancel=1)
        self.execute_draw(8)
        self.assertEqual(
            self.scalar("SELECT COUNT(*) FROM dbo.BolasRodada WHERE ID_Rodada=1 AND BolaNum=1"),
            2,
        )
        self.assertEqual(
            self.scalar("SELECT COUNT(*) FROM dbo.BolasRodada WHERE ID_Rodada=1 AND BolaSorteada=8 AND Fl_Cancelada=0"),
            1,
        )

    def test_ambient_transaction_can_rollback_all_procedure_statements(self):
        conn = connect("SorteioContractTests", autocommit=False)
        try:
            self.execute_draw(7, connection=conn)
            conn.rollback()
        finally:
            conn.close()
        self.assertEqual(self.scalar("SELECT Sorteado FROM dbo.Cartelas WHERE Cd_Cartela=100"), 0)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.BolasRodada"), 0)

    def test_autocommit_error_can_follow_persisted_draw(self):
        self.conn.cursor().execute("""
            CREATE TRIGGER dbo.trg_test_fail_insert ON dbo.BolasRodada
            AFTER INSERT AS
            BEGIN
                RAISERROR('synthetic insert failure',16,1);
            END;
        """)
        conn = connect("SorteioContractTests", autocommit=True)
        try:
            with self.assertRaises(pyodbc.Error):
                self.execute_draw(7, connection=conn)
        finally:
            conn.close()
        # RAISERROR in the AFTER INSERT trigger reaches the caller, but the
        # autocommitted statement is already durable: retry outcome is ambiguous.
        self.assertEqual(self.scalar("SELECT Sorteado FROM dbo.Cartelas WHERE Cd_Cartela=100"), 1)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.BolasRodada"), 1)



    def test_finalize_procedure_updates_round_program_and_pending_plays(self):
        self.execute_finalize()
        self.assertEqual(
            self.scalar("SELECT Fl_Jogou FROM dbo.Rodada_Jogadas WHERE Cd_Jogada=10"),
            -1,
        )
        self.assertEqual(
            self.scalar("SELECT Fl_Jogou FROM dbo.Rodada_Jogadas WHERE Cd_Jogada=255"),
            0,
        )
        self.assertIsNotNone(
            self.conn.cursor().execute("SELECT Dt_FimRodada FROM dbo.Rodadas WHERE ID_Rodada=1").fetchone()[0]
        )
        self.assertEqual(self.scalar("SELECT Situacao FROM dbo.Programacao WHERE ID_Programacao=1"), 4)

    def test_finalize_state_can_be_reapplied_but_has_no_operation_ledger(self):
        self.execute_finalize()
        self.execute_finalize()
        self.assertEqual(self.scalar("SELECT Situacao FROM dbo.Programacao WHERE ID_Programacao=1"), 4)
        self.assertEqual(
            self.scalar("SELECT Fl_Jogou FROM dbo.Rodada_Jogadas WHERE Cd_Jogada=10"),
            -1,
        )
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.Rodada_Jogadas WHERE ID_Rodada=1 AND Fl_Jogou=-1 AND Cd_Jogada<>255"), 1)

    def test_finalize_procedure_respects_ambient_rollback(self):
        conn = connect("SorteioContractTests", autocommit=False)
        try:
            self.execute_finalize(connection=conn)
            conn.rollback()
        finally:
            conn.close()
        self.assertEqual(self.scalar("SELECT Situacao FROM dbo.Programacao WHERE ID_Programacao=1"), 0)
        self.assertEqual(self.scalar("SELECT Fl_Jogou FROM dbo.Rodada_Jogadas WHERE Cd_Jogada=10"), 0)
        self.assertIsNone(self.conn.cursor().execute("SELECT Dt_FimRodada FROM dbo.Rodadas WHERE ID_Rodada=1").fetchone()[0])

    def reset_target_contract(self):
        cur = self.conn.cursor()
        cur.execute("DELETE FROM dbo.ContractDrawEvents; DELETE FROM dbo.ContractOperations; DELETE FROM dbo.ContractRounds;")
        cur.execute("INSERT dbo.ContractRounds(RoundId,State,NextSequence,Version) VALUES(1,'drawing',1,0);")

    def execute_target_command(self, operation_id, ball, fail=0, expected_version=0, connection=None):
        cur = (connection or self.conn).cursor()
        cur.execute(
            "EXEC dbo.usp_TestOnlyExecuteDraw @RoundId=?, @OperationId=?, @BallValue=?, @ExpectedVersion=?, @FailBeforeCommit=?",
            1, str(operation_id), ball, expected_version, fail,
        )
        row = cur.fetchone()
        return row[0]

    def test_target_contract_deduplicates_replayed_operation(self):
        self.reset_target_contract()
        operation_id = uuid.uuid4()
        first = self.execute_target_command(operation_id, 7)
        replay = self.execute_target_command(operation_id, 7)
        self.assertEqual(first, replay)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.ContractDrawEvents"), 1)
        self.assertEqual(self.scalar("SELECT NextSequence FROM dbo.ContractRounds WHERE RoundId=1"), 2)

    def test_target_contract_rejects_operation_id_payload_collision(self):
        self.reset_target_contract()
        operation_id = uuid.uuid4()
        self.execute_target_command(operation_id, 7)
        with self.assertRaises(pyodbc.Error):
            self.execute_target_command(operation_id, 8)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.ContractDrawEvents"), 1)

    def test_target_contract_rolls_back_injected_failure(self):
        self.reset_target_contract()
        with self.assertRaises(pyodbc.Error):
            self.execute_target_command(uuid.uuid4(), 9, fail=1)
        self.assertEqual(self.scalar("SELECT NextSequence FROM dbo.ContractRounds WHERE RoundId=1"), 1)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.ContractOperations"), 0)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.ContractDrawEvents"), 0)


    def test_target_contract_rejects_stale_version_without_mutation(self):
        self.reset_target_contract()
        self.execute_target_command(uuid.uuid4(), 7, expected_version=0)
        retry_id = uuid.uuid4()
        with self.assertRaises(pyodbc.Error):
            self.execute_target_command(retry_id, 8, expected_version=0)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.ContractDrawEvents"), 1)
        self.assertEqual(self.scalar("SELECT NextSequence FROM dbo.ContractRounds WHERE RoundId=1"), 2)
        self.assertEqual(self.scalar("SELECT Version FROM dbo.ContractRounds WHERE RoundId=1"), 1)
        self.assertEqual(
            self.execute_target_command(retry_id, 8, expected_version=1),
            2,
        )
        self.assertEqual(self.scalar("SELECT Version FROM dbo.ContractRounds WHERE RoundId=1"), 2)

    def test_target_contract_serializes_concurrent_sequence_allocation(self):
        self.reset_target_contract()
        barrier = threading.Barrier(2)
        results = []
        errors = []
        def worker(ball):
            conn = None
            try:
                conn = connect("SorteioContractTests", autocommit=True)
                barrier.wait(timeout=10)
                operation_id = uuid.uuid4()
                try:
                    sequence = self.execute_target_command(
                        operation_id, ball, expected_version=0, connection=conn
                    )
                except pyodbc.Error:
                    sequence = self.execute_target_command(
                        operation_id, ball, expected_version=1, connection=conn
                    )
                results.append(sequence)
            except Exception as exc:
                errors.append(exc)
            finally:
                if conn is not None:
                    conn.close()
        threads = [threading.Thread(target=worker, args=(value,)) for value in (17, 23)]
        for thread in threads:
            thread.start()
        for thread in threads:
            thread.join(timeout=20)
        self.assertFalse(any(thread.is_alive() for thread in threads), "concurrent workers timed out")
        self.assertEqual(errors, [])
        self.assertEqual(sorted(results), [1, 2])
        self.assertEqual(self.scalar("SELECT COUNT(DISTINCT SequenceNo) FROM dbo.ContractDrawEvents"), 2)

    def test_target_contract_replay_recovers_result_after_lost_response(self):
        self.reset_target_contract()
        operation_id = uuid.uuid4()
        committed_sequence = self.execute_target_command(operation_id, 31)
        recovered_sequence = self.execute_target_command(operation_id, 31)
        self.assertEqual(recovered_sequence, committed_sequence)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.ContractOperations"), 1)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.ContractDrawEvents"), 1)

if __name__ == "__main__":
    unittest.main()
