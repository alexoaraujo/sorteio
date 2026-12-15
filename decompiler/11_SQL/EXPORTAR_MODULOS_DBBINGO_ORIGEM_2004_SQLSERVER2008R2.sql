/*
  Exporta corpos de módulos SQL em chunks Base64 UTF-16LE.
  SQL Server 2008 R2; somente leitura (sys.objects/sys.schemas/sys.sql_modules).
  Executar sqlcmd com -y 0 -w 65535 para impedir truncamento e quebra.
*/
SET NOCOUNT ON;
DECLARE @ChunkChars int;
SET @ChunkChars = 2000;

;WITH module_source AS
(
    SELECT o.object_id, s.name AS schema_name, o.name AS object_name,
           o.type, o.type_desc, m.definition,
           CONVERT(int, DATALENGTH(m.definition) / 2) AS definition_chars,
           CONVERT(int, ((DATALENGTH(m.definition) / 2) + @ChunkChars - 1) / @ChunkChars) AS chunk_count
    FROM sys.objects AS o
    INNER JOIN sys.schemas AS s ON s.schema_id = o.schema_id
    INNER JOIN sys.sql_modules AS m ON m.object_id = o.object_id
    WHERE o.is_ms_shipped = 0 AND m.definition IS NOT NULL
),
chunk_numbers AS
(
    SELECT 1 AS chunk_index
    UNION ALL
    SELECT chunk_index + 1
    FROM chunk_numbers
    WHERE chunk_index < (SELECT MAX(chunk_count) FROM module_source)
),
chunks AS
(
    SELECT m.object_id, m.schema_name, m.object_name, m.type, m.type_desc,
           m.definition_chars, m.chunk_count, n.chunk_index,
           SUBSTRING(m.definition, ((n.chunk_index - 1) * @ChunkChars) + 1, @ChunkChars) AS chunk_text
    FROM module_source AS m
    INNER JOIN chunk_numbers AS n ON n.chunk_index <= m.chunk_count
)
SELECT c.object_id, c.schema_name, c.object_name, c.type, c.type_desc,
       c.definition_chars, c.chunk_index, c.chunk_count,
       CONVERT(int, DATALENGTH(c.chunk_text) / 2) AS chunk_chars,
       CONVERT(varchar(40), HASHBYTES('SHA1', CONVERT(varbinary(8000), c.chunk_text)), 2) AS chunk_sha1,
       (SELECT CONVERT(varbinary(max), c.chunk_text) FOR XML PATH(''), BINARY BASE64) AS chunk_base64
FROM chunks AS c
ORDER BY c.schema_name, c.object_name, c.chunk_index
OPTION (MAXRECURSION 0);
