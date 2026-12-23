-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 9142962A238471BD53DB604807CC6BFAAFC18B372D44139E74FECDF70FCCD8AC
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_BonificaAmigo ON dbo.TransFinan
FOR INSERT, UPDATE
AS


Declare @Fl_Confirmado smallint
Declare @Cd_Jogador int
Declare @Qt_Compra int

Select @Fl_Confirmado = Fl_Confirmado, @Cd_Jogador = Cd_Jogador, @Qt_Compra = Qt_Cartelas From Inserted


If @Fl_Confirmado = -1
	Begin
	Declare @ChaveIndicacao int
	Declare @IndicadoPor int
	Declare @Dt_Expira smalldatetime
	Declare @Dt_Compra smalldatetime
	Select @ChaveIndicacao = Chave, @IndicadoPor = Cd_Amigo, @Dt_Expira = Dt_Expira, @Dt_Compra = Dt_Compra From Indicacao Where Cd_Jogador = @Cd_Jogador

	Declare @Hoje smalldatetime
	Select @Hoje = getDate()

	If Not @IndicadoPor is Null
		begin
		If @Hoje <= @Dt_Expira
			begin
			/* É concedido para quem indicou 20% de cada compra */
			INSERT INTO IndicacaoItem (Cd_Amigo, Cd_Jogador, Dt_Compra, Qt_Cartela, Fl_Concedida)
			VALUES (@IndicadoPor, @Cd_Jogador, @Hoje, @Qt_Compra * 0.2, 0)

			If @Dt_Compra is Null
				UPDATE Indicacao SET Dt_Compra = @Hoje WHERE Chave = @ChaveIndicacao
			end
		end
	End
GO
