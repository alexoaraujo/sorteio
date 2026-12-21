/*
  EXTRAIR_CONTRATOS_PROCEDURES_READONLY.sql
  SORTEIO / dbBingo — inventário de catálogo, sem executar procedures.
  Executar somente em cópia isolada/restaurada da base correspondente.
  Não contém INSERT/UPDATE/DELETE/EXEC/ATTACH/ALTER/CREATE.
*/
SET NOCOUNT ON;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
GO

-- 1. Identidade da base e mecanismo.
SELECT
    DB_NAME() AS database_name,
    @@VERSION AS sql_server_version,
    d.compatibility_level,
    d.state_desc,
    d.is_read_only
FROM sys.databases AS d
WHERE d.database_id = DB_ID();
GO

-- 2. Corpos e metadados das procedures de interesse.
SELECT
    s.name AS schema_name,
    p.name AS procedure_name,
    p.object_id,
    OBJECTPROPERTYEX(p.object_id, 'IsEncrypted') AS is_encrypted,
    sm.uses_ansi_nulls,
    sm.uses_quoted_identifier,
    sm.definition
FROM sys.procedures AS p
JOIN sys.schemas AS s ON s.schema_id = p.schema_id
LEFT JOIN sys.sql_modules AS sm ON sm.object_id = p.object_id
WHERE p.name IN (
    'sp_SORTEIO',
    'sp_FinalizaRodada',
    'sp_NovaRodada',
    'sp_InterrompeRodada',
    'sp_RestartaVendaRodada',
    'sp_AtuStatusRodada',
    'sp_AtuTempoRodada',
    'sp_AtuInfoRodada_Config',
    'sp_AtualizaSituacaoProgramacao',
    'sp_CompraCartelas',
    'sp_EfetivaCompraCartelas',
    'sp_Creditos'
)
ORDER BY s.name, p.name;
GO

-- 3. Parâmetros, tipos físicos, direção, tamanho, precisão e escala.
SELECT
    s.name AS schema_name,
    p.name AS procedure_name,
    prm.parameter_id,
    prm.name AS parameter_name,
    ty.name AS sql_type,
    prm.max_length,
    prm.precision,
    prm.scale,
    prm.is_output,
    prm.is_readonly,
    prm.has_default_value,
    prm.default_value
FROM sys.procedures AS p
JOIN sys.schemas AS s ON s.schema_id = p.schema_id
JOIN sys.parameters AS prm ON prm.object_id = p.object_id
JOIN sys.types AS ty ON ty.user_type_id = prm.user_type_id
WHERE p.name IN (
    'sp_SORTEIO',
    'sp_FinalizaRodada',
    'sp_NovaRodada',
    'sp_InterrompeRodada',
    'sp_RestartaVendaRodada',
    'sp_AtuStatusRodada',
    'sp_AtuTempoRodada',
    'sp_AtuInfoRodada_Config',
    'sp_AtualizaSituacaoProgramacao',
    'sp_CompraCartelas',
    'sp_EfetivaCompraCartelas',
    'sp_Creditos'
)
ORDER BY s.name, p.name, prm.parameter_id;
GO

-- 4. Colunas das tabelas operacionais relacionadas ao fluxo.
SELECT
    s.name AS schema_name,
    t.name AS table_name,
    c.column_id,
    c.name AS column_name,
    ty.name AS sql_type,
    c.max_length,
    c.precision,
    c.scale,
    c.is_nullable,
    c.is_identity,
    c.is_computed,
    dc.definition AS default_definition
FROM sys.tables AS t
JOIN sys.schemas AS s ON s.schema_id = t.schema_id
JOIN sys.columns AS c ON c.object_id = t.object_id
JOIN sys.types AS ty ON ty.user_type_id = c.user_type_id
LEFT JOIN sys.default_constraints AS dc
    ON dc.parent_object_id = c.object_id
   AND dc.parent_column_id = c.column_id
WHERE t.name IN (
    'Rodadas', 'Rodada_Config', 'BolasRodada', 'GanhadoresRodada',
    'Rodada_Jogadas', 'Cartelas', 'CadJogada', 'Rodadas_Pausadas',
    'Programacao', 'PreVenda', 'PreVenda_Config'
)
ORDER BY s.name, t.name, c.column_id;
GO

-- 5. Índices, chaves e constraints das mesmas tabelas.
SELECT
    s.name AS schema_name,
    t.name AS table_name,
    i.name AS index_name,
    i.type_desc,
    i.is_primary_key,
    i.is_unique,
    i.is_disabled,
    ic.key_ordinal,
    ic.is_included_column,
    c.name AS column_name
FROM sys.tables AS t
JOIN sys.schemas AS s ON s.schema_id = t.schema_id
JOIN sys.indexes AS i ON i.object_id = t.object_id
LEFT JOIN sys.index_columns AS ic
    ON ic.object_id = i.object_id AND ic.index_id = i.index_id
LEFT JOIN sys.columns AS c
    ON c.object_id = ic.object_id AND c.column_id = ic.column_id
WHERE t.name IN (
    'Rodadas', 'Rodada_Config', 'BolasRodada', 'GanhadoresRodada',
    'Rodada_Jogadas', 'Cartelas', 'CadJogada', 'Rodadas_Pausadas',
    'Programacao', 'PreVenda', 'PreVenda_Config'
)
  AND i.index_id > 0
ORDER BY s.name, t.name, i.index_id, ic.key_ordinal;
GO

SELECT
    s.name AS schema_name,
    t.name AS table_name,
    fk.name AS foreign_key_name,
    COL_NAME(fkc.parent_object_id, fkc.parent_column_id) AS column_name,
    OBJECT_SCHEMA_NAME(fk.referenced_object_id) AS referenced_schema,
    OBJECT_NAME(fk.referenced_object_id) AS referenced_table,
    COL_NAME(fkc.referenced_object_id, fkc.referenced_column_id) AS referenced_column,
    fk.delete_referential_action_desc,
    fk.update_referential_action_desc,
    fk.is_disabled,
    fk.is_not_trusted
FROM sys.foreign_keys AS fk
JOIN sys.foreign_key_columns AS fkc
    ON fkc.constraint_object_id = fk.object_id
JOIN sys.tables AS t ON t.object_id = fk.parent_object_id
JOIN sys.schemas AS s ON s.schema_id = t.schema_id
WHERE t.name IN (
    'Rodadas', 'Rodada_Config', 'BolasRodada', 'GanhadoresRodada',
    'Rodada_Jogadas', 'Cartelas', 'CadJogada', 'Rodadas_Pausadas',
    'Programacao', 'PreVenda', 'PreVenda_Config'
)
ORDER BY s.name, t.name, fk.name, fkc.constraint_column_id;
GO

-- 6. Triggers das tabelas relevantes.
SELECT
    s.name AS schema_name,
    t.name AS table_name,
    tr.name AS trigger_name,
    tr.is_disabled,
    tr.is_instead_of_trigger,
    sm.definition
FROM sys.triggers AS tr
JOIN sys.tables AS t ON t.object_id = tr.parent_id
JOIN sys.schemas AS s ON s.schema_id = t.schema_id
LEFT JOIN sys.sql_modules AS sm ON sm.object_id = tr.object_id
WHERE t.name IN (
    'Rodadas', 'Rodada_Config', 'BolasRodada', 'GanhadoresRodada',
    'Rodada_Jogadas', 'Cartelas', 'CadJogada', 'Rodadas_Pausadas',
    'Programacao', 'PreVenda', 'PreVenda_Config'
)
ORDER BY s.name, t.name, tr.name;
GO
