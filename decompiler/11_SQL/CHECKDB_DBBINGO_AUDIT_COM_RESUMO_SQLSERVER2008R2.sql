/*
SORTEIO — DBCC CHECKDB COM RESUMO COMPLETO
SQL Server 2008 R2

Executar na cópia de trabalho dbBingo_AUDIT.
Não usa NO_INFOMSGS para que o SQL Server mostre as mensagens-resumo.
Não executa REPAIR_* nem modifica objetos de usuário.
*/

USE [master];
GO

IF DB_ID(N'dbBingo_AUDIT') IS NULL
BEGIN
    RAISERROR('dbBingo_AUDIT não está anexado nesta instância.',16,1);
    RETURN;
END;
GO

DBCC CHECKDB (N'dbBingo_AUDIT') WITH ALL_ERRORMSGS;
GO
