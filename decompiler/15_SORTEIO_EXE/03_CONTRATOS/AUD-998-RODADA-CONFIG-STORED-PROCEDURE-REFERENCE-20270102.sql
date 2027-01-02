-- AUD-998 evidence fixture; source definitions are read-only extracts, not migrations.
-- Source snapshot: dbBingo_module_definitions_20261224 (2026-12-24).
-- Original module-file hashes are recorded in AUD-998-RODADA-CONFIG-SOURCE-MANIFEST-20270102.json.

-- AUD-998-PROC: sp_AtuInfoRodada_Config
-- Original file SHA-256: 9dfa3c69d1325f988d021fab94d70930141da8788f3fb9f91cc7971f03c5a4c9
-- Database: dbBingo
-- Schema: dbo
-- Object: sp_AtuInfoRodada_Config
-- Type: SQL_STORED_PROCEDURE
-- Encrypted: 0

CREATE PROCEDURE [dbo].[sp_AtuInfoRodada_Config] @Dt smalldatetime output, @ID_Programacao int output, @Cd_RodadaProgramacao int output
AS

Declare @Vl_Cartela money
Declare @Vl_Serie money
Declare @Vl_Linha money
Declare @Vl_Bingo money
Declare @Qt_BolaMaxima int
Declare @Qt_CartJogador int
Declare @TipoRodada tinyint
Declare @TipoSerie tinyint
Declare @Fl_HabilitarPreVenda int

Declare @AuxDt smalldatetime
Declare @AuxId_Programacao int
Declare @AuxCd_Rodada int

SELECT Top 1 
              @Vl_Cartela = Vl_Cartela, @Vl_Serie = Vl_Serie, @Vl_Linha = Vl_Linha, @Vl_Bingo = Vl_Bingo,
              @Qt_BolaMaxima = Qt_BolaMaxima, @Qt_CartJogador = Qt_CartJogador, 
              @TipoRodada = TipoRodada, @TipoSerie = TipoSerie, 
              @AuxDt = Data, @AuxID_Programacao = ID_Programacao, @AuxCd_Rodada = Cd_Rodada, @Fl_HabilitarPreVenda = Fl_HabilitarPreVenda
FROM Programacao 
WHERE Data >= @Dt
ORDER By Data


If Not @AuxDt is Null
	Begin
	Select @Dt = @AuxDt, @ID_Programacao = @AuxID_Programacao, @Cd_RodadaProgramacao = @AuxCd_Rodada

	UPDATE Rodada_Config
	SET Vl_Cartela = @Vl_Cartela, Vl_Serie = @Vl_Serie, Vl_Linha = @Vl_Linha, Vl_Bingo = @Vl_Bingo,
 	        Qt_BolaMaxima = @Qt_BolaMaxima, Qt_CartJogador = @Qt_CartJogador, 
	       TipoRodada = @TipoRodada, TipoSerie = @TipoSerie, 
	       Fl_HabilitarPreVenda = @Fl_HabilitarPreVenda

	End
GO

-- AUD-998-PROC: sp_SORTEIO_Ganhadores
-- Original file SHA-256: 051d15c0c9d4b3162710b0c687748a0b0e0d20098a617d231a40b40244431271
-- Database: dbBingo
-- Schema: dbo
-- Object: sp_SORTEIO_Ganhadores
-- Type: SQL_STORED_PROCEDURE
-- Encrypted: 0

CREATE PROCEDURE [dbo].[sp_SORTEIO_Ganhadores] @ID_Rodada int, @BolaNum int, @Cd_Jogada int Output, @Qt_JogadoresParaBater int OutPut, @Cartela varchar(255) OutPut, @FimRodada smallint Output
AS

Declare @StatusRodada tinyint, @Qt_BolaMaxima int
Select @StatusRodada = StatusRodada, @Qt_BolaMaxima = Qt_BolaMaxima From Rodadas Where ID_Rodada= @ID_Rodada


Declare @Vl money, @VlAcumulado money, @Fl_BateuJogo smallint
Select @Fl_BateuJogo = 0


-- Verifica e grava a cartela que bateu o jogo atual da rodada.


