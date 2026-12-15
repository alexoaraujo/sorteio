/*
SORTEIO — CHECKDB DA CÓPIA dbBingo_AUDIT
Executar somente depois de anexar a cópia de trabalho.
Nenhum REPAIR é executado.
*/
USE [master];
GO

IF DB_ID(N'dbBingo_AUDIT') IS NULL
BEGIN
    RAISERROR('dbBingo_AUDIT não está anexado.', 16, 1);
    RETURN;
END;
GO

DBCC CHECKDB (N'dbBingo_AUDIT') WITH NO_INFOMSGS, ALL_ERRORMSGS;
GO

/*
Somente se CHECKDB terminar sem erros, pode proteger a cópia:
ALTER DATABASE [dbBingo_AUDIT] SET READ_ONLY WITH ROLLBACK IMMEDIATE;
GO
*/
