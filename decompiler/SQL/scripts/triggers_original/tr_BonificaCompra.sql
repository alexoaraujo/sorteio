-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 3A836AE44CBF3C566456978B5B64B979C4BAC5BB19406F67E3CF02DA4F8169A7
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_BonificaCompra ON [dbo].[TransFinan]
FOR UPDATE
AS

Declare @Fl_Habilita smallint
select @Fl_Habilita = -1

IF @Fl_Habilita=-1
BEGIN

Declare @Cd_Jogador int, @Valor money, @Cd_Usu char(4), @SituacaoAtual tinyint
Select @Cd_Jogador=Cd_Jogador, @Valor = Valor, @Cd_Usu = Cd_UsuLiberacao, @SituacaoAtual = Situacao From Inserted

Declare @SituacaoAnt tinyint
Select @SituacaoAnt = Situacao From Deleted

If @SituacaoAnt = 1 and (@SituacaoAtual = 2 or @SituacaoAtual = 5) --se estava em aberto e foi liberada e/ou paga conceder a bonificação
Begin
-- BONIFICAÇÃO por 0-Compra/1-Conversão
execute sp_BonusCompraConversao 0, @Cd_Jogador, @Valor, @Cd_Usu
End

END
GO
