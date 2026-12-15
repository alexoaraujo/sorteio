/*
SORTEIO — PROFILING DE CANDIDATOS A CHAVES E RELACIONAMENTOS
SQL Server 2008 / 2008 R2
Banco: dbBingo_AUDIT (CÓPIA DE TRABALHO)

READ-ONLY: somente SELECTs. Não cria constraints, índices, tabelas ou dados.
Execute na cópia de trabalho; não use o único MDF/LDF original.
Os resultados são evidência de dados observados, não declaração automática de PK/FK.
*/

USE [dbBingo_AUDIT];
GO
SET NOCOUNT ON;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
GO

/* 1. Candidatos a identificadores: unicidade, duplicidade e NULL. */
SELECT
    'Rodadas.ID_Rodada' AS candidate,
    COUNT_BIG(*) AS total_rows,
    COUNT(DISTINCT ID_Rodada) AS distinct_nonnull_values,
    SUM(CASE WHEN ID_Rodada IS NULL THEN 1 ELSE 0 END) AS null_rows,
    (SELECT COUNT(*) FROM
        (SELECT ID_Rodada FROM dbo.Rodadas
         WHERE ID_Rodada IS NOT NULL
         GROUP BY ID_Rodada HAVING COUNT(*) > 1) AS D) AS duplicate_groups,
    (SELECT ISNULL(SUM(Cnt - 1),0) FROM
        (SELECT COUNT(*) AS Cnt FROM dbo.Rodadas
         WHERE ID_Rodada IS NOT NULL
         GROUP BY ID_Rodada HAVING COUNT(*) > 1) AS D) AS duplicate_excess
FROM dbo.Rodadas;

SELECT
    'JOGADOR.CD_JOGADOR' AS candidate,
    COUNT_BIG(*) AS total_rows,
    COUNT(DISTINCT CD_JOGADOR) AS distinct_nonnull_values,
    SUM(CASE WHEN CD_JOGADOR IS NULL THEN 1 ELSE 0 END) AS null_rows,
    (SELECT COUNT(*) FROM
        (SELECT CD_JOGADOR FROM dbo.JOGADOR
         WHERE CD_JOGADOR IS NOT NULL
         GROUP BY CD_JOGADOR HAVING COUNT(*) > 1) AS D) AS duplicate_groups,
    (SELECT ISNULL(SUM(Cnt - 1),0) FROM
        (SELECT COUNT(*) AS Cnt FROM dbo.JOGADOR
         WHERE CD_JOGADOR IS NOT NULL
         GROUP BY CD_JOGADOR HAVING COUNT(*) > 1) AS D) AS duplicate_excess
FROM dbo.JOGADOR;

SELECT
    'TransFinan.Cd_Transacao' AS candidate,
    COUNT_BIG(*) AS total_rows,
    COUNT(DISTINCT Cd_Transacao) AS distinct_nonnull_values,
    SUM(CASE WHEN Cd_Transacao IS NULL THEN 1 ELSE 0 END) AS null_rows,
    (SELECT COUNT(*) FROM
        (SELECT Cd_Transacao FROM dbo.TransFinan
         WHERE Cd_Transacao IS NOT NULL
         GROUP BY Cd_Transacao HAVING COUNT(*) > 1) AS D) AS duplicate_groups,
    (SELECT ISNULL(SUM(Cnt - 1),0) FROM
        (SELECT COUNT(*) AS Cnt FROM dbo.TransFinan
         WHERE Cd_Transacao IS NOT NULL
         GROUP BY Cd_Transacao HAVING COUNT(*) > 1) AS D) AS duplicate_excess
FROM dbo.TransFinan;

SELECT
    'BolasRodada.Chave' AS candidate,
    COUNT_BIG(*) AS total_rows,
    COUNT(DISTINCT Chave) AS distinct_nonnull_values,
    SUM(CASE WHEN Chave IS NULL THEN 1 ELSE 0 END) AS null_rows,
    (SELECT COUNT(*) FROM
        (SELECT Chave FROM dbo.BolasRodada
         WHERE Chave IS NOT NULL
         GROUP BY Chave HAVING COUNT(*) > 1) AS D) AS duplicate_groups,
    (SELECT ISNULL(SUM(Cnt - 1),0) FROM
        (SELECT COUNT(*) AS Cnt FROM dbo.BolasRodada
         WHERE Chave IS NOT NULL
         GROUP BY Chave HAVING COUNT(*) > 1) AS D) AS duplicate_excess
FROM dbo.BolasRodada;

/* 2. Candidato composto para bolas; não presumir unicidade. */
SELECT
    COUNT_BIG(*) AS total_rows,
    COUNT(*) AS duplicate_groups,
    ISNULL(SUM(Cnt - 1),0) AS duplicate_excess
FROM
(
    SELECT ID_Rodada, BolaNum, COUNT(*) AS Cnt
    FROM dbo.BolasRodada
    GROUP BY ID_Rodada, BolaNum
    HAVING COUNT(*) > 1
) AS D;

/* 3. Candidato composto para ganhadores; Cd_Jogada pode ser NULL.
      A consulta mede apenas grupos totalmente não nulos. */
SELECT
    COUNT_BIG(*) AS duplicate_groups,
    ISNULL(SUM(Cnt - 1),0) AS duplicate_excess
