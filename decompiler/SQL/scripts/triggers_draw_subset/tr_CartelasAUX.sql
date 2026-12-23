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
