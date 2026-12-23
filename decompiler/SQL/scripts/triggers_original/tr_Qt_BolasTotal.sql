-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: A1B99ED6D76B4334A751045E1B8FC65DBDC3E548C7046A155D9E0EE9A080295D
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_Qt_BolasTotal ON [dbo].[Cartelas]
FOR UPDATE
AS

If update(Qt_BolasLinha1) or update(Qt_BolasLinha2) or update(Qt_BolasLinha3)
Begin
	UPDATE Cartelas SET Qt_BolasTotal = Qt_BolasLinha1 + Qt_BolasLinha2 + Qt_BolasLinha3
	WHERE Not Cd_Jogador is Null
End
GO
