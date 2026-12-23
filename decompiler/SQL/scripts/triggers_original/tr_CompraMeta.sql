-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 8A3C9BEB213D02ADFAAE10E0A82234F5BE9E393A434E52531F83488C2344ADE9
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_CompraMeta ON dbo.Rodadas
FOR UPDATE
AS
Declare @ID_Rodada int
Declare @StatusAnt int, @StatusAtu int, @Qt_BolasBingo int,  @Qt_BolaMaxima int
Select @StatusAnt = StatusRodada From Deleted
Select @ID_Rodada = ID_Rodada, @StatusAtu = StatusRodada, @Qt_BolasBingo = Qt_BolasBingo From Inserted
Select  @Qt_BolaMaxima = Qt_BolaMaxima From Rodada_Config
if @StatusAnt = 11 and @StatusAtu <> 254 and @Qt_BolasBingo <= @Qt_BolaMaxima
   Begin /* Saiu o Acumulado  */
	Declare @Vl_Acumulado money
	Select @Vl_Acumulado = Vl_Acumulado From Rodada_Config
	INSERT INTO GanhadoresRodada (ID_Rodada, Cd_Jogada, Cd_Jogador, Cd_Cartela, Vl_Premio)
	Select ID_Rodada, 12, Cd_Jogador, Cd_Cartela, @Vl_Acumulado From GanhadoresRodada
	Where Id_Rodada = @ID_Rodada and Cd_Jogada = 11
	UPDATE Rodada_Config SET Vl_Acumulado = 0
   End
If @StatusAtu = 1 and (@StatusAnt <> @StatusAtu)
	Begin
	Declare @MaxJogador int
	Select @MaxJogador = Count(*) From Jogador Where ExibeInfo = -1
	Declare @QtCompra int
	Select @QtCompra = Convert(int, (RAND() * @MaxJogador) + 3)

	While @QtCompra > 0
		Begin
		execute sp_CompraMeta
		Select @QtCompra = @QtCompra - 1
		End
	End
GO
