/*
  INSPECIONAR_DB_BINGO_READONLY.sql
  Revisão 2026-12-13 — somente SELECTs; não cria nem altera objetos/dados.

  Executar no contexto do banco recuperado (por exemplo, dbBingo), sempre
  sobre uma cópia isolada do MDF/backup. Não executar em produção.

  O dbBingo.sql anexado cria Projeto_Auditoria e não contém procedures.
  Este script consulta o catálogo do banco efetivamente anexado.
*/
SET NOCOUNT ON;
GO

-- 1. Identidade, estado e arquivos do banco atual.
SELECT
    DB_NAME() AS database_name,
    d.state_desc,
    d.compatibility_level,
    d.recovery_model_desc,
    d.is_read_only,
    d.is_encrypted
FROM sys.databases AS d
WHERE d.database_id = DB_ID();

SELECT
    file_id,
    name AS logical_file_name,
    type_desc,
    physical_name,
    CAST(size * 8.0 / 1024 AS decimal(18,2)) AS size_mb
FROM sys.database_files
ORDER BY file_id;
GO

-- 2. Definições de procedures e outros módulos relevantes.
-- definition NULL pode indicar módulo criptografado ou falta de VIEW DEFINITION.
SELECT
    s.name AS schema_name,
    o.name AS object_name,
    o.type_desc,
    OBJECTPROPERTYEX(o.object_id, 'IsEncrypted') AS is_encrypted,
    m.uses_ansi_nulls,
    m.uses_quoted_identifier,
    m.is_schema_bound,
    m.definition
FROM sys.objects AS o
JOIN sys.schemas AS s
    ON s.schema_id = o.schema_id
LEFT JOIN sys.sql_modules AS m
    ON m.object_id = o.object_id
WHERE o.type IN ('P','PC','FN','IF','TF','TR','V')
  AND (
       o.name IN (
           'sp_SORTEIO',
           'sp_BolaSorteada',
           'sp_FinalizaRodada',
           'sp_NovaRodada',
           'sp_InterrompeRodada',
           'sp_AtuStatusRodada'
       )
       OR m.definition LIKE '%BolasRodada%'
       OR m.definition LIKE '%GanhadoresRodada%'
       OR m.definition LIKE '%Fl_Cancelar%'
       OR m.definition LIKE '%Fl_Cancelada%'
  )
ORDER BY s.name, o.name;
GO

-- 3. Parâmetros dos procedimentos relevantes.
SELECT
    s.name AS schema_name,
    o.name AS object_name,
    p.parameter_id,
    p.name AS parameter_name,
    TYPE_NAME(p.user_type_id) AS type_name,
    p.max_length,
    p.precision,
    p.scale,
    p.is_output,
    p.has_default_value,
    p.default_value
FROM sys.parameters AS p
JOIN sys.objects AS o
    ON o.object_id = p.object_id
JOIN sys.schemas AS s
    ON s.schema_id = o.schema_id
WHERE o.name IN ('sp_SORTEIO','sp_BolaSorteada','sp_FinalizaRodada')
ORDER BY s.name, o.name, p.parameter_id;
GO

-- 4. Colunas, identidade e defaults das tabelas de interesse.
SELECT
    s.name AS schema_name,
    t.name AS table_name,
    c.column_id,
    c.name AS column_name,
    ty.name AS type_name,
    c.max_length,
    c.precision,
    c.scale,
    c.is_nullable,
    c.is_identity,
    c.is_computed,
    dc.definition AS default_definition
FROM sys.tables AS t
JOIN sys.schemas AS s
    ON s.schema_id = t.schema_id
JOIN sys.columns AS c
    ON c.object_id = t.object_id
JOIN sys.types AS ty
    ON ty.user_type_id = c.user_type_id
LEFT JOIN sys.default_constraints AS dc
    ON dc.object_id = c.default_object_id
WHERE t.name IN ('BolasRodada','GanhadoresRodada','Jogador','Rodadas')
ORDER BY s.name, t.name, c.column_id;
GO

-- 5. Índices, chaves primárias/únicas e colunas indexadas.
SELECT
    s.name AS schema_name,
    t.name AS table_name,
    i.name AS index_name,
    i.type_desc,
    i.is_primary_key,
    i.is_unique,
    i.is_disabled,
    ic.key_ordinal,
    c.name AS column_name
FROM sys.tables AS t
JOIN sys.schemas AS s
    ON s.schema_id = t.schema_id
JOIN sys.indexes AS i
    ON i.object_id = t.object_id
LEFT JOIN sys.index_columns AS ic
    ON ic.object_id = i.object_id
   AND ic.index_id = i.index_id
LEFT JOIN sys.columns AS c
    ON c.object_id = ic.object_id
   AND c.column_id = ic.column_id
