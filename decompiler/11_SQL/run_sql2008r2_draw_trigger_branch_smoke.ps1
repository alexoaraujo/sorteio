$ErrorActionPreference = 'Stop'
$sqlcmd = 'C:\Program Files\Microsoft SQL Server\100\Tools\Binn\SQLCMD.EXE'
$database = 'dbBingo'
$triggerScript = Join-Path $PSScriptRoot '..\SQL\scripts\triggers_draw_subset_dbBingo.sql'
$temp = Join-Path $env:TEMP ('sorteio-trigger-branches-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $temp -Force | Out-Null
$testSql = Join-Path $temp 'trigger-branches.sql'
$dropSql = Join-Path $temp 'drop.sql'
$out = Join-Path $temp 'trigger-branches.out'
$dropOut = Join-Path $temp 'drop.out'
$success = $false
$version = & $sqlcmd -S localhost -E -d master -b -h -1 -W -s '|' -Q "SET NOCOUNT ON; SELECT CONVERT(varchar(128),SERVERPROPERTY('ProductVersion')) + '|' + CONVERT(varchar(128),SERVERPROPERTY('ProductLevel'));"
if ($LASTEXITCODE -ne 0 -or -not (($version -join [Environment]::NewLine) -match '10\.50\..*SP3')) { throw "Expected SQL Server 2008 R2 SP3: $version" }
$preflight = & $sqlcmd -S localhost -E -d $database -b -h -1 -W -s '|' -Q "SET NOCOUNT ON; SELECT 'TRIGGERS',COUNT(*) FROM sys.triggers WHERE parent_class=1; SELECT 'CONFIG',COUNT(*) FROM dbo.Rodada_Config; SELECT 'RODADAS',COUNT(*) FROM dbo.Rodadas; SELECT 'CARTELAS',COUNT(*) FROM dbo.Cartelas; SELECT 'GANHADORES',COUNT(*) FROM dbo.GanhadoresRodada; SELECT 'AUX',COUNT(*) FROM dbo.CartelasAux;"
if ($LASTEXITCODE -ne 0 -or ($preflight -join '|') -notmatch 'TRIGGERS\|0' -or ($preflight -join '|') -notmatch 'CONFIG\|0' -or ($preflight -join '|') -notmatch 'RODADAS\|0' -or ($preflight -join '|') -notmatch 'CARTELAS\|0' -or ($preflight -join '|') -notmatch 'GANHADORES\|0' -or ($preflight -join '|') -notmatch 'AUX\|0') { throw "dbBingo is not clean for isolated trigger-branch test: $preflight" }

$drop = @'
IF OBJECT_ID(N'dbo.tr_CompraMeta',N'TR') IS NOT NULL DROP TRIGGER dbo.tr_CompraMeta;
IF OBJECT_ID(N'dbo.tr_NovaRodada',N'TR') IS NOT NULL DROP TRIGGER dbo.tr_NovaRodada;
IF OBJECT_ID(N'dbo.tr_Qt_BolasTotal',N'TR') IS NOT NULL DROP TRIGGER dbo.tr_Qt_BolasTotal;
IF OBJECT_ID(N'dbo.tr_CartelasAUX',N'TR') IS NOT NULL DROP TRIGGER dbo.tr_CartelasAUX;
'@
[IO.File]::WriteAllText($dropSql,$drop,[Text.Encoding]::ASCII)

try {
    & $sqlcmd -S localhost -E -d $database -b -i $triggerScript
    if ($LASTEXITCODE -ne 0) { throw 'Could not install draw trigger subset' }
    $sql = @'
SET NOCOUNT ON;
DECLARE @ScheduleDate smalldatetime = CONVERT(smalldatetime,GETDATE());
DECLARE @ProgramId int,@RoundId int,@CardId int;
DECLARE @ProgramAfter int,@TopAfter money;
DECLARE @MetaCount int,@MetaSum money,@MetaMin money,@MetaMax money,@ConfigAccum money;
DECLARE @LineTotal int,@AuxCount int,@AuxLineTotal int;
BEGIN TRY
    BEGIN TRANSACTION;
    INSERT INTO dbo.Rodada_Config
        (Vl_Cartela,Vl_Serie,Vl_Linha,Vl_Bingo,Vl_Acumulado,Vl_SuperBingo,Qt_BolaMaxima,TipoSerie,Qt_CartJogador,Fl_ValorPremioFixo,TipoRodada,Fl_HabilitarPreVenda)
    VALUES (1,1,1,1,100,0,90,0,1,0,0,0);
    INSERT INTO dbo.Programacao
        (Data,TipoRodada,Fl_HabilitarPreVenda,Fl_HabilitarVendaAntecipada,Fl_Estornada,Situacao)
    VALUES (@ScheduleDate,0,0,0,0,0);
    SET @ProgramId=CONVERT(int,SCOPE_IDENTITY());
    INSERT INTO dbo.Rodadas
        (Dt_IniRodada,Dt_IniSorteio,Cd_Rodada,Qt_Jogadores,Qt_Cartelas,
         Qt_BolaMaxima,Qt_BolaSuperBingo,CartInicial,CartFinal,
         Vl_Cartela,Vl_Linha,Vl_Bingo,Vl_Acumulado,Vl_SuperBingo,
         Qt_BolasLinha,Qt_BolasBingo,StatusRodada,Vl_Serie,TipoSerie,
         Qt_CartJogador,TipoRodada,Fl_Interrompida,ID_Programacao)
    VALUES
        (GETDATE(),@ScheduleDate,990028,1,1,90,90,1,1,1,1,1,100,0,0,0,0,1,0,1,0,0,@ProgramId);
    SET @RoundId=CONVERT(int,SCOPE_IDENTITY());
    SELECT @ProgramAfter=ID_Programacao,@TopAfter=Vl_SuperBingo FROM dbo.Rodadas WHERE ID_Rodada=@RoundId;

    UPDATE dbo.Rodadas SET StatusRodada=11 WHERE ID_Rodada=@RoundId;
    INSERT INTO dbo.Cartelas
        (Bola01,Bola02,Bola03,Bola04,Bola05,Bola06,Bola07,Bola08,
         Bola09,Bola10,Bola11,Bola12,Bola13,Bola14,Bola15,Bola16,
         Sorteado,Qt_BolasLinha1,Qt_BolasLinha2,Qt_BolasLinha3,
         Qt_BolasLinhaProvavel,Qt_LinhasFechadas,Qt_BolasTotal,Cd_Jogador)
    VALUES (7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,0,0,0,0,0,0,0,990028);
    SET @CardId=CONVERT(int,SCOPE_IDENTITY());
    INSERT INTO dbo.GanhadoresRodada (ID_Rodada,Cd_Jogada,Cd_Jogador,Cd_Cartela,Vl_Premio)
    VALUES (@RoundId,11,990028,@CardId,100);

    UPDATE dbo.Rodadas SET Qt_BolasBingo=1 WHERE ID_Rodada=@RoundId;
    UPDATE dbo.Rodadas SET StatusRodada=2 WHERE ID_Rodada=@RoundId;
    SELECT @MetaCount=COUNT(*),@MetaSum=SUM(Vl_Premio),@MetaMin=MIN(Vl_Premio),@MetaMax=MAX(Vl_Premio)
    FROM dbo.GanhadoresRodada WHERE ID_Rodada=@RoundId AND Cd_Jogada=12;
    SELECT @ConfigAccum=Vl_Acumulado FROM dbo.Rodada_Config;

    UPDATE dbo.Cartelas SET Qt_BolasLinha1=1 WHERE Cd_Cartela=@CardId;
    SELECT @LineTotal=Qt_BolasTotal FROM dbo.Cartelas WHERE Cd_Cartela=@CardId;
    UPDATE dbo.Rodadas SET StatusRodada=255 WHERE ID_Rodada=@RoundId;
    SELECT @AuxCount=COUNT(*),@AuxLineTotal=MAX(Qt_BolasTotal) FROM dbo.CartelasAux WHERE Cd_Jogador=990028;

    SELECT 'NOVA_RODADA',@ProgramAfter,@ProgramId,@TopAfter;
    SELECT 'COMPRA_META',@MetaCount,@MetaSum,@MetaMin,@MetaMax,@ConfigAccum;
    SELECT 'QT_BOLAS_TOTAL',@LineTotal;
    SELECT 'CARTELAS_AUX',@AuxCount,@AuxLineTotal;

    IF @ProgramAfter<>@ProgramId OR ISNULL(@TopAfter,-1)<>0
        RAISERROR('tr_NovaRodada assertion failed',16,1);
    IF @MetaCount<>2 OR @MetaSum<>100 OR @MetaMin<>0 OR @MetaMax<>100 OR @ConfigAccum<>0
        RAISERROR('tr_CompraMeta assertion failed',16,1);
    IF @LineTotal<>1
        RAISERROR('tr_Qt_BolasTotal assertion failed',16,1);
    IF @AuxCount<>1 OR @AuxLineTotal<>1
        RAISERROR('tr_CartelasAUX assertion failed',16,1);

    ROLLBACK TRANSACTION;
    SELECT 'POST_ROLLBACK',
        (SELECT COUNT(*) FROM dbo.Rodada_Config),
        (SELECT COUNT(*) FROM dbo.Rodadas),
        (SELECT COUNT(*) FROM dbo.Programacao),
        (SELECT COUNT(*) FROM dbo.Cartelas),
        (SELECT COUNT(*) FROM dbo.GanhadoresRodada),
        (SELECT COUNT(*) FROM dbo.CartelasAux);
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
    if ($LASTEXITCODE -ne 0) { throw "Trigger branch assertions failed: $(Get-Content $out -Raw)" }
    $result=Get-Content $out -Raw
    if ($result -notmatch 'NOVA_RODADA\|[0-9]+\|[0-9]+\|0' -or $result -notmatch 'COMPRA_META\|2\|100\.0000\|0\.0000\|100\.0000\|0\.0000' -or $result -notmatch 'QT_BOLAS_TOTAL\|1' -or $result -notmatch 'CARTELAS_AUX\|1\|1' -or $result -notmatch 'POST_ROLLBACK\|0\|0\|0\|0\|0\|0') {
        throw "Unexpected trigger branch result: $result"
    }
    $report=[ordered]@{
        status='PASS_SQLSERVER2008R2_DRAW_TRIGGER_BRANCHES'
        server_version=($version -join '').Trim()
        database=$database
        tr_NovaRodada='Programacao ID and Vl_SuperBingo initialized'
        tr_CompraMeta='Two Cd_Jogada=12 rows, prizes 100 and 0; Rodada_Config.Vl_Acumulado reset to 0'
        tr_Qt_BolasTotal='Qt_BolasTotal recalculated to 1'
        tr_CartelasAUX='One snapshot row copied with Qt_BolasTotal=1'
        all_fixture_state_rolled_back=$true
        dbBingo_origem_2004_accessed=$false
        trigger_definitions_modified=$false
    }
    $report | ConvertTo-Json -Depth 5 | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot 'sql2008r2-draw-trigger-branches-smoke.json')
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