FROM
(
    SELECT ID_Rodada, Cd_Jogada, Cd_Cartela, COUNT(*) AS Cnt
    FROM dbo.GanhadoresRodada
    WHERE ID_Rodada IS NOT NULL
      AND Cd_Jogada IS NOT NULL
      AND Cd_Cartela IS NOT NULL
    GROUP BY ID_Rodada, Cd_Jogada, Cd_Cartela
    HAVING COUNT(*) > 1
) AS D;

/* 4. Integridade observada dos relacionamentos usados pelo código.
      orphan_nonnull_rows conta filhos não nulos sem pai correspondente. */
SELECT
    'BolasRodada.ID_Rodada -> Rodadas.ID_Rodada' AS relationship_name,
    COUNT_BIG(*) AS child_rows,
    SUM(CASE WHEN C.ID_Rodada IS NULL THEN 1 ELSE 0 END) AS null_child_rows,
    SUM(CASE WHEN C.ID_Rodada IS NOT NULL AND NOT EXISTS
        (SELECT 1 FROM dbo.Rodadas P WHERE P.ID_Rodada=C.ID_Rodada)
        THEN 1 ELSE 0 END) AS orphan_nonnull_rows
FROM dbo.BolasRodada C;

SELECT
    'GanhadoresRodada.ID_Rodada -> Rodadas.ID_Rodada' AS relationship_name,
    COUNT_BIG(*) AS child_rows,
    SUM(CASE WHEN C.ID_Rodada IS NULL THEN 1 ELSE 0 END) AS null_child_rows,
    SUM(CASE WHEN C.ID_Rodada IS NOT NULL AND NOT EXISTS
        (SELECT 1 FROM dbo.Rodadas P WHERE P.ID_Rodada=C.ID_Rodada)
        THEN 1 ELSE 0 END) AS orphan_nonnull_rows
FROM dbo.GanhadoresRodada C;

SELECT
    'GanhadoresRodada.Cd_Jogador -> JOGADOR.CD_JOGADOR' AS relationship_name,
    COUNT_BIG(*) AS child_rows,
    SUM(CASE WHEN C.Cd_Jogador IS NULL THEN 1 ELSE 0 END) AS null_child_rows,
    SUM(CASE WHEN C.Cd_Jogador IS NOT NULL AND NOT EXISTS
        (SELECT 1 FROM dbo.JOGADOR P WHERE P.CD_JOGADOR=C.Cd_Jogador)
        THEN 1 ELSE 0 END) AS orphan_nonnull_rows
FROM dbo.GanhadoresRodada C;

SELECT
    'TransFinan.Cd_Jogador -> JOGADOR.CD_JOGADOR' AS relationship_name,
    COUNT_BIG(*) AS child_rows,
    SUM(CASE WHEN C.Cd_Jogador IS NULL THEN 1 ELSE 0 END) AS null_child_rows,
    SUM(CASE WHEN C.Cd_Jogador IS NOT NULL AND NOT EXISTS
        (SELECT 1 FROM dbo.JOGADOR P WHERE P.CD_JOGADOR=C.Cd_Jogador)
        THEN 1 ELSE 0 END) AS orphan_nonnull_rows
FROM dbo.TransFinan C;

SELECT
    'TransFinan.Cd_Pagador -> CadConta.Cd_Conta' AS relationship_name,
    COUNT_BIG(*) AS child_rows,
    SUM(CASE WHEN C.Cd_Pagador IS NULL THEN 1 ELSE 0 END) AS null_child_rows,
    SUM(CASE WHEN C.Cd_Pagador IS NOT NULL AND NOT EXISTS
        (SELECT 1 FROM dbo.CadConta P WHERE P.Cd_Conta=C.Cd_Pagador)
        THEN 1 ELSE 0 END) AS orphan_nonnull_rows
FROM dbo.TransFinan C;

SELECT
    'TransFinan.Cd_Franquia -> CadFranquia.Cd_Franquia' AS relationship_name,
    COUNT_BIG(*) AS child_rows,
    SUM(CASE WHEN C.Cd_Franquia IS NULL THEN 1 ELSE 0 END) AS null_child_rows,
    SUM(CASE WHEN C.Cd_Franquia IS NOT NULL AND NOT EXISTS
        (SELECT 1 FROM dbo.CadFranquia P WHERE P.Cd_Franquia=C.Cd_Franquia)
        THEN 1 ELSE 0 END) AS orphan_nonnull_rows
FROM dbo.TransFinan C;

SELECT
    'TransFinan.Cd_UsuLiberacao -> USUARIOS.CD_USUARIO' AS relationship_name,
    COUNT_BIG(*) AS child_rows,
    SUM(CASE WHEN C.Cd_UsuLiberacao IS NULL THEN 1 ELSE 0 END) AS null_child_rows,
    SUM(CASE WHEN C.Cd_UsuLiberacao IS NOT NULL AND NOT EXISTS
        (SELECT 1 FROM dbo.USUARIOS P WHERE P.CD_USUARIO=C.Cd_UsuLiberacao)
        THEN 1 ELSE 0 END) AS orphan_nonnull_rows
FROM dbo.TransFinan C;
GO
