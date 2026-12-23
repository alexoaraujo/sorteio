CREATE TRIGGER tr_Qt_BolasTotal ON [dbo].[Cartelas]
FOR UPDATE
AS

If update(Qt_BolasLinha1) or update(Qt_BolasLinha2) or update(Qt_BolasLinha3)
Begin
	UPDATE Cartelas SET Qt_BolasTotal = Qt_BolasLinha1 + Qt_BolasLinha2 + Qt_BolasLinha3
	WHERE Not Cd_Jogador is Null
End
