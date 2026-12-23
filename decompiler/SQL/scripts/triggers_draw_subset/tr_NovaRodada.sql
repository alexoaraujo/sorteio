CREATE TRIGGER tr_NovaRodada ON dbo.Rodadas
FOR INSERT
AS

UPDATE Cartelas
SET Qt_BolasTotal = 0, Qt_BolasLinha1 = 0, Qt_BolasLinha2 = 0, Qt_BolasLinha3 = 0, Qt_BolasLinhaProvavel = 0, Qt_LinhasFechadas = 0, Sorteado = 0, Cd_Jogador = Null
WHERE Not Cd_Jogador is Null
/* WHERE '' + RTrim(LTrim(Convert(varchar, Cd_Jogador))) <> ''  Not Cd_Jogador is Null  > foi modificado pois comparaçao com Not degrada performance */

Declare @Vl_TopBola money
Select @Vl_TopBola = Vl_SuperBingo From Rodada_Config


Declare @ID_Rodada int, @Dt_Sorteio datetime
Select @Id_Rodada =ID_Rodada, @Dt_Sorteio = Dt_IniSorteio From Inserted

Declare @ID_Programacao int
Select @ID_Programacao = ID_Programacao From Programacao  Where Data = @Dt_Sorteio

UPDATE Rodadas SET Vl_SuperBingo = @Vl_TopBola, ID_Programacao = @ID_Programacao
Where ID_Rodada = @ID_Rodada
