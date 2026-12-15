/*
  INSPECIONAR_CATALOGO_SQLSERVER_READONLY.sql
  SORTEIO / dbBingo — extração de metadados para reconstrução fiel.

  MODO: somente leitura. O script contém SELECTs e SET NOCOUNT.
  Não cria, altera ou exclui objetos/dados; não executa procedures de negócio.
  Execute somente no contexto de uma CÓPIA isolada/restaurada do banco.
  Não anexar, reparar ou reconstruir log nos arquivos originais.

  Compatibilidade: SQL Server 2008 R2 ou posterior para os catálogos usados.
  Se o MDF de origem for SQL Server 2016, a instância deve ser 2016 ou posterior.
*/

SET NOCOUNT ON;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
GO

-- 1. Identidade do banco e versão do mecanismo.
SELECT
    DB_NAME() AS database_name,
    @@VERSION AS sql_server_version,
    d.compatibility_level,
    d.state_desc,
    d.recovery_model_desc,
    d.is_read_only,
    d.is_encrypted
FROM sys.databases AS d
WHERE d.database_id = DB_ID();
GO

-- 2. Colunas, tipos, nulabilidade, identidade, computação e defaults.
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
    ic.seed_value,
    ic.increment_value,
    dc.name AS default_constraint_name,
    dc.definition AS default_definition
FROM sys.tables AS t
JOIN sys.schemas AS s
    ON s.schema_id = t.schema_id
JOIN sys.columns AS c
    ON c.object_id = t.object_id
JOIN sys.types AS ty
    ON ty.user_type_id = c.user_type_id
LEFT JOIN sys.identity_columns AS ic
    ON ic.object_id = c.object_id
   AND ic.column_id = c.column_id
LEFT JOIN sys.default_constraints AS dc
    ON dc.parent_object_id = c.object_id
   AND dc.parent_column_id = c.column_id
WHERE t.is_ms_shipped = 0
ORDER BY s.name, t.name, c.column_id;
GO

-- 3. PK e UNIQUE constraints com as colunas e ordem.
SELECT
    s.name AS schema_name,
    t.name AS table_name,
    kc.name AS constraint_name,
    kc.type_desc AS constraint_type,
    i.name AS backing_index_name,
    i.type_desc AS index_type,
    i.is_unique,
    ic.key_ordinal,
    c.name AS column_name,
    ic.is_descending_key
FROM sys.key_constraints AS kc
JOIN sys.tables AS t
    ON t.object_id = kc.parent_object_id
JOIN sys.schemas AS s
    ON s.schema_id = t.schema_id
JOIN sys.indexes AS i
    ON i.object_id = kc.parent_object_id
   AND i.index_id = kc.unique_index_id
JOIN sys.index_columns AS ic
    ON ic.object_id = i.object_id
   AND ic.index_id = i.index_id
JOIN sys.columns AS c
    ON c.object_id = ic.object_id
   AND c.column_id = ic.column_id
WHERE t.is_ms_shipped = 0
  AND ic.key_ordinal > 0
ORDER BY s.name, t.name, kc.name, ic.key_ordinal;
GO

-- 4. Todos os índices, incluindo colunas-chave, colunas INCLUDE e filtros.
SELECT
    s.name AS schema_name,
    t.name AS table_name,
    i.name AS index_name,
    i.index_id,
    i.type_desc,
    i.is_primary_key,
    i.is_unique,
    i.is_unique_constraint,
    i.is_disabled,
    i.is_hypothetical,
    i.has_filter,
    i.filter_definition,
    ic.key_ordinal,
    ic.is_included_column,
    ic.is_descending_key,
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
WHERE t.is_ms_shipped = 0
  AND i.index_id > 0
  AND i.is_hypothetical = 0
ORDER BY s.name, t.name, i.index_id, ic.key_ordinal, ic.index_column_id;
GO

-- 5. Todas as FKs, colunas, ações referenciais e estado de confiança.
SELECT
    fk.name AS foreign_key_name,
    ps.name AS parent_schema,
    pt.name AS parent_table,
    pc.name AS parent_column,
    rs.name AS referenced_schema,
    rt.name AS referenced_table,
    rc.name AS referenced_column,
    fkc.constraint_column_id,
    fk.delete_referential_action_desc,
    fk.update_referential_action_desc,
    fk.is_disabled,
    fk.is_not_trusted
FROM sys.foreign_keys AS fk
JOIN sys.foreign_key_columns AS fkc
    ON fkc.constraint_object_id = fk.object_id
JOIN sys.tables AS pt
    ON pt.object_id = fk.parent_object_id
JOIN sys.schemas AS ps
    ON ps.schema_id = pt.schema_id
JOIN sys.columns AS pc
    ON pc.object_id = fkc.parent_object_id
   AND pc.column_id = fkc.parent_column_id