If @StatusRodada = 11 -- Jogando para *** BINGO ***
    BEGIN
    Select Top 1 @Cartela = Convert(char(6), Cd_Cartela) + 
			    Convert(char(2), Bola01) +  
			    Convert(char(2), Bola02) +  
			    Convert(char(2), Bola03) +  
			    Convert(char(2), Bola04) +  
			    Convert(char(2), Bola05) +  
			    Convert(char(2), Bola06) +  
			    Convert(char(2), Bola07) +  
			    Convert(char(2), Bola08) +  
			    Convert(char(2), Bola09) +  
			    Convert(char(2), Bola10) +  
			    Convert(char(2), Bola11) +  
			    Convert(char(2), Bola12) +  
			    Convert(char(2), Bola13) +  
			    Convert(char(2), Bola14) +  
			    Convert(char(2), Bola15) +
			    Convert(char(10), Sorteado)
    From Cartelas Where Convert(varchar, Cd_Jogador) <> '' Order By Qt_BolasTotal Desc, Cd_Cartela
    
    
    If Not Exists(Select * From Cartelas Where Qt_BolasTotal = 15)
	Select @Qt_JogadoresParaBater = Count(Cd_Cartela) From Cartelas Where Qt_BolasTotal = 14
    Else
	Begin -- saiu o prêmio Bingo
	Select @Qt_JogadoresParaBater = -1
	
	--insere na tabela os ganhadores da rodada.
	Select @Vl = Vl_Bingo / (Select Count(*) From Cartelas Where Qt_LinhasFechadas = 3 and RTrim(Cd_Jogador) <> '') ,  
                        @VlAcumulado = Vl_Acumulado / (Select Count(*) From Cartelas Where Qt_LinhasFechadas = 3 and RTrim(Cd_Jogador) <> '')  
	From Rodadas Where ID_Rodada = @ID_Rodada
	
	INSERT INTO GanhadoresRodada (Id_Rodada,Cd_Jogada,Cd_Jogador,Cd_Cartela, Vl_Premio) 
	SELECT @ID_Rodada, 11, Cd_Jogador, Cd_Cartela, @Vl
	From Cartelas  Where Qt_LinhasFechadas = 3
	
	If @BolaNum <= @Qt_BolaMaxima
		--Saiu o Acumulado
		Begin
		INSERT INTO GanhadoresRodada (Id_Rodada,Cd_Jogada,Cd_Jogador,Cd_cartela, Vl_Premio) 
		SELECT @ID_Rodada, 90, Cd_Jogador, Cd_Cartela, @VlAcumulado
		From Cartelas 
		Where Qt_BolasTotal = 15
		
		-- Zera o valor do Acumulado
		UPDATE Rodada_Config SET Vl_Acumulado = 0
		End
	
	
	UPDATE Rodadas SET Qt_BolasBingo = @BolaNum WHERE ID_Rodada = @ID_Rodada
	
	Select @Fl_BateuJogo = -1

	End
   END




If @StatusRodada = 10 -- Jogando para *** LINHA ***
   BEGIN
   Select Top 1 @Cartela = Convert(char(6), Cd_Cartela) + 
			    Convert(char(2), Bola01) +  
			    Convert(char(2), Bola02) +  
			    Convert(char(2), Bola03) +  
			    Convert(char(2), Bola04) +  
			    Convert(char(2), Bola05) +  
			    Convert(char(2), Bola06) +  
			    Convert(char(2), Bola07) +  
			    Convert(char(2), Bola08) +  
			    Convert(char(2), Bola09) +  
			    Convert(char(2), Bola10) +  
			    Convert(char(2), Bola11) +  
			    Convert(char(2), Bola12) +  
			    Convert(char(2), Bola13) +  
			    Convert(char(2), Bola14) +  
			    Convert(char(2), Bola15) +
			    Convert(char(10), Sorteado)
   From Cartelas Where Not Cd_Jogador is Null Order By Qt_BolasLinhaProvavel Desc, Qt_BolasTotal desc

   If Not Exists(Select Cd_Cartela From Cartelas Where Qt_BolasLinhaProvavel = 5)
	Select @Qt_JogadoresParaBater = Count(Cd_Cartela) From Cartelas Where Qt_BolasLinhaProvavel = 4
   Else
	Begin --saiu o prêmio Linha
	Select @Qt_JogadoresParaBater = -1
	
	-- Insere na tabela os ganhadores da rodada.
	Select @Vl = Vl_Linha / (Select Count(*) From Cartelas Where Qt_BolasLinhaProvavel = 5 and RTrim(Cd_Jogador) <> '')
	From Rodadas Where ID_Rodada = @ID_Rodada
	
	
	INSERT INTO GanhadoresRodada (Id_Rodada,Cd_Jogada,Cd_Jogador,Cd_cartela, Vl_Premio) 
	Select @ID_Rodada, 10, Cd_Jogador, Cd_Cartela, @Vl From Cartelas 
	Where Qt_BolasLinhaProvavel = 5 and RTrim(Cd_Jogador) <> ''
	
	
	UPDATE Rodadas SET Qt_BolasLinha = @BolaNum WHERE ID_Rodada = @ID_Rodada
	
	Select @Fl_BateuJogo = -1
	End

   END
       
       


