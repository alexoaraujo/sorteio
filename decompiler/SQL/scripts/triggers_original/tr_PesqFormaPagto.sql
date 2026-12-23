-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: E6F09B2CAC662DA487490AC5F73CBF0F76999177CC546801400A613D1F34346F
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER tr_PesqFormaPagto ON [Pesq_FormaPagto]
FOR INSERT
AS
Declare @Cd_Jogador int
Select @Cd_Jogador = Cd_Jogador From Inserted
UPDATE Jogador SET Fl_Pesq = -1 WHERE Cd_Jogador = @Cd_Jogador
GO
