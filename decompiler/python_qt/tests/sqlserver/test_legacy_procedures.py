"""Disposable SQL Server characterization tests for the versioned legacy procedures.

These tests execute only against an ephemeral SQL Server database created by CI.
They characterize the checked-in T-SQL; they do not certify production deployment,
VB6 equivalence, or the proposed Python adapter.
"""
from __future__ import annotations

import os
import re
import time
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
                Qt_BolaMaxima int NOT NULL
            );
            CREATE TABLE dbo.Cartelas(
                Cd_Cartela int NOT NULL PRIMARY KEY,
                Cd_Jogador int NULL,
                Sorteado int NOT NULL,
                Qt_BolasLinha1 int NOT NULL,
                Qt_BolasLinha2 int NOT NULL,
                Qt_BolasLinha3 int NOT NULL,
                Qt_BolasLinhaProvavel int NOT NULL,
                Qt_LinhasFechadas int NOT NULL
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
        """)
        for filename in (
            "dbo.sp_SORTEIO_Ganhadores.StoredProcedure.sql",
            "dbo.sp_SORTEIO.StoredProcedure.sql",
        ):
            source = (SQL / filename).read_text(encoding="utf-8-sig")
            for batch in batches(source):
                cur.execute(batch)

    def setUp(self):
        cur = self.conn.cursor()
        cur.execute("IF OBJECT_ID('dbo.trg_test_fail_insert','TR') IS NOT NULL DROP TRIGGER dbo.trg_test_fail_insert;")
        cur.execute("DELETE FROM dbo.BolasRodada; DELETE FROM dbo.IndiceBolas; DELETE FROM dbo.Cartelas; DELETE FROM dbo.Rodadas;")
        cur.execute("INSERT dbo.Rodadas(ID_Rodada,StatusRodada,Qt_BolaMaxima) VALUES(1,0,75);")
        cur.execute("""
            INSERT dbo.Cartelas(
                Cd_Cartela,Cd_Jogador,Sorteado,Qt_BolasLinha1,Qt_BolasLinha2,
                Qt_BolasLinha3,Qt_BolasLinhaProvavel,Qt_LinhasFechadas
            ) VALUES(100,10,0,0,0,0,0,0);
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

    def test_autocommit_error_after_update_exposes_partial_persistence(self):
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
        self.assertEqual(self.scalar("SELECT Sorteado FROM dbo.Cartelas WHERE Cd_Cartela=100"), 1)
        self.assertEqual(self.scalar("SELECT COUNT(*) FROM dbo.BolasRodada"), 0)


if __name__ == "__main__":
    unittest.main()