Select @FimRodada = 0 


If @Fl_BateuJogo = -1
   Begin
   -- Verifica se há próxima jogada
   If Exists(Select Cd_Jogada From Rodada_Jogadas Where ID_Rodada = @ID_Rodada and Fl_Jogou = 0 and Cd_Jogada <> 255)
	begin
	Select @FimRodada = 0 -- Ainda não terminou a rodada
	
--	Declare @Cd_Jogada int
	Select Top 1 @Cd_Jogada = Cd_Jogada From Rodada_Jogadas Where ID_Rodada = @ID_Rodada and Fl_Jogou = 0 and Cd_Jogada <> 255 Order By Ordem

	UPDATE Rodadas SET StatusRodada = @Cd_Jogada
	Where ID_Rodada = @ID_Rodada
	end
   Else
	begin
	Select @FimRodada = -1 -- FIM DA RODADA

	Select @Cd_Jogada = 255
	UPDATE Rodadas SET StatusRodada = 255
	Where ID_Rodada = @ID_Rodada
	end
   
   
   -- Marca a próxima jogada
   UPDATE Rodada_Jogadas SET Fl_Jogou = -1 Where ID_Rodada = @ID_Rodada and Cd_Jogada = @Cd_Jogada
   End -- FIM DO -> If @Fl_BateouJogo = -1



If  @Qt_JogadoresParaBater is Null 
    Select @Qt_JogadoresParaBater = -1

If  @Cartela is Null 
    Select @Cartela = ''

If @Cd_Jogada is Null
    Select @Cd_Jogada = @StatusRodada
GO

-- AUD-998-PROC: sp_NovaRodada
-- Original file SHA-256: 98670259a0c417eb5617c236c00503245484724c09bfe12862c8188dc02c13d3
-- Database: dbBingo
-- Schema: dbo
-- Object: sp_NovaRodada
-- Type: SQL_STORED_PROCEDURE
-- Encrypted: 0

CREATE PROCEDURE [dbo].[sp_NovaRodada] @Cd_Rodada integer, @Dt_IniSorteio datetime AS


Declare @Dt_IniRodada datetime
Select @Dt_IniRodada = getDate()

IF @Cd_Rodada = 0
	BEGIN
	DECLARE @Dt_UltimaRodada datetime
	/* Select @Cd_Rodada = Max(Cd_Rodada) From Rodadas Where DateDiff(dy, @Dt_IniRodada, Dt_IniRodada) = 0 */
	Select Top 1 @Cd_Rodada = Cd_Rodada, @Dt_UltimaRodada = Dt_IniRodada From Rodadas Order by ID_rodada Desc
	
	If DateDiff(dy, @Dt_IniRodada, @Dt_UltimaRodada) <> 0
	   Select @Cd_Rodada = 0
	
	/*  Year(Dt_IniRodada) = Year(@Dt_IniRodada) and Month(Dt_IniRodada) = Month(@Dt_IniRodada) and Day(Dt_IniRodada) = Day(@Dt_IniRodada) */
	If @Cd_Rodada is Null
	   Select @Cd_Rodada = 1
	else
	   Select @Cd_Rodada =  @Cd_Rodada + 1
	
	END


