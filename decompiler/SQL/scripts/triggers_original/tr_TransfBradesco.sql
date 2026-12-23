-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 202166AAD30CB3306FBB673F5275C2C277F95235DC1EAF4642BA6B572CA334AE
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_TransfBradesco ON dbo.AuxBradesco
FOR INSERT
AS
Declare @Cd_Transacao int, @Vl_Pedido money, @Qt_Cartela int
Select @Cd_Transacao = Cd_Transacao, @Vl_Pedido = Vl_Pedido From Inserted
Select @Qt_Cartela = @Vl_Pedido / .5
Declare @Vl_ID money
Select @Vl_ID = Max(Vl_IDentificacao) From AuxBradesco Where Fl_Ativo = -1 and Vl_Pedido = @Vl_Pedido
Select @Vl_ID = @Vl_ID + 0.01
If @Vl_ID <= .5
	Select @Qt_Cartela = @Qt_Cartela + 1
If @Vl_ID > .5 and @Vl_ID < 1
	Select @Qt_Cartela = @Qt_Cartela + 2
UPDATE AuxBradesco SET Vl_Identificacao = @Vl_ID, Qt_Cartela = @Qt_Cartela Where Cd_Transacao = @Cd_Transacao
GO