JOIN sys.tables AS rt
    ON rt.object_id = fk.referenced_object_id
JOIN sys.schemas AS rs
    ON rs.schema_id = rt.schema_id
JOIN sys.columns AS rc
    ON rc.object_id = fkc.referenced_object_id
   AND rc.column_id = fkc.referenced_column_id
ORDER BY ps.name, pt.name, fk.name, fkc.constraint_column_id;
GO

-- 6. CHECK constraints e expressão original.
SELECT
    s.name AS schema_name,
    t.name AS table_name,
    cc.name AS constraint_name,
    cc.definition,
    cc.is_disabled,
    cc.is_not_trusted
FROM sys.check_constraints AS cc
JOIN sys.tables AS t
    ON t.object_id = cc.parent_object_id
JOIN sys.schemas AS s
    ON s.schema_id = t.schema_id
WHERE t.is_ms_shipped = 0
ORDER BY s.name, t.name, cc.name;
GO

-- 7. Triggers de tabela e módulos associados.
SELECT
    s.name AS schema_name,
    t.name AS table_name,
    tr.name AS trigger_name,
    tr.is_disabled,
    tr.is_instead_of_trigger,
    sm.definition
FROM sys.triggers AS tr
JOIN sys.tables AS t
    ON t.object_id = tr.parent_id
JOIN sys.schemas AS s
    ON s.schema_id = t.schema_id
LEFT JOIN sys.sql_modules AS sm
    ON sm.object_id = tr.object_id
WHERE tr.parent_class = 1
ORDER BY s.name, t.name, tr.name;
GO

-- 8. Procedures, funções e views de aplicação.
-- definition NULL pode significar módulo criptografado ou falta de VIEW DEFINITION.
SELECT
    s.name AS schema_name,
    o.name AS object_name,
    o.type,
    o.type_desc,
    OBJECTPROPERTYEX(o.object_id, 'IsEncrypted') AS is_encrypted,
    sm.uses_ansi_nulls,
    sm.uses_quoted_identifier,
    sm.is_schema_bound,
    sm.definition
FROM sys.objects AS o
JOIN sys.schemas AS s
    ON s.schema_id = o.schema_id
LEFT JOIN sys.sql_modules AS sm
    ON sm.object_id = o.object_id
WHERE o.is_ms_shipped = 0
  AND o.type IN ('P', 'PC', 'FN', 'IF', 'TF', 'V')
ORDER BY s.name, o.type, o.name;
GO

-- 9. Dependências estáticas entre módulos e entidades.
-- SQL dinâmico pode não aparecer nesta view.
SELECT
    OBJECT_SCHEMA_NAME(d.referencing_id) AS referencing_schema,
    OBJECT_NAME(d.referencing_id) AS referencing_object,
    d.referenced_server_name,
    d.referenced_database_name,
    d.referenced_schema_name,
    d.referenced_entity_name,
    d.referenced_minor_name,
    d.is_caller_dependent,
    d.is_ambiguous
FROM sys.sql_expression_dependencies AS d
WHERE d.referencing_id IS NOT NULL
ORDER BY referencing_schema, referencing_object,
         d.referenced_schema_name, d.referenced_entity_name;
GO

-- 10. Resumo dos objetos de integridade por tabela.
SELECT
    s.name AS schema_name,
    t.name AS table_name,
    SUM(CASE WHEN i.is_primary_key = 1 THEN 1 ELSE 0 END) AS primary_key_indexes,
    SUM(CASE WHEN i.is_unique = 1 AND i.is_primary_key = 0 THEN 1 ELSE 0 END) AS other_unique_indexes,
    SUM(CASE WHEN i.index_id > 0 AND i.is_hypothetical = 0 THEN 1 ELSE 0 END) AS indexes_total,
    (SELECT COUNT(*) FROM sys.foreign_keys fk
     WHERE fk.parent_object_id = t.object_id) AS foreign_keys_out,
    (SELECT COUNT(*) FROM sys.foreign_keys fk
     WHERE fk.referenced_object_id = t.object_id) AS foreign_keys_in,
    (SELECT COUNT(*) FROM sys.check_constraints cc
     WHERE cc.parent_object_id = t.object_id) AS check_constraints,
    (SELECT COUNT(*) FROM sys.triggers tr
     WHERE tr.parent_id = t.object_id) AS triggers_total
FROM sys.tables AS t
JOIN sys.schemas AS s
    ON s.schema_id = t.schema_id
LEFT JOIN sys.indexes AS i
    ON i.object_id = t.object_id
   AND i.index_id > 0
   AND i.is_hypothetical = 0
WHERE t.is_ms_shipped = 0
GROUP BY s.name, t.name, t.object_id
ORDER BY s.name, t.name;
GO
