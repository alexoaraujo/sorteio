-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: D9B13A5119997E0DCE48DEFBF96FA264D8EDB8B73C6B9ECCC98B3939B90610D8
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_SacaPremiacao ON dbo.LogContaPremiacao
FOR INSERT
AS


Declare @Fl_HabilitarBonusIR smallint, @Fl_DescontaIR smallint
Select @Fl_HabilitarBonusIR = 0, @Fl_DescontaIR = -1

Declare @Cd_LogContaPremiacao int
Declare @TipoOperacao int
Declare @Cd_Jogador int
Declare @Valor money, @Vl_Imposto money, @Vl_Solicitado money
Select @Cd_LogContaPremiacao = Cd_LogContaPremiacao, @TipoOperacao = TipoOperacao, @Cd_Jogador = Cd_Jogador, @Valor = Valor, @Vl_Solicitado = Vl_Solicitado
From Inserted

Declare @Saldo money, @SaldoLiquido money
Select @Saldo = Premios, @SaldoLiquido = PremioLiquido From Jogador Where Cd_Jogador = @Cd_Jogador


If @Vl_Solicitado > @Saldo
	begin
	/* Caso o valor solicitado seja SUPERIOR ao Saldo disponível */
	/* só permitirá sacar o valor máximo disponível */
	/* alterado em 19/04/2002 - Lucilene */
	if @Fl_DescontaIR = -1
	   begin
	   Select @Vl_Imposto = @Saldo * .3
	   Select @Valor = @Saldo - @Vl_Imposto
	   Select @Vl_Solicitado = @Saldo
	   end
	else
	   begin
	   Select @Valor = @Saldo, @Vl_Solicitado = @Saldo
	   end

	/* Inserido o UPDATE abaixo em 22/10/2002 por Lucilene */
	UPDATE LogContaPremiacao SET Valor = @Valor, Vl_Imposto = @Vl_Imposto, Vl_Solicitado = @Vl_Solicitado WHERE Cd_LogContaPremiacao = @Cd_LogContaPremiacao
	end


If @Valor >0 -- descontado o IR (caso aplicável)
	Begin
	If @TipoOperacao = 1 --Conv. em cartela
		begin
		/* caso tenha solicitado conversão em cartelas, */
		/* deve-se creditar automaticamente */
		Declare @Qt int
		Select @Qt = Convert(int, @Valor / case When Vl_Cartela > 0 Then Vl_Cartela Else .5 End) From Rodada_Config

		execute sp_Creditos @Cd_Jogador, @Qt, @Valor, 3, '', '9999'
		UPDATE LogContaPremiacao SET Status = 2 Where Cd_LogContaPremiacao = @Cd_LogContaPremiacao

		-- Bonificação extra de 30%
		If @Fl_HabilitarBonusIR = -1 --getDate() > convert(datetime, '09-24-2002 23:59:00')
			begin
			Declare @AuxValor float, @Frac float, @AuxQt int
			Select @AuxValor = @Valor * 30 / 100

			Select @Frac = @AuxValor - Convert(int, @AuxValor)
			If @Frac >0 and @Frac <= .5
			    Select @AuxValor = @AuxValor - @Frac + .5
			If @Frac > 0 and @Frac > .5
			    Select @AuxValor = @AuxValor - @Frac + 1

			Select @AuxQt = Convert(int, @AuxValor / Case When Vl_Cartela >0 Then Vl_Cartela Else .5 End) From Rodada_Config
			execute sp_Creditos @Cd_Jogador, @AuxQt, @AuxValor, 7, '', '9999'
			end
		-- FIM da Bonificação extra de 30%

		-- BONIFICAÇÃO por Compra/Conversão
		execute sp_BonusCompraConversao 1, @Cd_Jogador, @Valor, '9999'
		end

	If @TipoOperacao = 4 --Pagto de Débito
		begin
		UPDATE LogContaPremiacao SET Status = 2 Where Cd_LogContaPremiacao = @Cd_LogContaPremiacao
		end

	--Caso 	tenha saldo liquido calcular qto foi utilizado
	Declare @SaldoLiquidoUtilizado money
	If @SaldoLiquido = 0
	   Select @SaldoLiquidoUtilizado = 0
	Else
	   begin
	   If @Vl_Solicitado >= @SaldoLiquido --utilizou todo o saldo líquido
	       Select @SaldoLiquidoUtilizado = @SaldoLiquido
	   If @Vl_Solicitado < @SaldoLiquido
	          Select @SaldoLiquidoUtilizado = @Vl_Solicitado
	   end

	UPDATE Jogador SET Premios = Premios - @Vl_Solicitado, PremioLiquido = PremioLiquido - @SaldoLiquidoUtilizado Where Cd_Jogador = @Cd_Jogador
	End
Else
	Begin
	/* O valor solicitado para saque está zerado */
	/* por falha ou por ter solicitado valor superior ao saldo disponível, */
	/* portanto deve-se cancelar essa solicitação */

	UPDATE LogContaPremiacao SET Status = 3, Cd_UsuBaixa=  '9999'  WHERE Cd_LogContaPremiacao = @Cd_LogContaPremiacao
	End
GO
