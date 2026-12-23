-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 07FC152EF787ABF81B44BC25132FD7CD18A2CAF54CE4984304A684C5CD1CBF2D
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_JogadorPremioLiquido ON dbo.JOGADOR
FOR UPDATE
AS

Declare @Fl_AcrescentaSaldoLiquido as tinyint
Select @Fl_AcrescentaSaldoLiquido = 0


If @Fl_AcrescentaSaldoLiquido = -1
BEGIN
Declare @Cd_Jogador int
Declare @Vl int, @Vl_Anterior int, @Vl_Atual int
Select @Vl_Anterior = Premios From Deleted
Select @Vl_Atual = Premios, @Cd_Jogador = Cd_Jogador From Inserted

If @Vl_Anterior is Null
   Select @Vl_Anterior = 0

If @Vl_Anterior < @Vl_Atual
   /* Significa que ganhou premio */
   Begin
	Select @Vl= @Vl_Atual - @Vl_Anterior

	UPDATE Jogador SET PremioLiquido = PremioLiquido + @Vl Where Cd_Jogador = @Cd_Jogador
   End
END
GO
