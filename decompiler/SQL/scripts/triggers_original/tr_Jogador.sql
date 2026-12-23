-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 716159CBB92E16A7FAA692F48A1A17B2407A8628DE84D991A0DCF1E3232AB85C
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_Jogador ON dbo.JOGADOR
FOR UPDATE
AS
Declare @Cd_Jogador int
Declare @Qt int
Declare @Qt_Anterior int
Declare @Qt_Atual int
Select @Qt_Anterior = Creditos From Deleted
Select @Qt_Atual = Creditos, @Cd_Jogador = Cd_Jogador From Inserted
If @Qt_Anterior is Null
   Select @Qt_Anterior = 0
If @Qt_Anterior < @Qt_Atual
   /* Significa que adquiriu mais cartelas */
   Begin
	Select @Qt = @Qt_Atual - @Qt_Anterior
/*
	INSERT INTO ContaCorrente (Cd_Jogador, Dt_Movimento, Descricao, Qt_Cartela, TipoMovimento, ID_Rodada, Qt_CartelaMinRodada)
	VALUES (@Cd_Jogador, GetDate(), 'Compra de Cartelas', @Qt, 'C', Null, Null)
*/
   End
GO
