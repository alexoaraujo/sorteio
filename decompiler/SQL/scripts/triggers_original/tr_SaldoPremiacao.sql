-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 35A0188349BA5D1CEB9CF8E87891FDC74818AF493A4AA5516D48039E38AE5D93
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/****** Object:  Trigger dbo.tr_SaldoPremiacao    Script Date: 09/09/2003 10:53:48 ******/
CREATE TRIGGER tr_SaldoPremiacao ON dbo.ContaPremiacao
FOR INSERT
AS

Declare @TipoOperacao char(1), @Valor money, @Vl_Solicitado money, @Cd_Jogador int, @Cd_MovAtual int
Select @TipoOperacao = TipoOperacao, @Valor = Valor, @Vl_Solicitado = Vl_Solicitado, @Cd_Jogador = Cd_Jogador, @Cd_MovAtual = Cd_Premiacao From Inserted

Declare @SaldoAnt money
Select Top 1 @SaldoAnt = SaldoAtual From ContaPremiacaoSaldo
Where Cd_Jogador = @Cd_Jogador and Cd_Premiacao < @Cd_MovAtual
Order By Cd_Premiacao Desc

If @SaldoAnt is Null
	Select @SaldoAnt = 0

If @TipoOperacao = 'D'
	Select @Valor = Abs(@Vl_Solicitado) * -1

INSERT INTO ContaPremiacaoSaldo (Cd_Premiacao, Cd_Jogador, SaldoAnterior, SaldoAtual)
VALUES (@Cd_MovAtual, @Cd_Jogador, @SaldoAnt, @SaldoAnt + @Valor)
GO