Declare @Vl_Cartela money
Declare @Vl_Linha money
Declare @Vl_Bingo money
Declare @Vl_SuperBingo money
Declare @Vl_Acumulado money
Declare @Qt_BolaMaxima tinyint
Declare @TipoSerie tinyint
Declare @Qt_CartJogador int
Declare @Fl_ValorPremioFixo smallint
Declare @TipoRodada tinyint
Select @Vl_Cartela = Vl_Cartela, @Vl_Linha = Vl_Linha, @Vl_Bingo = Vl_Bingo, 
           @Vl_SuperBingo = Vl_SuperBingo, @Vl_Acumulado = Vl_Acumulado, 
           @Qt_BolaMaxima = Qt_BolaMaxima, @TipoSerie = TipoSerie, @Qt_CartJogador = Qt_CartJogador,
           @Fl_ValorPremioFixo = Fl_ValorPremioFixo, @TipoRodada = TipoRodada 
From Rodada_Config

If @TipoRodada = 0 /* Rodada de Teste */
   Begin
       Select @Vl_Cartela = 0, @Vl_Linha = 0, @Vl_Bingo = 0, @Vl_Acumulado = 0, @Qt_BolaMaxima= 0
   End
If @TipoRodada = 1 /* Rodada Especial - Sem custo das cartelas e com prêmio fixo (obtido da Config) */
   Begin
       Select @Vl_Cartela = 0, @Vl_Acumulado = 0, @Qt_BolaMaxima= 0
   End

INSERT INTO Rodadas (Dt_IniRodada, Cd_Rodada, Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado, Fl_ValorPremioFixo, Qt_CartJogador, Dt_IniSorteio, TipoRodada, Qt_BolaMaxima) 
                        VALUES (@Dt_IniRodada, @Cd_Rodada, @Vl_Cartela, @Vl_Linha, @Vl_Bingo, @Vl_Acumulado, @Fl_ValorPremioFixo, @Qt_CartJogador, @Dt_IniSorteio, @TipoRodada, @Qt_BolaMaxima)


-- Caso tenha saltado programações deverá marcar como não ocorrida
UPDATE Programacao SET Situacao = 2 WHERE Data < @Dt_IniSorteio and Situacao <> 4
GO

-- AUD-998-PROC: sp_AtuConfigRodadaEmVenda
-- Original file SHA-256: d43b99a6d7929059053ddcd26d627df91b2a696dd2789cf31d9f0f226e935fc7
-- Database: dbBingo
-- Schema: dbo
-- Object: sp_AtuConfigRodadaEmVenda
-- Type: SQL_STORED_PROCEDURE
-- Encrypted: 0

CREATE Procedure [dbo].[sp_AtuConfigRodadaEmVenda]
AS

Declare @Vl_Cartela money
Declare @Vl_Linha money
Declare @Vl_Bingo money
Declare @Vl_SuperBingo money
Declare @Vl_Acumulado money
Declare @Qt_BolaMaxima tinyint
Declare @TipoSerie tinyint
Declare @Qt_CartJogador int
Declare @Fl_ValorPremioFixo smallint
Declare @TipoRodada tinyint


Select @Vl_Cartela = Vl_Cartela, @Vl_Linha = Vl_Linha, @Vl_Bingo = Vl_Bingo, 
       @Vl_SuperBingo = Vl_SuperBingo, @Vl_Acumulado = Vl_Acumulado, 
       @Qt_BolaMaxima = Qt_BolaMaxima, @TipoSerie = TipoSerie, @Qt_CartJogador = Qt_CartJogador,
       @Fl_ValorPremioFixo = Fl_ValorPremioFixo, @TipoRodada = TipoRodada 
From Rodada_Config


If @TipoRodada = 0 /* Rodada de Teste */
   Begin
       Select @Vl_Cartela = 0, @Vl_Linha = 0, @Vl_Bingo = 0, @Vl_Acumulado = 0, @Qt_BolaMaxima= 0
   End

