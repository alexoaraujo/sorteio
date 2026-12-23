-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 4B1B38D525E74FAFF2A665EB30E6EC6BD0EF73227AB479768FC2268C45C8A55C
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_AtualizaVendidas ON CartelasVendidas
FOR INSERT
AS
/* Falta validar caso a quantidade a ser comprada ultrapasse a qt. ainda disponível */
Declare @Chave int
Declare @Cd_Jogador int
Declare @NumFinal int
Declare @Qt int
Declare @Fl_VendaAntecipada int
Select @Chave = Chave, @Cd_Jogador = UltimoJogador, @Qt = UltimaQtVendida, @Fl_VendaAntecipada = Fl_VendaAntecipada From Inserted

	Select Top 1 @NumFinal = UltimaCartela From CartelasVendidas Where Chave < @Chave Order BY Chave Desc
	If @NumFinal is Null
	   Select @NumFinal = 0

	If @NumFinal + @Qt > 24000
	   Select @NumFinal = @Qt - (24000 - @NumFinal)
	Else
	   Select @NumFinal = @NumFinal + @Qt


Declare @ID_Rodada int
Select Top 1 @ID_Rodada = ID_Rodada From Rodadas Order By ID_Rodada Desc

Declare @NumInicial int
Select @NumInicial = (@NumFinal - @Qt) + 1

If @NumInicial < 1
   Begin
	Select @NumInicial = 24000 - (@Qt - @NumFinal ) + 1
	UPDATE Cartelas
	SET Cd_Jogador = @Cd_Jogador
	WHERE (Cd_Cartela >= @NumInicial and Cd_Cartela <= 24000) or (Cd_Cartela >= 1 and Cd_Cartela <= @NumFinal)
   End
else
   Begin
	UPDATE Cartelas
	SET Cd_Jogador = @Cd_Jogador
	WHERE Cd_Cartela >= @NumInicial and Cd_Cartela <= @NumFinal
   End

UPDATE CartelasVendidas SET UltimaCartela = @NumFinal Where Chave = @Chave

INSERT INTO Rodada_Jogadores (ID_Rodada, Cd_Jogador, Qt_Cartela, CartIni, CartFim)
VALUES (@ID_Rodada, @Cd_Jogador, @Qt, @NumInicial, @NumFinal)

Declare @Qt_Jogadores int
Select @Qt_Jogadores = Count(Distinct Cd_Jogador) From Cartelas Where Not Cd_Jogador is Null

UPDATE Rodadas
SET Qt_Jogadores = @Qt_Jogadores,
        Qt_Cartelas = Qt_Cartelas + @Qt,
        CartInicial = Case CartInicial When 0 Then @NumInicial Else CartInicial End,
        CartFinal = @NumFinal
WHERE ID_Rodada = @ID_Rodada
/* Retira da qt. de creditos do jogador a qt. de cartelas consumidas */

if @Fl_VendaAntecipada = 0
	begin --  Só irá diminuir os créditos caso não seja venda antecipada, pois neste caso já foi descontado, alterado em 23/01/2003 por Lucilene
	UPDATE Jogador SET Creditos = Creditos - @Qt WHERE Cd_Jogador = @Cd_Jogador
	/* A qt. min de cartelas da rodada deverá ser alterada depois, por enqto será sempre 1 */
	INSERT INTO ContaCorrente (Cd_Jogador, Dt_Movimento, Cd_TipoMovimento, Descricao, Qt_Cartela, TipoMovimento, ID_Rodada, Qt_CartelaMinRodada)
	VALUES (@Cd_Jogador, GetDate(), 11, 'Consumo de Cartela', @Qt * -1, 'D', @ID_Rodada, 1)
	end
GO
