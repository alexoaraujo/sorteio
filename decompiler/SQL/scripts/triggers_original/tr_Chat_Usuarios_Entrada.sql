-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: E50CEF0755925C80C855C10ABC1BFEC25730F0113751B924FF454C6D28C3E1C5
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_Chat_Usuarios_Entrada ON dbo.Chat_Usuarios
FOR INSERT
AS
Declare @Cd_Sala int, @Origem varchar(30), @IP varchar(50), @Cd_Franquia int
Select @Cd_Sala = Cd_Sala, @Origem = Apelido, @IP = IP, @Cd_Franquia = Cd_Franquia From INSERTED
Declare @Cd_Acao tinyint
Select @Cd_Acao = Cd_Acao From Chat_Acao Where TipoAcao = 0 /* entra na sala */
UPDATE Chat_Salas SET Qt_Usu = Qt_Usu + 1 Where Cd_Sala = @Cd_Sala
INSERT INTO Chat_Msg (Cd_Sala, Dt_Envio, Origem, Cd_Acao, Destino, IP, Cd_Franquia)
VALUES (@Cd_Sala, getdate(), @Origem, @Cd_Acao, 'Todos', @IP, @Cd_Franquia)
GO