If @TipoRodada = 1 /* Rodada Especial - Sem custo das cartelas e com prêmio fixo (obtido da Config) */
   Begin
       Select @Vl_Cartela = 0, @Vl_Acumulado = 0, @Qt_BolaMaxima= 0
   End



UPDATE Rodadas 
Set Vl_Cartela = @Vl_Cartela, Vl_Linha = @Vl_Linha, Vl_Bingo = @Vl_Bingo, 
    Fl_ValorPremioFixo = @Fl_ValorPremioFixo, 
    Qt_CartJogador = @Qt_CartJogador, 
    TipoRodada = @TipoRodada, Qt_BolaMaxima = @Qt_BolaMaxima
WHERE ID_Rodada =  (Select Max(ID_Rodada) From Rodadas)
GO

-- AUD-998-PROC: sp_InterrompeRodada
-- Original file SHA-256: 7ab879e925928602e8d3da1078d36e8e27e346d932b5279d395ffba51b8a1038
-- Database: dbBingo
-- Schema: dbo
-- Object: sp_InterrompeRodada
-- Type: SQL_STORED_PROCEDURE
-- Encrypted: 0

CREATE PROCEDURE [dbo].[sp_InterrompeRodada] @ID_Rodada int
AS

--finaliza a rodada atual em jogo.
UPDATE Rodadas SET StatusRodada = 255, Fl_Interrompida = -1, Dt_FimRodada = getDate() Where ID_Rodada = @ID_Rodada

--Desabilita a Pré-venda para que a página do jogo não fique aparentemente congelada até que se inicie outra rodada
Update Rodada_Config  Set Fl_HabilitarPreVenda = 0 

--Atualiza todos os jogos da rodada atual com se já tivessem sido jogados, menos a 'finalização da rodada.
UPDATE Rodada_Jogadas Set Fl_Jogou = -1 Where ID_Rodada = @ID_Rodada and Cd_Jogada <> 255
GO

-- AUD-998-PROC: sp_CompraMeta
-- Original file SHA-256: 00395d0d7ec05b0afc8f9825ed87193824c11ddcaa122bf47d2fce32444e59ce
-- Database: dbBingo
-- Schema: dbo
-- Object: sp_CompraMeta
-- Type: SQL_STORED_PROCEDURE
-- Encrypted: 0

CREATE PROCEDURE [dbo].[sp_CompraMeta] 
AS
Declare @StatusRodada int
Declare @Fl_ValorPremioFixo smallint
Select Top 1 @StatusRodada = StatusRodada, @Fl_ValorPremioFixo = Fl_ValorPremioFixo From Rodadas Order By ID_Rodada Desc
If @Fl_ValorPremioFixo = 0 
BEGIN
/* nao é rodada real, pode efetivar compra para os fictícios */
Declare @Ordem varchar(30)
Select @Ordem = Convert(int, ((7 - 1 + 1) * RAND()))
Declare @Cd_Jogador int 
Declare @Qt_LimiteCartela int
If @StatusRodada < 10 
	/* A venda está em andamento */
	Begin
	Select @Qt_LimiteCartela = Qt_CartJogador From Rodada_Config
	If @Ordem = 1
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From Cartelas Where Not Cd_Jogador is Null)
		Order By Creditos
	Else
	If @Ordem = 2
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From Cartelas Where Not Cd_Jogador is Null)
		Order By Apelido	
	Else
	If @Ordem = 3
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From Cartelas Where Not Cd_Jogador is Null)
		Order By Cd_Jogador
	Else
	If @Ordem = 4
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From Cartelas Where Not Cd_Jogador is Null)
		Order By Senha
	Else
	If @Ordem = 6
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From Cartelas Where Not Cd_Jogador is Null)
		Order By Apelido Desc
	Else
	If @Ordem = 7
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From Cartelas Where Not Cd_Jogador is Null)
		Order By Creditos Desc, Senha Desc
	else
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From Cartelas Where Not Cd_Jogador is Null)
	End
