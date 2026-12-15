/*
SORTEIO — ATTACH DA CÓPIA DE TRABALHO dbBingo_AUDIT
SQL Server 2008 R2. NÃO apontar para os arquivos originais.

Antes:
- Copiar MDF e LDF para C:\SORTEIO_AUDIT\WORK\
- Conferir os SHA-256 das cópias contra EVIDENCIA_MDF_LDF_DBBINGO_PAR_20261215.md
- Ajustar os caminhos físicos abaixo se necessário.

A anexação/recuperação pode escrever nos arquivos anexados; por isso somente WORK.
*/
USE [master];
GO

IF DB_ID(N'dbBingo_AUDIT') IS NOT NULL
BEGIN
    RAISERROR('dbBingo_AUDIT já existe. Verifique antes de prosseguir.', 16, 1);
    RETURN;
END;
GO

CREATE DATABASE [dbBingo_AUDIT]
ON
(
    FILENAME = N'C:\SORTEIO_AUDIT\WORK\dbBingo_AUDIT.mdf'
),
(
    FILENAME = N'C:\SORTEIO_AUDIT\WORK\dbBingo_AUDIT_log.ldf'
)
FOR ATTACH;
GO

SELECT
    DB_NAME(database_id) AS database_name,
    file_id,
    name AS logical_file_name,
    type_desc,
    physical_name,
    state_desc,
    size AS size_pages_8KB
FROM sys.master_files
WHERE database_id = DB_ID(N'dbBingo_AUDIT')
ORDER BY file_id;
GO

SELECT
    @@SERVERNAME AS server_name,
    @@VERSION AS sql_server_version,
    name,
    state_desc,
    user_access_desc,
    is_read_only
FROM sys.databases
WHERE name = N'dbBingo_AUDIT';
GO
