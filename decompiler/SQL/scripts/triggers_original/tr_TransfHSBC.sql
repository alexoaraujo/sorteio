-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: D5799FEBCAF7BC46F9C7CA7A719C8A94BC542659B9CB61081C0C11B9E865BBC9
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_TransfHSBC ON dbo.AuxHSBC
FOR INSERT
AS
Declare @Cd_Transacao int, @Vl_Pedido money, @Qt_Cartela int
Select @Cd_Transacao = Cd_Transacao, @Vl_Pedido = Vl_Pedido From Inserted
Select @Qt_Cartela = @Vl_Pedido / .5
Declare @Vl_ID money
Select @Vl_ID = Max(Vl_IDentificacao) From AuxHSBC Where Fl_Ativo = -1 and Vl_Pedido = @Vl_Pedido
Select @Vl_ID = @Vl_ID + 0.01
If @Vl_ID <= .5
	Select @Qt_Cartela = @Qt_Cartela + 1
If @Vl_ID > .5 and @Vl_ID < 1
	Select @Qt_Cartela = @Qt_Cartela + 2
UPDATE AuxHSBC SET Vl_Identificacao = @Vl_ID, Qt_Cartela = @Qt_Cartela Where Cd_Transacao = @Cd_Transacao
GO
