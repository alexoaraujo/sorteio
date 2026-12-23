-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: C45734508C616B702E36FA88E1DF89F7B6A92BEEA5CB8EEEB604866BA4A1E676
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_Transferencia ON dbo.AuxTransferencia
FOR INSERT
AS

Declare @Cd_Conta int, @Cd_Transacao int, @Vl_Pedido money, @Qt_Cartela int, @Vl_Cartela money
Select @Cd_Conta = Cd_Conta, @Cd_Transacao = Cd_Transacao, @Vl_Pedido = Vl_Pedido, @Vl_Cartela = Vl_Cartela From Inserted
Select @Qt_Cartela = @Vl_Pedido / @Vl_Cartela

Declare @Vl_ID money
Select @Vl_ID = Max(Vl_IDentificacao) From AuxTransferencia
Where Cd_Conta = @Cd_Conta and Fl_Ativo = -1 and Vl_Pedido = @Vl_Pedido and Cd_Transacao <> @Cd_Transacao

If @Vl_ID is Null
	Select @Vl_ID = 0
Else
	Begin
	Select @Vl_ID = @Vl_ID + 0.01

	Declare @Vl_Int int, @Vl_Frac float
	Select @Vl_Int = Floor(@Vl_ID)
	Select @Vl_Frac = @Vl_ID - @Vl_Int

	If @Vl_Int >=1
		Select @Qt_Cartela = @Qt_Cartela + (@Vl_Int / @Vl_Cartela)

	If @Vl_Frac >0 and @Vl_Frac <= @Vl_Cartela
		Select @Qt_Cartela = @Qt_Cartela + 1

	If @Vl_Frac > @Vl_Cartela
		begin
		Declare @Frac float
		Select @Frac = (Convert(integer, @Vl_Frac / @Vl_Cartela) + 1) * @Vl_Cartela
		Select @Qt_Cartela = @Qt_Cartela + (@Frac / @Vl_Cartela)
		end

	End

UPDATE AuxTransferencia SET Vl_Identificacao = @Vl_ID, Qt_Cartela = @Qt_Cartela Where Cd_Transacao = @Cd_Transacao
GO
