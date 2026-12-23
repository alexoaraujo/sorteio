-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 76E8ACC3D7D2B110BE19A776848D4B2E302D152D133C12E5AD8683D59EADED62
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_NovoAssociado ON [dbo].[Associado]
FOR INSERT
AS


Declare @Cd_Associado int
Select @Cd_Associado = Cd_Associado From INSERTED

INSERT INTO dbVideoBingo.dbo.Associado (Cd_Associado, Nome, Contato, EMail, Telefone, URL, Dt_Cadastro, Dt_Desativacao, Fl_Ativo, CPF_CNPJ, Banco, Agencia, Conta, Titular, Cd_AssociadoIndicacao, Fl_Enviado, Fl_enviarEmail)
Select Cd_Associado, Nome, Contato, EMail, Telefone, URL, Dt_Cadastro, Dt_Desativacao, Fl_Ativo, CPF_CNPJ, Banco, Agencia, Conta, Titular, Cd_AssociadoIndicacao, Fl_Enviado, Fl_enviarEmail
From Associado Where Cd_Associado = @Cd_Associado
GO
