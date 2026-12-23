-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 2AF2199AE684E2C5818E1E33E9C8EEF4DD74CDC77DE050F790E884459FF12E0C
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_VideoBingoTransf ON dbo.AuxTransferencia
FOR INSERT, UPDATE
AS

	BEGIN


	Declare @Cd_AuxTransferencia int
	Select @Cd_AuxTransferencia = Cd_AuxTransferencia From INSERTED Order By Fl_ativo

	If Exists(Select Cd_AuxTransferencia From dbVideoBingo.dbo.AuxTransferencia Where Cd_AuxTransferencia = @Cd_AuxTransferencia)
	   begin
		UPDATE dbVideoBingo.dbo.AuxTransferencia
		SET	dbVideoBingo.dbo.AuxTransferencia.Fl_Ativo = Bgo.Fl_Ativo
		FROM AuxTransferencia Bgo, dbVideoBingo.dbo.AuxTransferencia
		WHERE Bgo.Cd_AuxTransferencia = @Cd_AuxTransferencia and
			  dbVideoBingo.dbo.AuxTransferencia.Cd_AuxTransferencia = Bgo.Cd_AuxTransferencia
	   end
	Else
	   begin
		INSERT INTO dbVideoBingo.dbo.auxTransferencia (
			Cd_AuxTransferencia, Cd_Conta, Cd_Transacao,
			Vl_Pedido, Vl_Identificacao, Qt_Cartela, Fl_Ativo, Sistema)
		Select	Cd_AuxTransferencia, Cd_Conta, Cd_Transacao,
			Vl_Pedido, Vl_Identificacao, Qt_Cartela, Fl_Ativo, Sistema
		From AuxTransferencia
		WHERE Cd_AuxTransferencia = @Cd_AuxTransferencia
	   end

	END
GO
