$ErrorActionPreference = 'Stop'
$sqlcmd = 'C:\Program Files\Microsoft SQL Server\100\Tools\Binn\SQLCMD.EXE'
$database = 'dbBingo'
$triggerScript = Join-Path $PSScriptRoot '..\SQL\scripts\triggers_downstream_subset_dbBingo.sql'
$temp = Join-Path $env:TEMP ('sorteio-downstream-triggers-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $temp -Force | Out-Null
$testSql = Join-Path $temp 'downstream.sql'
$dropSql = Join-Path $temp 'drop.sql'
$out = Join-Path $temp 'downstream.out'
$dropOut = Join-Path $temp 'drop.out'
$success = $false
$version = & $sqlcmd -S localhost -E -d master -b -h -1 -W -s '|' -Q "SET NOCOUNT ON; SELECT CONVERT(varchar(128),SERVERPROPERTY('ProductVersion')) + '|' + CONVERT(varchar(128),SERVERPROPERTY('ProductLevel'));"
if ($LASTEXITCODE -ne 0 -or -not (($version -join [Environment]::NewLine) -match '10\.50\..*SP3')) { throw "Expected SQL Server 2008 R2 SP3: $version" }
$preflight = & $sqlcmd -S localhost -E -d $database -b -h -1 -W -s '|' -Q "SET NOCOUNT ON; SELECT 'TRIGGERS',COUNT(*) FROM sys.triggers WHERE parent_class=1; SELECT 'JOGADOR',COUNT(*) FROM dbo.Jogador; SELECT 'CARTELAS',COUNT(*) FROM dbo.Cartelas; SELECT 'CARTELASVENDIDAS',COUNT(*) FROM dbo.CartelasVendidas; SELECT 'RODADAS',COUNT(*) FROM dbo.Rodadas; SELECT 'PROGRAMACAO',COUNT(*) FROM dbo.Programacao; SELECT 'PREMIOSGANHOS',COUNT(*) FROM dbo.PremiosGanhos; SELECT 'LOGCONTA',COUNT(*) FROM dbo.LogContaPremiacao; SELECT 'CONTACORRENTE',COUNT(*) FROM dbo.ContaCorrente; SELECT 'RODADA_JOGADORES',COUNT(*) FROM dbo.Rodada_Jogadores;"
if ($LASTEXITCODE -ne 0 -or ($preflight -join '|') -notmatch 'TRIGGERS\|0') { throw "dbBingo preflight failed: $preflight" }
foreach ($table in @('JOGADOR','CARTELAS','CARTELASVENDIDAS','RODADAS','PROGRAMACAO','PREMIOSGANHOS','LOGCONTA','CONTACORRENTE','RODADA_JOGADORES')) {
    if (($preflight -join '|') -notmatch ($table + '\|0')) { throw "dbBingo table not empty: $table" }
}
$drop = @'
IF OBJECT_ID(N'dbo.tr_AtualizaVendidas',N'TR') IS NOT NULL DROP TRIGGER dbo.tr_AtualizaVendidas;
IF OBJECT_ID(N'dbo.tr_Premiacao',N'TR') IS NOT NULL DROP TRIGGER dbo.tr_Premiacao;
IF OBJECT_ID(N'dbo.tr_SacaPremiacao',N'TR') IS NOT NULL DROP TRIGGER dbo.tr_SacaPremiacao;
'@
[IO.File]::WriteAllText($dropSql,$drop,[Text.Encoding]::ASCII)
try {
    & $sqlcmd -S localhost -E -d $database -b -i $triggerScript
    if ($LASTEXITCODE -ne 0) { throw 'Could not install downstream trigger subset' }
    $sql = @'
SET NOCOUNT ON;
DECLARE @PlayerId int,@ProgramId int,@RoundId int,@CardId int;
DECLARE @Credit money,@Prize money,@NetPrize money,@PrizeAfterPremiation money,@RoundPlayers int,@RoundCards int,@FirstCard int,@LastCard int;
DECLARE @SaleCount int,@SaleLastCard int,@LedgerCount int,@LedgerType int,@LedgerQuantity int;
DECLARE @RoundPlayerCount int,@RoundPlayerFirst int,@RoundPlayerLast int,@PrizeCount int,@WithdrawStatus int;
BEGIN TRY
    BEGIN TRANSACTION;
    INSERT INTO dbo.Jogador (NOME,APELIDO,SENHA,EMAIL,CREDITOS,PREMIOS,PremioLiquido)
    VALUES ('SORTEIO TEST','TESTONLY','SYNTHETIC-TEST-ONLY','test@example.invalid',100,0,0);
    SET @PlayerId=CONVERT(int,SCOPE_IDENTITY());

    INSERT INTO dbo.Programacao (Data,TipoRodada,Fl_HabilitarPreVenda,Fl_HabilitarVendaAntecipada,Fl_Estornada,Situacao)
    VALUES (CONVERT(smalldatetime,GETDATE()),0,0,0,0,0);
    SET @ProgramId=CONVERT(int,SCOPE_IDENTITY());

    INSERT INTO dbo.Rodadas
        (Dt_IniRodada,Dt_IniSorteio,Cd_Rodada,Qt_Jogadores,Qt_Cartelas,
         Qt_BolaMaxima,Qt_BolaSuperBingo,CartInicial,CartFinal,
         Vl_Cartela,Vl_Linha,Vl_Bingo,Vl_Acumulado,Vl_SuperBingo,
         Qt_BolasLinha,Qt_BolasBingo,StatusRodada,Vl_Serie,TipoSerie,
         Qt_CartJogador,TipoRodada,Fl_Interrompida,ID_Programacao)
    VALUES
        (GETDATE(),GETDATE(),990030,0,0,90,90,0,0,1,1,1,0,0,0,0,0,1,0,1,0,0,@ProgramId);
    SET @RoundId=CONVERT(int,SCOPE_IDENTITY());

    INSERT INTO dbo.Cartelas
        (Bola01,Bola02,Bola03,Bola04,Bola05,Bola06,Bola07,Bola08,
         Bola09,Bola10,Bola11,Bola12,Bola13,Bola14,Bola15,Bola16,
         Sorteado,Qt_BolasLinha1,Qt_BolasLinha2,Qt_BolasLinha3,
         Qt_BolasLinhaProvavel,Qt_LinhasFechadas,Qt_BolasTotal,Cd_Jogador)
    VALUES (7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,0,0,0,0,0,0,0,NULL);
    SET @CardId=CONVERT(int,SCOPE_IDENTITY());

    DISABLE TRIGGER tr_AtualizaVendidas ON dbo.CartelasVendidas;
    INSERT INTO dbo.CartelasVendidas (UltimaCartela,UltimoJogador,UltimaQtVendida,Fl_VendaAntecipada,ID_Rodada)
    VALUES (@CardId-1,0,0,0,@RoundId);
    ENABLE TRIGGER tr_AtualizaVendidas ON dbo.CartelasVendidas;

    INSERT INTO dbo.CartelasVendidas (UltimoJogador,UltimaQtVendida,Fl_VendaAntecipada,ID_Rodada)
    VALUES (@PlayerId,1,0,@RoundId);

    SELECT @Credit=CREDITOS,@Prize=PREMIOS,@NetPrize=PremioLiquido FROM dbo.Jogador WHERE CD_JOGADOR=@PlayerId;
    SELECT @RoundPlayers=Qt_Jogadores,@RoundCards=Qt_Cartelas,@FirstCard=CartInicial,@LastCard=CartFinal FROM dbo.Rodadas WHERE ID_Rodada=@RoundId;
    SELECT @SaleCount=COUNT(*),@SaleLastCard=MAX(UltimaCartela) FROM dbo.CartelasVendidas WHERE UltimoJogador=@PlayerId AND UltimaQtVendida=1;
    SELECT @LedgerCount=COUNT(*),@LedgerType=MAX(Cd_TipoMovimento),@LedgerQuantity=MAX(Qt_Cartela) FROM dbo.ContaCorrente WHERE Cd_Jogador=@PlayerId;
    SELECT @RoundPlayerCount=COUNT(*),@RoundPlayerFirst=MIN(CartIni),@RoundPlayerLast=MAX(CartFim) FROM dbo.Rodada_Jogadores WHERE ID_Rodada=@RoundId AND Cd_Jogador=@PlayerId;

    INSERT INTO dbo.PremiosGanhos (ID_Rodada,Cd_Jogador,Cd_Jogada,Vl_Premio)
    VALUES (@RoundId,@PlayerId,11,12.345);
    SELECT @Prize=PREMIOS FROM dbo.Jogador WHERE CD_JOGADOR=@PlayerId;
    SET @PrizeAfterPremiation=@Prize;
    SELECT @PrizeCount=COUNT(*) FROM dbo.PremiosGanhos WHERE ID_Rodada=@RoundId AND Cd_Jogador=@PlayerId;

    INSERT INTO dbo.LogContaPremiacao (Cd_Jogador,Dt_Movimentacao,TipoOperacao,Valor,Vl_Solicitado)
    VALUES (@PlayerId,GETDATE(),4,10,10);
    SELECT @WithdrawStatus=MAX(Status) FROM dbo.LogContaPremiacao WHERE Cd_Jogador=@PlayerId;
    SELECT @Prize=PREMIOS,@NetPrize=PremioLiquido FROM dbo.Jogador WHERE CD_JOGADOR=@PlayerId;

    SELECT 'SALE',@Credit,@RoundPlayers,@RoundCards,@FirstCard,@LastCard,@SaleCount,@SaleLastCard,@LedgerCount,@LedgerType,@LedgerQuantity,@RoundPlayerCount,@RoundPlayerFirst,@RoundPlayerLast;
    SELECT 'PRIZE',@PrizeCount,@PrizeAfterPremiation;
    SELECT 'WITHDRAW',@WithdrawStatus,@Prize,@NetPrize;

    IF @Credit<>99 OR @RoundPlayers<>1 OR @RoundCards<>1 OR @FirstCard<>@CardId OR @LastCard<>@CardId
       OR @SaleCount<>1 OR @SaleLastCard<>@CardId OR @LedgerCount<>1 OR @LedgerType<>11 OR @LedgerQuantity<>-1
       OR @RoundPlayerCount<>1 OR @RoundPlayerFirst<>@CardId OR @RoundPlayerLast<>@CardId
        RAISERROR('tr_AtualizaVendidas assertion failed',16,1);
    IF @PrizeCount<>1 OR @PrizeAfterPremiation<>12.35
        RAISERROR('tr_Premiacao assertion failed',16,1);
    IF @WithdrawStatus<>2 OR @Prize<>2.35 OR @NetPrize<>0
        RAISERROR('tr_SacaPremiacao assertion failed',16,1);

    ROLLBACK TRANSACTION;
    SELECT 'POST_ROLLBACK',
      (SELECT COUNT(*) FROM dbo.Jogador),
      (SELECT COUNT(*) FROM dbo.Cartelas),
      (SELECT COUNT(*) FROM dbo.CartelasVendidas),
      (SELECT COUNT(*) FROM dbo.Rodadas),
      (SELECT COUNT(*) FROM dbo.Programacao),
      (SELECT COUNT(*) FROM dbo.PremiosGanhos),
      (SELECT COUNT(*) FROM dbo.LogContaPremiacao),
      (SELECT COUNT(*) FROM dbo.ContaCorrente),
      (SELECT COUNT(*) FROM dbo.Rodada_Jogadores);
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    DECLARE @ErrorMessage nvarchar(4000);
    SET @ErrorMessage=ERROR_MESSAGE();
    RAISERROR('%s',16,1,@ErrorMessage);
END CATCH;
'@
    [IO.File]::WriteAllText($testSql,$sql,[Text.Encoding]::ASCII)
    & $sqlcmd -S localhost -E -d $database -b -h -1 -W -s '|' -i $testSql -o $out
    if ($LASTEXITCODE -ne 0) { throw "Downstream trigger test failed: $(Get-Content $out -Raw)" }
    $result=Get-Content $out -Raw
    $lines=@($result -split "`r?`n" | Where-Object { $_.Trim() })
    $saleLine=$lines | Where-Object { $_.StartsWith('SALE|') } | Select-Object -First 1
    $prizeLine=$lines | Where-Object { $_.StartsWith('PRIZE|') } | Select-Object -First 1
    $withdrawLine=$lines | Where-Object { $_.StartsWith('WITHDRAW|') } | Select-Object -First 1
    $rollbackLine=$lines | Where-Object { $_.StartsWith('POST_ROLLBACK|') } | Select-Object -First 1
    $sale=$saleLine.Split('|'); $prize=$prizeLine.Split('|'); $withdraw=$withdrawLine.Split('|'); $rollback=$rollbackLine.Split('|')
    if ($sale.Count -ne 14 -or $sale[1] -ne '99.0000' -or $sale[2] -ne '1' -or $sale[3] -ne '1' -or $sale[4] -ne $sale[5] -or $sale[6] -ne '1' -or $sale[7] -ne $sale[4] -or $sale[8] -ne '1' -or $sale[9] -ne '11' -or $sale[10] -ne '-1' -or $sale[11] -ne '1' -or $sale[12] -ne $sale[4] -or $sale[13] -ne $sale[4]) { throw "tr_AtualizaVendidas output mismatch: $result" }
    if ($prize.Count -ne 3 -or $prize[1] -ne '1' -or $prize[2] -ne '12.3500') { throw "tr_Premiacao output mismatch: $result" }
    if ($withdraw.Count -ne 4 -or $withdraw[1] -ne '2' -or $withdraw[2] -ne '2.3500' -or $withdraw[3] -ne '0.0000') { throw "tr_SacaPremiacao output mismatch: $result" }
    if ($rollback.Count -ne 10 -or @($rollback[1..9] | Where-Object { $_ -ne '0' }).Count -ne 0) { throw "Downstream trigger rollback did not clean fixture: $result" }
    $report=[ordered]@{
        status='PASS_SQLSERVER2008R2_DOWNSTREAM_SALES_AND_PRIZE_TRIGGERS'
        server_version=($version -join '').Trim()
        database=$database
        tr_AtualizaVendidas='assigned card range, updated round and player counters, debited one credit, and inserted ContaCorrente/Rodada_Jogadores'
        tr_Premiacao='rounded 12.345 to 12.35 and added it to Jogador.Premios'
        tr_SacaPremiacao='TipoOperacao=4 marked request status 2 and reduced prize balance from 12.35 to 2.35 without invoking credit-conversion procedures'
        all_fixture_state_rolled_back=$true
        dbBingo_origem_2004_accessed=$false
    }
    $report | ConvertTo-Json -Depth 5 | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot 'sql2008r2-downstream-sales-prize-triggers-smoke.json')
    $report | ConvertTo-Json -Depth 5
    $success=$true
}
finally {
    try {
        & $sqlcmd -S localhost -E -d $database -b -i $dropSql -o $dropOut 2>$null
        $remaining=& $sqlcmd -S localhost -E -d $database -b -h -1 -W -s '|' -Q "SET NOCOUNT ON; SELECT COUNT(*) FROM sys.triggers WHERE parent_class=1;"
        if($LASTEXITCODE -eq 0 -and ($remaining -join '').Trim() -eq '0'){Write-Output 'user_triggers_after_cleanup=0'}else{Write-Output "CLEANUP_TRIGGER_WARNING=$remaining"}
    } catch { Write-Output "CLEANUP_WARNING=$($_.Exception.Message)" }
    if($success){Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue}else{Write-Output "DEBUG_SQL_FILES=$temp"}
}
