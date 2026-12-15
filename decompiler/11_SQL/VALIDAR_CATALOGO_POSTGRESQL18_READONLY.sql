/*
  VALIDAR_CATALOGO_POSTGRESQL18_READONLY.sql
  SORTEIO / dbBingo — validação do schema importado.

  Todas as consultas são de catálogo. A transação é explicitamente READ ONLY.
  Não lê linhas de negócio nem cria/altera objetos.
*/

BEGIN TRANSACTION READ ONLY;

-- 1. Identidade e modo da transação.
SELECT
    current_database() AS database_name,
    current_setting('server_version') AS server_version,
    current_setting('transaction_read_only') AS transaction_read_only;

-- 2. Inventário de schemas, tabelas e colunas.
SELECT
    n.nspname AS schema_name,
    count(DISTINCT c.oid) FILTER (WHERE c.relkind = 'r') AS base_tables,
    count(DISTINCT (c.oid, a.attnum)) FILTER (
        WHERE c.relkind = 'r' AND a.attnum > 0 AND NOT a.attisdropped
    ) AS columns
FROM pg_namespace n
LEFT JOIN pg_class c
    ON c.relnamespace = n.oid
LEFT JOIN pg_attribute a
    ON a.attrelid = c.oid
WHERE n.nspname = 'dbo'
GROUP BY n.nspname;

-- 3. Constraints no schema dbo.
SELECT
    CASE con.contype
        WHEN 'p' THEN 'PRIMARY KEY'
        WHEN 'f' THEN 'FOREIGN KEY'
        WHEN 'u' THEN 'UNIQUE'
        WHEN 'c' THEN 'CHECK'
        ELSE con.contype::text
    END AS constraint_type,
    count(*) AS quantity
FROM pg_constraint con
JOIN pg_class t
    ON t.oid = con.conrelid
JOIN pg_namespace n
    ON n.oid = t.relnamespace
WHERE n.nspname = 'dbo'
GROUP BY con.contype
ORDER BY con.contype;

-- 4. Índices, unicidade e PKs baseados em índices.
SELECT
    count(*) AS indexes_total,
    count(*) FILTER (WHERE i.indisunique) AS unique_indexes,
    count(*) FILTER (WHERE i.indisprimary) AS primary_indexes
FROM pg_index i
JOIN pg_class t
    ON t.oid = i.indrelid
JOIN pg_namespace n
    ON n.oid = t.relnamespace
WHERE n.nspname = 'dbo';

-- 5. Colunas das tabelas prioritárias e das relações recuperadas.
SELECT
    table_name,
    ordinal_position,
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'dbo'
  AND table_name IN (
      'BolasRodada',
      'Rodadas',
      'JOGADOR',
      'TransFinan',
      'GanhadoresRodada',
      'CadFranquia',
      'Rodadas_Pausadas',
      'USUARIOS',
      'Rodada_Jogadas',
      'CadJogada',
      'Programacao',
      'DescTipoRodada',
      'DescSituacaoProgramacao',
      'Rodada_EmailGanhador'
  )
ORDER BY table_name, ordinal_position;

-- 6. Definições completas dos índices que eventualmente existirem.
SELECT
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'dbo'
ORDER BY tablename, indexname;

COMMIT;
