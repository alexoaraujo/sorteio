-- Read-only extraction from dbBingo_Origem_2004; only execute in a disposable dbBingo test copy.
-- Never execute this script against dbBingo_Origem_2004.
USE dbBingo;
GO
-- tr_CartelasAUX on dbo.Rodadas; source SHA256 EF327254DF8DC3E184D004FA2176DF907BEC6410E765290DCF6964B11BA3BD63
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_CartelasAUX ON dbo.Rodadas
FOR UPDATE
AS
Declare @Status int, @StatusOld int
Select @StatusOld = StatusRodada From Deleted
Select @Status = StatusRodada From Inserted
If @Status = 255 and @StatusOld < 255
   Begin
	Delete From CartelasAux
	Insert into CartelasAux Select * From Cartelas Where RTrim(LTrim(Convert(varchar, Cd_Jogador))) <> ''
   End
GO
-- tr_CompraMeta on dbo.Rodadas; source SHA256 8A3C9BEB213D02ADFAAE10E0A82234F5BE9E393A434E52531F83488C2344ADE9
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
-- tr_NovaRodada on dbo.Rodadas; source SHA256 408BB03EF28B00E876B5FAA7DB45CB499EAAB384D0D2C1E192A0356D85488CDA
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_NovaRodada ON dbo.Rodadas
FOR INSERT
AS

UPDATE Cartelas
SET Qt_BolasTotal = 0, Qt_BolasLinha1 = 0, Qt_BolasLinha2 = 0, Qt_BolasLinha3 = 0, Qt_BolasLinhaProvavel = 0, Qt_LinhasFechadas = 0, Sorteado = 0, Cd_Jogador = Null
WHERE Not Cd_Jogador is Null
/* WHERE '' + RTrim(LTrim(Convert(varchar, Cd_Jogador))) <> ''  Not Cd_Jogador is Null  > foi modificado pois comparaçao com Not degrada performance */

Declare @Vl_TopBola money
Select @Vl_TopBola = Vl_SuperBingo From Rodada_Config


Declare @ID_Rodada int, @Dt_Sorteio datetime
Select @Id_Rodada =ID_Rodada, @Dt_Sorteio = Dt_IniSorteio From Inserted

Declare @ID_Programacao int
Select @ID_Programacao = ID_Programacao From Programacao  Where Data = @Dt_Sorteio

UPDATE Rodadas SET Vl_SuperBingo = @Vl_TopBola, ID_Programacao = @ID_Programacao
Where ID_Rodada = @ID_Rodada
GO
-- tr_Qt_BolasTotal on dbo.Cartelas; source SHA256 A1B99ED6D76B4334A751045E1B8FC65DBDC3E548C7046A155D9E0EE9A080295D
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_Qt_BolasTotal ON [dbo].[Cartelas]
FOR UPDATE
AS

If update(Qt_BolasLinha1) or update(Qt_BolasLinha2) or update(Qt_BolasLinha3)
Begin
	UPDATE Cartelas SET Qt_BolasTotal = Qt_BolasLinha1 + Qt_BolasLinha2 + Qt_BolasLinha3
	WHERE Not Cd_Jogador is Null
End
GO
