-- Source database: dbBingo_Origem_2004; extracted read-only 2026-12-23
-- Original definition SHA256: 8002929EDB8B59E72665699E99693D95DE44AAE1D623F72F1F116D9DE52A369E
-- Do not execute against dbBingo_Origem_2004. This script targets the dbBingo test copy only.
USE dbBingo;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE TRIGGER tr_Premiacao ON [dbo].[PremiosGanhos]
FOR INSERT
AS

Declare @Vl_Premio money, @Cd_Jogador int
Select @Vl_Premio = Vl_Premio, @Cd_Jogador = Cd_Jogador From Inserted
Select @Vl_Premio = Convert (money,Round(@Vl_Premio, 2))

UPDATE Jogador SET Premios = Premios + @Vl_Premio WHERE Cd_Jogador= @Cd_Jogador
GO
