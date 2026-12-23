-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 9FB2711B5889AA009BBE2E1126ED1ABFC63E7AD7DAA60E48AC45DFD45BA2273B
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_JogIndicacao ON dbo.JOGADOR
FOR INSERT
AS

Declare @PromocaoValida int
Select @PromocaoValida = 0 /* p/ desabilitar a promoção */

If @PromocaoValida = -1
BEGIN
Declare @QuemIndicou varchar(15)
Declare @Cd_Jogador int, @Cd_Amigo int

Select @QuemIndicou = QuemIndicou, @Cd_Jogador = Cd_Jogador From inserted
Select @Cd_Amigo = Cd_Jogador From Jogador Where Apelido = @QuemIndicou


If Not @Cd_Amigo is Null
	Begin
	Declare @Hoje smalldatetime, @DtExpira smalldatetime
	Declare @Qt_Dias int, @Fl_Ativo int

	Select @Fl_Ativo = Fl_Ativo, @Qt_Dias = Qt_Dias From IndicacaoParam
	Select @Hoje = Convert(datetime, convert(varchar, getDate(), 110))

	If @Fl_Ativo = -1
		Select @DtExpira = DateAdd(day, @Qt_Dias, @Hoje)
	Else
		Select @DtExpira = DateAdd(day, -1, @Hoje) /* P/ colocar como prazo já expirado */


	INSERT INTO Indicacao (Cd_Amigo, Cd_Jogador, Dt_Cadastro, Dt_Expira)
	VALUES (@Cd_Amigo, @Cd_Jogador, @Hoje, @DtExpira)

	End

END
GO
