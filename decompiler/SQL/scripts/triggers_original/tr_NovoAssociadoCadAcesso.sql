-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: F2FFB4200B983EA8738459F4302A0460FD74E63ED11A6484BD10656F45EF9E1D
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_NovoAssociadoCadAcesso ON [dbo].[Associado_CadAcesso]
FOR INSERT
AS

Declare @Chave int
Select @Chave = Chave From INSERTED

INSERT INTO dbVideoBingo.dbo.Associado_CadAcesso (Chave, Cd_Associado, Login, Identificacao, Senha, Fl_VerCadastro, Fl_VerFinanceiro)
Select Chave, Cd_Associado, Login, Identificacao, Senha, Fl_VerCadastro, Fl_VerFinanceiro From Associado_cadacesso Where Chave = @Chave
GO
