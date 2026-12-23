-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 34305FA0744E75ED48531BCB0C95A25A5476ECF6FD653792D7DC6AFB8B1240F2
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_RetornoTecBan ON [dbo].[AuxTecBan]
FOR INSERT
AS
Declare @CdRetorno varchar(255), @CdPedido varchar(255)
Select @CdPedido = CdPedido, @CdRetorno = CdRetorno From Inserted
Declare @CdJogador int, @QtCartela int
Select @CdJogador = Cd_Jogador, @QtCartela =Qt_Cartelas From TransFinan Where  Cd_Transacao =  @CdPedido
If @CdRetorno = '00' /* a transaçao foi concluída com sucesso */
	Begin
	/* UPDATE Jogador SET Creditos = Creditos + @QtCartela WHERE Cd_Jogador = @CdJogador */
	execute sp_Creditos @CdJogador,  @QtCartela, Null, 0, 'Compra atraves ddo ChequeEletronico.com', '0000'
	UPDATE TransFinan SET Cd_Pagador = 1, Cd_Retorno = @CdRetorno, Dt_Retorno = getDate(), Situacao = 2, Fl_Confirmado = -1  WHERE Cd_Transacao = Convert(int, @CdPedido)
	End
else
	UPDATE TransFinan SET Cd_Pagador = 1, Cd_Retorno = @CdRetorno, Dt_Retorno = getDate(), Situacao = 3, Fl_Confirmado = -1  WHERE Cd_Transacao = Convert(int, @CdPedido)
UPDATE AuxTecBan SET Fl_Processado = -1 WHERE CdPedido = @CdPedido
GO
