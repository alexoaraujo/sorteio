-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 2C90579418ED64C3C6D582135AB256266CA6C36A54F79B3687A9CF91D37AB524
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_Chat_Usuarios_Saida ON dbo.Chat_Usuarios
FOR DELETE
AS
Declare @Cd_Sala tinyint, @Origem varchar(30), @IP varchar(50), @Cd_Franquia int
Select @Cd_Sala = Cd_Sala, @Origem = Apelido, @IP = IP, @Cd_Franquia = Cd_Franquia From DELETED
Declare @Cd_Acao int
Select @Cd_Acao = Cd_Acao From Chat_Acao Where TipoAcao = 1 /* sai da sala */
UPDATE Chat_Salas SET Qt_Usu = Qt_Usu - 1 Where Cd_Sala = @Cd_Sala
INSERT INTO Chat_Msg (Cd_Sala, Dt_Envio, Origem, Cd_Acao, Destino, IP, CD_Franquia)
VALUES (@Cd_Sala, getdate(), @Origem, @Cd_Acao, 'Todos', @IP, @Cd_Franquia)
GO
