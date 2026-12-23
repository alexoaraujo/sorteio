-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 3031F44758FC3C331023D353487FA669F448EAB1DB3074C02448BC87BFF8A1CC
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_EmailAlterado ON [dbo].[JOGADOR]
FOR UPDATE
AS

Declare @Cd_Jogador int, @EmailAnt varchar(50), @Email varchar(50)
Select @EmailAnt = Email From DELETED
Select @Cd_Jogador = Cd_Jogador, @Email = Email From INSERTED

If @EmailAnt <> @Email
	INSERT INTO Jogador_EmailAlterado (Cd_Jogador, EmailAnterior, EmailNovo)
	VALUES (@Cd_Jogador, @EmailAnt, @Email)
GO
