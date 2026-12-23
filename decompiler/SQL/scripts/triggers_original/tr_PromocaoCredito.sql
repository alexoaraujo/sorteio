-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: B9FC9D024947492BD99447891C5396D0550D5DE676FB3A2C80A69F49DF7A5F1E
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_PromocaoCredito ON [dbo].[PromocaoJogadores]
FOR UPDATE
AS

Declare @Fl_EmailEnviado smallint, @Fl_Creditou as smallint, @Dt_Credito as datetime, @Qt_Cartela int, @Cd_Jogador as int, @ID_Promocao int
Select @Fl_EmailEnviado = Fl_EmailEnviado, @Fl_Creditou = Fl_Creditou, @Dt_Credito = Dt_Credito, @Qt_Cartela = Qt_Cartela, @Cd_Jogador = Cd_Jogador, @ID_Promocao = ID_Promocao
From INSERTED

Declare @Obs varchar(255)
Select @Obs = 'Crédito da Promoção: ' + Convert(varchar, @ID_Promocao)

If @Fl_EmailEnviado = -1 and @Dt_Credito is Not Null and @Fl_Creditou = 0
	begin
	execute sp_Creditos @Cd_Jogador, @Qt_Cartela, Null, 2, @Obs, '0000'
	UPDATE PromocaoJogadores SET Fl_Creditou = -1 WHERE ID_Promocao = @ID_Promocao and Cd_Jogador = @Cd_Jogador
	end
GO
