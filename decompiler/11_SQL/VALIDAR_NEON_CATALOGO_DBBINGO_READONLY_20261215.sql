/*
SORTEIO — RECONCILIAÇÃO READ-ONLY DO CATÁLOGO NEON dbBingo
PostgreSQL 18 — executar no database dbbingo, schema dbo.
Nenhuma alteração de dados ou schema.
*/

BEGIN TRANSACTION READ ONLY;

SELECT current_database() AS database_name,
       current_setting('server_version') AS server_version,
       current_setting('transaction_read_only') AS transaction_read_only;

-- Inventário e assinatura canônica de tabelas/colunas.
SELECT
    count(DISTINCT t.oid) FILTER (WHERE t.relkind='r') AS tables,
    count(*) FILTER (WHERE t.relkind='r' AND a.attnum>0 AND NOT a.attisdropped) AS columns
FROM pg_namespace n
JOIN pg_class t ON t.relnamespace=n.oid
LEFT JOIN pg_attribute a ON a.attrelid=t.oid
WHERE n.nspname='dbo';

SELECT
    count(*) AS columns,
    md5(string_agg(
        c.table_name || E'\t' ||
        c.ordinal_position::text || E'\t' ||
        c.column_name || E'\t' ||
        format_type(a.atttypid,a.atttypmod) || E'\t' ||
        c.is_nullable,
        E'\n'
        ORDER BY c.table_name COLLATE "C", c.ordinal_position
    )) AS schema_signature,
    md5(string_agg(
        c.table_name || E'\t' ||
        c.ordinal_position::text || E'\t' ||
        c.column_name || E'\t' ||
        format_type(a.atttypid,a.atttypmod) || E'\t' ||
        c.is_nullable,
        E'\n'
        ORDER BY c.table_name COLLATE "C", c.ordinal_position
    )) = 'ccdddc2dd0b975bc302b8b76c25e7aa8' AS matches_sqlserver_catalog
FROM information_schema.columns c
JOIN pg_namespace n ON n.nspname=c.table_schema
JOIN pg_class t ON t.relnamespace=n.oid AND t.relname=c.table_name AND t.relkind='r'
JOIN pg_attribute a ON a.attrelid=t.oid AND a.attname=c.column_name AND a.attnum=c.ordinal_position
WHERE c.table_schema='dbo';

-- Constraints: NOT NULL aparece como contype n no PostgreSQL 18.
SELECT
    CASE con.contype
      WHEN 'p' THEN 'PRIMARY KEY'
      WHEN 'f' THEN 'FOREIGN KEY'
      WHEN 'u' THEN 'UNIQUE'
      WHEN 'c' THEN 'CHECK'
      WHEN 'n' THEN 'NOT NULL'
      ELSE con.contype::text
    END AS constraint_type,
    count(*) AS quantity
FROM pg_constraint con
JOIN pg_class t ON t.oid=con.conrelid
JOIN pg_namespace n ON n.oid=t.relnamespace
WHERE n.nspname='dbo'
GROUP BY con.contype
ORDER BY con.contype;

-- Índices e colunas identity.
SELECT
    count(*) AS indexes_total,
    count(*) FILTER (WHERE i.indisprimary) AS primary_indexes,
    count(*) FILTER (WHERE i.indisunique) AS unique_indexes
FROM pg_index i
JOIN pg_class t ON t.oid=i.indrelid
JOIN pg_namespace n ON n.oid=t.relnamespace
WHERE n.nspname='dbo';

SELECT count(*) AS identity_columns
FROM information_schema.columns
WHERE table_schema='dbo' AND is_identity='YES';

SELECT count(*) AS sequences
FROM pg_class c
JOIN pg_namespace n ON n.oid=c.relnamespace
WHERE n.nspname='dbo' AND c.relkind='S';

-- Verificação de CHECKs usados para emular tipos SQL Server.
SELECT
    count(*) FILTER (
      WHERE pg_get_constraintdef(con.oid,true) LIKE '%>= 0 AND %<= 255%'
    ) AS tinyint_range_checks,
    count(*) FILTER (
      WHERE pg_get_constraintdef(con.oid,true) LIKE '%-922337203685477.5808%'
    ) AS money_range_checks,
    count(*) AS check_constraints_total
FROM pg_constraint con
JOIN pg_class t ON t.oid=con.conrelid
JOIN pg_namespace n ON n.oid=t.relnamespace
WHERE n.nspname='dbo' AND con.contype='c';

-- Contratos das quatro tabelas prioritárias.
SELECT
    t.relname AS table_name,
    a.attnum AS ordinal_position,
    a.attname AS column_name,
    format_type(a.atttypid,a.atttypmod) AS data_type,
    NOT a.attnotnull AS is_nullable,
    pg_get_expr(ad.adbin,ad.adrelid) AS column_default,
    a.attidentity AS identity_kind,
    a.attgenerated AS generated_kind
FROM pg_class t
JOIN pg_namespace n ON n.oid=t.relnamespace
JOIN pg_attribute a ON a.attrelid=t.oid
LEFT JOIN pg_attrdef ad ON ad.adrelid=t.oid AND ad.adnum=a.attnum
WHERE n.nspname='dbo'
  AND t.relname IN ('BolasRodada','Rodadas','JOGADOR','TransFinan')
  AND t.relkind='r'
  AND a.attnum>0
  AND NOT a.attisdropped
ORDER BY t.relname,a.attnum;

SELECT
    t.relname AS table_name,
    con.conname AS constraint_name,
    con.contype AS constraint_type,
    pg_get_constraintdef(con.oid,true) AS definition
FROM pg_constraint con
JOIN pg_class t ON t.oid=con.conrelid
JOIN pg_namespace n ON n.oid=t.relnamespace
WHERE n.nspname='dbo'
  AND t.relname IN ('BolasRodada','Rodadas','JOGADOR','TransFinan')
ORDER BY t.relname,con.contype,con.conname;

COMMIT;