WHERE t.name IN ('BolasRodada','GanhadoresRodada','Jogador','Rodadas')
ORDER BY s.name, t.name, i.index_id, ic.key_ordinal;
GO

-- 6. Foreign keys, check constraints e triggers nas tabelas relevantes.
SELECT
    fk.name AS foreign_key_name,
    OBJECT_SCHEMA_NAME(fk.parent_object_id) AS parent_schema,
    OBJECT_NAME(fk.parent_object_id) AS parent_table,
    COL_NAME(fkc.parent_object_id, fkc.parent_column_id) AS parent_column,
    OBJECT_SCHEMA_NAME(fk.referenced_object_id) AS referenced_schema,
    OBJECT_NAME(fk.referenced_object_id) AS referenced_table,
    COL_NAME(fkc.referenced_object_id, fkc.referenced_column_id) AS referenced_column
FROM sys.foreign_keys AS fk
JOIN sys.foreign_key_columns AS fkc
    ON fkc.constraint_object_id = fk.object_id
WHERE fk.parent_object_id IN (
    SELECT object_id FROM sys.tables
    WHERE name IN ('BolasRodada','GanhadoresRodada','Jogador','Rodadas')
)
   OR fk.referenced_object_id IN (
    SELECT object_id FROM sys.tables
    WHERE name IN ('BolasRodada','GanhadoresRodada','Jogador','Rodadas')
)
ORDER BY parent_table, foreign_key_name;

SELECT
    OBJECT_SCHEMA_NAME(cc.parent_object_id) AS schema_name,
    OBJECT_NAME(cc.parent_object_id) AS table_name,
    cc.name AS constraint_name,
    cc.definition
FROM sys.check_constraints AS cc
WHERE cc.parent_object_id IN (
    SELECT object_id FROM sys.tables
    WHERE name IN ('BolasRodada','GanhadoresRodada','Jogador','Rodadas')
)
ORDER BY schema_name, table_name, constraint_name;

SELECT
    OBJECT_SCHEMA_NAME(tr.parent_id) AS schema_name,
    OBJECT_NAME(tr.parent_id) AS parent_table,
    tr.name AS trigger_name,
    tr.is_disabled,
    sm.definition
FROM sys.triggers AS tr
LEFT JOIN sys.sql_modules AS sm
    ON sm.object_id = tr.object_id
WHERE tr.parent_id IN (
    SELECT object_id FROM sys.tables
    WHERE name IN ('BolasRodada','GanhadoresRodada','Jogador','Rodadas')
)
ORDER BY schema_name, parent_table, trigger_name;
GO

-- 7. Dependências estáticas em relação às tabelas do fluxo.
-- SQL dinâmico pode não aparecer em sys.sql_expression_dependencies.
SELECT
    OBJECT_SCHEMA_NAME(d.referencing_id) AS referencing_schema,
    OBJECT_NAME(d.referencing_id) AS referencing_object,
    d.referenced_schema_name,
    d.referenced_entity_name,
    d.is_caller_dependent,
    d.is_ambiguous
FROM sys.sql_expression_dependencies AS d
WHERE d.referenced_entity_name IN (
    'BolasRodada','GanhadoresRodada','Jogador','Rodadas'
)
ORDER BY referencing_schema, referencing_object, d.referenced_entity_name;
GO

-- 8. Sinalizadores de transação presentes nos módulos SQL recuperados.
SELECT
    OBJECT_SCHEMA_NAME(o.object_id) AS schema_name,
    o.name AS object_name,
    o.type_desc,
    CASE WHEN UPPER(m.definition) LIKE '%BEGIN TRAN%'
               OR UPPER(m.definition) LIKE '%BEGIN TRANSACTION%'
         THEN 1 ELSE 0 END AS has_begin_transaction,
    CASE WHEN UPPER(m.definition) LIKE '%COMMIT%'
         THEN 1 ELSE 0 END AS has_commit,
    CASE WHEN UPPER(m.definition) LIKE '%ROLLBACK%'
         THEN 1 ELSE 0 END AS has_rollback,
    CASE WHEN UPPER(m.definition) LIKE '%XACT_ABORT%'
         THEN 1 ELSE 0 END AS has_xact_abort,
    m.definition
FROM sys.objects AS o
JOIN sys.sql_modules AS m
    ON m.object_id = o.object_id
WHERE o.type IN ('P','PC','FN','IF','TF','TR')
  AND (
       o.name IN ('sp_SORTEIO','sp_FinalizaRodada','sp_BolaSorteada')
       OR m.definition LIKE '%BolasRodada%'
       OR m.definition LIKE '%GanhadoresRodada%'
  )
ORDER BY schema_name, object_name;
GO
