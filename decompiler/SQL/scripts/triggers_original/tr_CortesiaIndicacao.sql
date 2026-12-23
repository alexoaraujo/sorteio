-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 398540548FD62D26FBE97C13E1F8C649887596B64D9253671DD0111F29FA7A5F
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO






CREATE TRIGGER tr_CortesiaIndicacao ON dbo.IndicacaoItem
FOR INSERT, UPDATE
AS


Declare @Cd_Amigo int
Declare @Cd_Jogador int
Declare @Qt int

Select @Cd_Jogador = Cd_Jogador, @Cd_Amigo = Cd_Amigo, @Qt = Qt_Cartela From Inserted

Declare @AmigoIndicado varchar(15)
Select @AmigoIndicado = Apelido From Jogador Where Cd_Jogador = @Cd_Jogador

Declare @Hoje smalldatetime
Select @Hoje = getDate()


INSERT INTO ContaCorrente (Cd_Jogador, Dt_Movimento, Descricao, Valor, Qt_Cartela, TipoMovimento, Cd_Usuario)
VALUES (@Cd_Amigo, @Hoje, 'Concessão por Indicação (' + @AmigoIndicado + ')', Null, @Qt, 'C', '0000')

UPDATE Jogador SET Creditos = Creditos + @Qt WHERE Cd_Jogador = @Cd_Amigo

INSERT INTO Ocorrencias (Cd_Jogador, Dt_Ocor, Cd_Ocor, Descricao, Cd_Usuario)
VALUES (@Cd_Amigo, @Hoje, '9009', @AmigoIndicado, '0000')
GO
