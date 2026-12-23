-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: EF327254DF8DC3E184D004FA2176DF907BEC6410E765290DCF6964B11BA3BD63
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_CartelasAUX ON dbo.Rodadas
FOR UPDATE
AS
Declare @Status int, @StatusOld int
Select @StatusOld = StatusRodada From Deleted
Select @Status = StatusRodada From Inserted
If @Status = 255 and @StatusOld < 255
   Begin
	Delete From CartelasAux
	Insert into CartelasAux Select * From Cartelas Where RTrim(LTrim(Convert(varchar, Cd_Jogador))) <> ''
   End
GO