Else
	Begin
	Select @Qt_LimiteCartela = Qt_CartJogador From PreVenda_Config Where Cd_PreVenda = 0
	If @Ordem = 1
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From PreVenda Where Cd_PreVenda = 0)
		Order By Creditos
	Else
	If @Ordem = 2
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From PreVenda Where Cd_PreVenda = 0)
		Order By Apelido	
	Else
	If @Ordem = 3
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From PreVenda Where Cd_PreVenda = 0)
		Order By Cd_Jogador
	Else
	If @Ordem = 4
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From PreVenda Where Cd_PreVenda = 0)
		Order By Senha
	Else
	If @Ordem = 6
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From PreVenda Where Cd_PreVenda = 0)
		Order By Apelido Desc
	Else
	If @Ordem = 7
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From PreVenda Where Cd_PreVenda = 0)
		Order By Creditos Desc, Senha Desc
	Else
		Select Top 1 @Cd_Jogador = Jogador.Cd_Jogador
		From Jogador Where   ExibeInfo = -1 and  Not Cd_Jogador in (Select Cd_Jogador From PreVenda Where Cd_PreVenda = 0)
	End
Declare @QtMin int, @QtMax int
/* Select @QtMin = 2, @QtMax = @Qt_LimiteCartela */
Select @QtMin = 1, @QtMax = 5
Declare @IndiceQt int, @Qt_CartelaCompra int
Select @IndiceQt = Convert(int, ((@QtMax - @QtMin + 1) * RAND()))
Select @Qt_CartelaCompra = Case @IndiceQt	When 0 Then 0
						When 1 Then 2 
						When 2 Then 4 
						When 3 Then 6
						When 4 Then 8
						When 5 Then 12 End
Declare @Qt_Atual int
If @StatusRodada< 10 
	Select @Qt_Atual = COUNT(*) FROM Cartelas WHERE Cd_Jogador = @Cd_Jogador
Else
	Select @Qt_Atual = Sum(Qt_Cartela) FROM PreVenda WHERE Cd_PreVenda = 0 and Cd_Jogador = @Cd_Jogador
If @Qt_Atual + @Qt_CartelaCompra > @Qt_LimiteCartela
	Begin
	If @Qt_Atual < @Qt_LimiteCartela
	   Select @Qt_CartelaCompra = @Qt_LimiteCartela - @Qt_Atual
	Else
	   /* Excedeu o limite permitido */
	   Select @Qt_CartelaCompra = 0
	End
If @Qt_CartelaCompra >0 
	Begin
	execute sp_CompraCartelas @Cd_Jogador, @Qt_CartelaCompra 
	End
END
GO

-- AUD-998-PROC: sp_EfetivaCompraCartelas
-- Original file SHA-256: dce2f2ff2a8bdbe5f1281fdd1cebdd00c97357296ed9fa651350ea532e07722f
-- Database: dbBingo
-- Schema: dbo
-- Object: sp_EfetivaCompraCartelas
-- Type: SQL_STORED_PROCEDURE
-- Encrypted: 0

CREATE PROCEDURE [dbo].[sp_EfetivaCompraCartelas] @Cd_Jogador int, @Qt int, @Fl_VendaAntecipada int, @Fl_ProcessandoPreReserva int
AS

