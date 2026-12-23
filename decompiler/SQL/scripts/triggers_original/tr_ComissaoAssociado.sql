-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: A67C9CA73349B539C6BB5C8CEA558D2A5F303F3BB113431C70D363287F2366E3
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_ComissaoAssociado ON [dbo].[TransFinan]
FOR INSERT, UPDATE
AS

Declare @Cd_Transacao int, @Cd_Jogador int
Select @Cd_Transacao = Cd_Transacao, @Cd_Jogador = Cd_Jogador From INSERTED

Declare @Cd_Associado int, @Cd_AssociadoIndicacao int
Select @Cd_Associado = Jogador.Cd_Associado, @Cd_AssociadoIndicacao = Cd_AssociadoIndicacao
From Jogador left join Associado Assoc on Assoc.Cd_Associado = Jogador.Cd_Associado
Where Cd_Jogador = @Cd_Jogador


If Not @Cd_Associado is Null
	begin
	DELETE From Associado_Comissao Where Cd_Transacao = @Cd_Transacao

	Declare @PercComissao float, @PercComissaoIndicacao float
	Select @PercComissao = 10, @PercComissaoIndicacao = Case When @Cd_AssociadoIndicacao is Null Then Null else 4 End

	INSERT INTO Associado_Comissao (Cd_Transacao, Cd_Jogador, Cd_Associado, Valor, PercComissao, Vl_Comissao, Situacao, Fl_Confirmado, Dt_Confirmacao, Cd_AssociadoIndicacao, PercComissaoIndicacao, Vl_ComissaoIndicacao)
	Select  Cd_Transacao,  TF.Cd_Jogador, Cd_Associado,  Valor, @PercComissao, Valor * @PercComissao / 100, Situacao, Fl_Confirmado,  Dt_Confirmacao, @Cd_AssociadoIndicacao, @PercComissaoIndicacao, Case When @PercComissao is Null Then Null Else Valor * @PercComissaoIndicacao / 100 End
	From TransFinan TF left join Jogador on Jogador.Cd_Jogador = TF.Cd_Jogador
	Where Cd_Transacao = @Cd_Transacao
	end
GO
