-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: BBFF8C84043995431BAE363577408B50E07A68CCB35F5C3F7839F3377B1C1ABB
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_AtualizaAssociado ON [dbo].[Associado]
FOR UPDATE
AS

Declare @Cd_Associado int
Select @Cd_Associado = Cd_Associado From INSERTED

UPDATE dbVideoBingo.dbo.Associado
SET dbVideoBingo.dbo.Associado.Cd_Associado = Associado.Cd_Associado,
        dbVideoBingo.dbo.Associado.Nome = Associado.Nome,
        dbVideoBingo.dbo.Associado.Contato = Associado.Contato,
        dbVideoBingo.dbo.Associado.EMail = Associado.Email,
        dbVideoBingo.dbo.Associado.Telefone = Associado.Telefone,
        dbVideoBingo.dbo.Associado.URL = Associado.URL,
        dbVideoBingo.dbo.Associado.Dt_Desativacao = Associado.Dt_Desativacao,
        dbVideoBingo.dbo.Associado.Fl_Ativo = Associado.Fl_Ativo,
        dbVideoBingo.dbo.Associado.CPF_CNPJ = Associado.CPF_CNPJ,
        dbVideoBingo.dbo.Associado.Banco = Associado.Banco,
        dbVideoBingo.dbo.Associado.Agencia = Associado.Agencia,
        dbVideoBingo.dbo.Associado.Conta = Associado.Conta,
        dbVideoBingo.dbo.Associado.Titular = Associado.Titular,
        dbVideoBingo.dbo.Associado.Fl_EnviarEmail = Associado.Fl_EnviarEmail
From dbVideoBingo.dbo.Associado,  Associado
Where Associado.Cd_Associado = @Cd_Associado and
           dbVideoBingo.dbo.Associado.Cd_Associado = Associado.Cd_Associado
GO
