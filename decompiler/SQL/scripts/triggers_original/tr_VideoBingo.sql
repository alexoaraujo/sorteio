-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 92CAE8A3090A67DF9328F9AD087227EE7A73385D617151E00341EE394CAFAE80
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_VideoBingo ON dbo.JOGADOR
FOR UPDATE
AS

If NOT (UPDATE(Creditos) or UPDATE(Premios) or
	UPDATE(PremioLiquido) or UPDATE(SaldoInicial) or
	UPDATE(Dt_Cadastro))

	BEGIN
	Declare @Cd_Jogador int

	Declare csr_Jog CURSOR FOR
	Select Cd_Jogador From INSERTED Order By Cd_Jogador

	OPEN csr_Jog
	FETCH NEXT FROM csr_Jog INTO @Cd_Jogador

	WHILE @@FETCH_STATUS = 0
	BEGIN
	If Exists(Select Cd_Jogador From dbVideoBingo.dbo.Jogador Where Cd_Jogador = @Cd_Jogador)
	   begin
		UPDATE dbVideoBingo.dbo.Jogador
		SET	dbVideoBingo.dbo.Jogador.Cd_Franquia = Bgo.Cd_Franquia,
			dbVideoBingo.dbo.Jogador.Cd_Associado = Bgo.Cd_Associado,
			dbVideoBingo.dbo.Jogador.Nome = Bgo.Nome,
			dbVideoBingo.dbo.Jogador.Sexo = Bgo.Sexo,
			dbVideoBingo.dbo.Jogador.Apelido = Bgo.Apelido,
			dbVideoBingo.dbo.Jogador.Senha = Bgo.Senha,
			dbVideoBingo.dbo.Jogador.SenhaOLD = Bgo.SenhaOLD,
			dbVideoBingo.dbo.Jogador.Lembrete = Bgo.Lembrete,
			dbVideoBingo.dbo.Jogador.EMail = Bgo.EMail,
			dbVideoBingo.dbo.Jogador.CPF = Bgo.CPF,
			dbVideoBingo.dbo.Jogador.RG = Bgo.RG,
			dbVideoBingo.dbo.Jogador.RG_orgao = Bgo.RG_Orgao,
			dbVideoBingo.dbo.Jogador.Dt_Nasc = Bgo.Dt_Nasc,
			dbVideoBingo.dbo.Jogador.Endereco = Bgo.Endereco,
			dbVideoBingo.dbo.Jogador.Complemento = Bgo.Complemento,
			dbVideoBingo.dbo.Jogador.Bairro = Bgo.Bairro,
			dbVideoBingo.dbo.Jogador.Cidade = Bgo.Cidade,
			dbVideoBingo.dbo.Jogador.Estado = Bgo.Estado,
			dbVideoBingo.dbo.Jogador.CEP = Bgo.CEP,
			dbVideoBingo.dbo.Jogador.DDD = Bgo.DDD,
			dbVideoBingo.dbo.Jogador.Telefone = Bgo.Telefone,
			dbVideoBingo.dbo.Jogador.ExibeInfo = Bgo.ExibeInfo,
			dbVideoBingo.dbo.Jogador.Comentario = Bgo.Comentario,
			dbVideoBingo.dbo.Jogador.ComoAchou = Bgo.ComoAchou,
			dbVideoBingo.dbo.Jogador.ObsComoAchou = Bgo.ObsComoAchou,
			dbVideoBingo.dbo.Jogador.QuemIndicou = Bgo.QuemIndicou,
			dbVideoBingo.dbo.Jogador.Fl_EnviarEmail = Bgo.Fl_EnviarEmail,
			dbVideoBingo.dbo.Jogador.IP = Bgo.IP,
			dbVideoBingo.dbo.Jogador.TipoCancEmail = Bgo.TipoCancEmail,
			dbVideoBingo.dbo.Jogador.Fl_OPChat = Bgo.Fl_OPChat,
			dbVideoBingo.dbo.Jogador.Banco = Bgo.Banco,
			dbVideoBingo.dbo.Jogador.Agencia = Bgo.Agencia,
			dbVideoBingo.dbo.Jogador.Conta = Bgo.Conta,
			dbVideoBingo.dbo.Jogador.TipoConta = Bgo.TipoConta,
			dbVideoBingo.dbo.Jogador.Correntista = Bgo.Correntista,
			dbVideoBingo.dbo.Jogador.FormatoEmail = Bgo.FormatoEmail,
			dbVideoBingo.dbo.Jogador.Fl_EmailIncorreto = Bgo.Fl_EmailIncorreto
		FROM Jogador Bgo, dbVideoBingo.dbo.Jogador
		WHERE Bgo.Cd_Jogador = @Cd_Jogador and dbVideoBingo.dbo.Jogador.Cd_Jogador = Bgo.Cd_Jogador
	   end
	Else
	   begin
		INSERT INTO dbVideoBingo.dbo.Jogador (
			Cd_Franquia, Cd_Associado, CD_JOGADOR, NOME, SEXO, APELIDO,
			SENHA, SENHAOLD,  LEMBRETE, EMAIL, CPF, RG, RG_Orgao,
			DT_NASC,  ENDERECO, COMPLEMENTO, BAIRRO, CIDADE, ESTADO,
			CEP, DDD, TELEFONE, EXIBEINFO, COMENTARIO,
			ComoAchou, ObsComoAchou, QuemIndicou,
			Fl_EnviarEmail, IP, TipoCancEmail, Fl_OPChat,
			BANCO, AGENCIA, CONTA, TIPOCONTA, CORRENTISTA,
			FORMATOEMAIL, Fl_EmailIncorreto)
		Select	Cd_Franquia, Cd_Associado, CD_JOGADOR, NOME, SEXO, APELIDO,
			SENHA, SENHAOLD,  LEMBRETE, EMAIL, CPF, RG, RG_Orgao,
			DT_NASC,  ENDERECO, COMPLEMENTO, BAIRRO, CIDADE, ESTADO,
			CEP, DDD, TELEFONE, EXIBEINFO, COMENTARIO,
			ComoAchou, ObsComoAchou, QuemIndicou,
			Fl_EnviarEmail, IP, TipoCancEmail, Fl_OPChat,
			BANCO, AGENCIA, CONTA, TIPOCONTA, CORRENTISTA,
			FORMATOEMAIL, Fl_EmailIncorreto
		From Jogador
		WHERE Cd_Jogador = @Cd_Jogador
	   end

	   FETCH NEXT FROM csr_Jog INTO @Cd_Jogador
	END

	CLOSE csr_Jog
	DEALLOCATE csr_Jog
	END
GO
