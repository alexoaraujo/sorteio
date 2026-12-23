#!/usr/bin/env python3
"""Install the versioned dbBingo schema into a disposable SQL Server and inventory it."""
import hashlib
import json
import os
import pathlib
import re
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


def main():
    raw = SCHEMA.read_bytes()
    git_blob_sha = hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\\x00" + raw).hexdigest()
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
            if re.search(r"\\b" + re.escape(name) + r"\\b", batch, re.I)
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
        VALUES ({ball_placeholders}, 0, 0, 0, 0, 0, 0, 15, 1);
        SELECT CONVERT(int, SCOPE_IDENTITY());
    """, *range(1, 17))
    card_id = cur.fetchone()[0]
    cur.execute(
        "INSERT INTO dbo.IndiceBolas (Cd_Cartela, Num, Pos) VALUES (?, 1, 1)",
        card_id,
    )

    def call_draw(cancel):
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
        """, round_id, cancel)
        row = cur.fetchone()
        return {"cd_jogada": row[0], "jogadores": row[1], "cartela": row[2], "fim": row[3]}

    draw_output = call_draw(0)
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

    cancel_output = call_draw(1)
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
        "procedure_smoke": procedure_smoke,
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