IF @Cd_Jogador <> 0
	BEGIN
	Declare @Creditos as int
	Select @Creditos = Creditos From Jogador Where Cd_Jogador = @Cd_Jogador


	Declare @Qt_LimiteCartela int
	Declare @Qt_Jogador int
	Declare @Qt_Disponivel int
	Declare @Qt_Faltante int
	Declare @Ultima int
	Declare @StatusRodada int, @ID_Rodada int

	If @Creditos > 0 or @Fl_VendaAntecipada = -1
		--verifica se o jogador possui créditos ou em caso de processamento da venda antecipada os créditos já sairam da conta dele
		BEGIN
		Select Top 1 @StatusRodada = StatusRodada, @Id_Rodada = ID_Rodada From Rodadas Order By ID_Rodada Desc
		
		If @StatusRodada = 0 and @Fl_ProcessandoPreReserva = 0  -- Está procesando a pré-reserva, deverá aguardar alguns instantes
			Begin
			Declare @HrIni smalldatetime
			Select @HrIni = getDate()
			WHILE @StatusRodada = 0
				begin
				Select Top 1 @StatusRodada = StatusRodada From Rodadas Order By ID_Rodada Desc
				
				If DateDiff(mi, @HrIni, getDate()) >1 /* espera até um minuto a mais para sair do Status - pré-venda */
					CONTINUE
				end
			End
		
		If @StatusRodada < 10 -- A venda está em andamento
			Begin
		             /* OBS.: Se o Status da Rodada for 0 significa que está processando a pre-venda,             */
			/*           deverá haver tratamento na página, para nao efetivar a compra nesse momento,  */
			/*           pois aqui na stored será considerada como venda normal, já que é chamada pelo */
			/*           programa do servidor                                                                                                */
			Select @Qt_LimiteCartela = Qt_CartJogador From Rodada_Config
			Select @Qt_Jogador = Count(*) From Cartelas Where Cd_Jogador = @Cd_Jogador
			Select @Qt_Disponivel = Count(*) From Cartelas Where Cd_Jogador is Null
			If @Qt_Jogador is Null
				Select @Qt_Jogador = 0
			If @Qt_Disponivel is Null
				Select @Qt_Disponivel = 0
			If @Qt_Jogador < @Qt_LimiteCartela
				Begin /* Só efetiva a compra caso o jogador ainda nao tenha reservado o limite máximo de cartelas por rodada */
				If @Qt + @Qt_Jogador > @Qt_LimiteCartela
					begin
					Select @Qt = @Qt_LimiteCartela - @Qt_Jogador
					end
				If @Qt_Disponivel >= @Qt 
					Select @Qt_Faltante = 0
				Else
					begin
					Select @Qt = @Qt_Disponivel
					Select @Qt_Faltante = @Qt - @Qt_Disponivel
					end
	        			
				If @Qt > @Creditos and @Fl_VendaAntecipada <> -1  /* Está tentando jogar mais cartelas do que os créditos que possue */
					Select @Qt = @Creditos
	        			
				INSERT INTO CartelasVendidas (UltimoJogador, UltimaQtVendida, ID_Rodada, Qt_Faltante, Fl_VendaAntecipada)
				VALUES (@Cd_Jogador, @Qt, @ID_Rodada, @Qt_Faltante, @Fl_VendaAntecipada)
				End
			End
		Else /* Pré-venda */
			Begin
			Declare @Qt_Antecipada int, @ID_Programacao int
			
			Select @Qt_LimiteCartela = Qt_CartJogador From PreVenda_Config Where Cd_PreVenda = 0
			Select @Qt_Jogador = Sum(Qt_Cartela) From PreVenda Where Cd_PreVenda = 0 and Cd_Jogador = @Cd_Jogador
			Select @Qt_Disponivel = Sum(Qt_Cartela) From PreVenda Where Cd_PreVenda = 0
			If @Qt_Jogador is Null
				Select @Qt_Jogador = 0
			If @Qt_Disponivel is Null
				Select @Qt_Disponivel = 0
			If @Qt_Jogador < @Qt_LimiteCartela
				Begin /* Só efetiva a compra caso o jogador ainda nao tenha reservado o limite máximo de cartelas por rodada */
				If @Qt + @Qt_Jogador > @Qt_LimiteCartela
					begin
					Select @Qt = @Qt_LimiteCartela - @Qt_Jogador
					end
				If @Qt_Disponivel is Null
					Select @Qt_Disponivel = 24000
				Else
					Select @Qt_Disponivel = 24000 - @Qt_Disponivel
				
				If @Qt_Disponivel >= @Qt 
					Select @Qt_Faltante = 0
				Else
					begin
					Select @Qt = @Qt_Disponivel
					Select @Qt_Faltante = @Qt - @Qt_Disponivel
					end
				
				If @Qt > @Creditos /* Está tentando jogar mais cartelas do que os créditos que possue */
					Select @Qt = @Creditos
				
				INSERT INTO PreVenda (Cd_PreVenda, Cd_Jogador, Qt_Cartela) VALUES (0, @Cd_Jogador, @Qt)
				End
			End
		END
	END
GO
