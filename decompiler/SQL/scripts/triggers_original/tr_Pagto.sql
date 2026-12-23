-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 4E8D19257302AD16B8A82FEC70DFA30D32B717A186109F8E3925F4FB28A01D3B
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_Pagto ON [dbo].[TransFinan]
FOR UPDATE
AS

DECLARE @auxCd_Transacao AS INTEGER
DECLARE @auxCd_Pagador AS INTEGER
DECLARE @auxCd_UsuPagto AS CHAR(4)
DECLARE @auxSituacao AS TINYINT
DECLARE @auxDt_Pagto AS SMALLDATETIME
DECLARE @auxVl_Transacao AS MONEY
DECLARE @auxVl_Pago AS MONEY
DECLARE @auxFl_Confirmado AS SMALLINT

SELECT @auxFl_Confirmado = Fl_Confirmado, @auxCd_Transacao = Cd_Transacao, @auxCd_Pagador = Cd_Pagador, @auxCd_UsuPagto = Cd_UsuConf,
               @auxSituacao = Situacao,  @auxDt_Pagto = GETDATE(), @auxVl_Transacao = Valor, @auxVl_Pago = Vl_Credito
FROM INSERTED


IF @auxFl_Confirmado = -1 AND @auxSituacao = 2
Begin
	INSERT INTO Pagto (Cd_Transacao, Cd_Pagador, Cd_UsuPagto, Situacao, Dt_Pagto, Vl_Transacao, Vl_Pago) VALUES
			        (@auxCd_Transacao, @auxCd_Pagador, @auxCd_UsuPagto, @auxSituacao, @auxDt_Pagto, @auxVl_Transacao,
			         @auxVl_Pago)
End
GO
