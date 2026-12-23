$ErrorActionPreference = 'Stop'
$sqlcmd = 'C:\Program Files\Microsoft SQL Server\100\Tools\Binn\SQLCMD.EXE'
$database = 'dbBingo'
if (-not (Test-Path $sqlcmd)) { throw "SQLCMD not found: $sqlcmd" }
$token = [guid]::NewGuid().ToString('N')
$resource = "SorteioLegacy2008R2:Round:$token"
$temp = Join-Path $env:TEMP "sorteio-legacy2008r2-$token"
New-Item -ItemType Directory -Path $temp -Force | Out-Null
$setup = Join-Path $temp 'setup.sql'
$worker1 = Join-Path $temp 'worker1.sql'
$worker2 = Join-Path $temp 'worker2.sql'
$verify = Join-Path $temp 'verify.sql'
$cleanup = Join-Path $temp 'cleanup.sql'
$setupOut = Join-Path $temp 'setup.out'
$out1 = Join-Path $temp 'worker1.out'
$out2 = Join-Path $temp 'worker2.out'
$verifyOut = Join-Path $temp 'verify.out'
$cleanupOut = Join-Path $temp 'cleanup.out'
$programId = $null; $roundId = $null; $cardId = $null; $success = $false
$version = & $sqlcmd -S localhost -E -d master -b -h -1 -W -s '|' -Q "SET NOCOUNT ON; SELECT CONVERT(varchar(128),SERVERPROPERTY('ProductVersion')) + '|' + CONVERT(varchar(128),SERVERPROPERTY('ProductLevel'));"
if ($LASTEXITCODE -ne 0 -or -not (($version -join [Environment]::NewLine) -match '10\.50\..*SP3')) { throw "Expected SQL Server 2008 R2 SP3: $version" }
$setupSql = @"
SET NOCOUNT ON;
INSERT INTO dbo.Programacao (TipoRodada,Fl_HabilitarPreVenda,Fl_HabilitarVendaAntecipada,Fl_Estornada,Situacao) VALUES (0,0,0,0,0);
DECLARE @ProgramId int = CONVERT(int,SCOPE_IDENTITY());
INSERT INTO dbo.Rodadas (Dt_IniRodada,Cd_Rodada,Qt_Jogadores,Qt_Cartelas,Qt_BolaMaxima,Qt_BolaSuperBingo,CartInicial,CartFinal,Vl_Cartela,Vl_Linha,Vl_Bingo,Vl_Acumulado,Vl_SuperBingo,Qt_BolasLinha,Qt_BolasBingo,StatusRodada,Vl_Serie,TipoSerie,Qt_CartJogador,TipoRodada,Fl_Interrompida,ID_Programacao)
VALUES (GETDATE(),990026,1,1,90,90,1,1,1,1,1,0,0,0,0,0,1,0,1,0,0,@ProgramId);
DECLARE @RoundId int = CONVERT(int,SCOPE_IDENTITY());
INSERT INTO dbo.Cartelas (Bola01,Bola02,Bola03,Bola04,Bola05,Bola06,Bola07,Bola08,Bola09,Bola10,Bola11,Bola12,Bola13,Bola14,Bola15,Bola16,Sorteado,Qt_BolasLinha1,Qt_BolasLinha2,Qt_BolasLinha3,Qt_BolasLinhaProvavel,Qt_LinhasFechadas,Qt_BolasTotal,Cd_Jogador)
VALUES (7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,0,0,0,0,0,0,0,990026);
DECLARE @CardId int = CONVERT(int,SCOPE_IDENTITY());
INSERT INTO dbo.IndiceBolas (Cd_Cartela,Num,Pos) VALUES (@CardId,7,1),(@CardId,8,2);
SELECT 'IDS',@ProgramId,@RoundId,@CardId;
"@
[IO.File]::WriteAllText($setup,$setupSql,[Text.Encoding]::ASCII)
try {
    & $sqlcmd -S localhost -E -d $database -b -h -1 -W -s '|' -i $setup -o $setupOut
    if ($LASTEXITCODE -ne 0) { throw 'Fixture setup failed in dbBingo' }
    $ids = (Get-Content $setupOut -Raw).Trim().Split('|')
    if ($ids.Count -lt 4 -or $ids[0] -ne 'IDS') { throw "Could not read fixture IDs: $(Get-Content $setupOut -Raw)" }
    $programId=[int]$ids[1]; $roundId=[int]$ids[2]; $cardId=[int]$ids[3]
    $worker1Sql = @"
SET NOCOUNT ON;
DECLARE @lockResult int,@Cd_Jogada int,@Qt_JogadoresParaBater int;
DECLARE @Cartela varchar(255),@FimRodada smallint;
BEGIN TRANSACTION;
EXEC @lockResult=sys.sp_getapplock @Resource=N'$resource',@LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=15000;
IF @lockResult<0 BEGIN ROLLBACK TRANSACTION; RAISERROR('worker1 applock failed',16,1); RETURN; END;
SELECT 'W1_LOCK',@lockResult;
WAITFOR DELAY '00:00:08';
EXEC dbo.sp_SORTEIO @Id_Rodada=$roundId,@BolaSorteada=7,@Cancelar=0,@Cd_Jogada=@Cd_Jogada OUTPUT,@Qt_JogadoresParaBater=@Qt_JogadoresParaBater OUTPUT,@Cartela=@Cartela OUTPUT,@FimRodada=@FimRodada OUTPUT;
SELECT 'W1_RESULT',@Cd_Jogada,@Qt_JogadoresParaBater,ISNULL(@Cartela,''),@FimRodada;
COMMIT TRANSACTION;
"@
    $worker2Sql = @"
SET NOCOUNT ON;
DECLARE @lockResult int,@Cd_Jogada int,@Qt_JogadoresParaBater int;
DECLARE @Cartela varchar(255),@FimRodada smallint;
BEGIN TRANSACTION;
EXEC @lockResult=sys.sp_getapplock @Resource=N'$resource',@LockMode='Exclusive',@LockOwner='Transaction',@LockTimeout=15000;
IF @lockResult<0 BEGIN ROLLBACK TRANSACTION; RAISERROR('worker2 applock failed',16,1); RETURN; END;
SELECT 'W2_LOCK',@lockResult;
EXEC dbo.sp_SORTEIO @Id_Rodada=$roundId,@BolaSorteada=8,@Cancelar=0,@Cd_Jogada=@Cd_Jogada OUTPUT,@Qt_JogadoresParaBater=@Qt_JogadoresParaBater OUTPUT,@Cartela=@Cartela OUTPUT,@FimRodada=@FimRodada OUTPUT;
SELECT 'W2_RESULT',@Cd_Jogada,@Qt_JogadoresParaBater,ISNULL(@Cartela,''),@FimRodada;
COMMIT TRANSACTION;
"@
    $verifySql = @"
SET NOCOUNT ON;
SELECT 'SEQ',BolaNum,COUNT(*),COUNT(DISTINCT BolaSorteada) FROM dbo.BolasRodada WHERE ID_Rodada=$roundId AND Fl_Cancelada=0 GROUP BY BolaNum ORDER BY BolaNum;
SELECT 'CARD',Sorteado,Qt_BolasLinha1 FROM dbo.Cartelas WHERE Cd_Cartela=$cardId;
"@
    $cleanupSql = @"
SET NOCOUNT ON;
BEGIN TRANSACTION;
DELETE FROM dbo.GanhadoresRodada WHERE ID_Rodada=$roundId;
DELETE FROM dbo.Rodada_Jogadas WHERE ID_Rodada=$roundId;
DELETE FROM dbo.BolasRodada WHERE ID_Rodada=$roundId;
DELETE FROM dbo.IndiceBolas WHERE Cd_Cartela=$cardId;
DELETE FROM dbo.Cartelas WHERE Cd_Cartela=$cardId;
DELETE FROM dbo.Rodadas WHERE ID_Rodada=$roundId;
DELETE FROM dbo.Programacao WHERE ID_Programacao=$programId;
COMMIT TRANSACTION;
SELECT 'CLEANUP',(SELECT COUNT(*) FROM dbo.Rodadas WHERE ID_Rodada=$roundId),(SELECT COUNT(*) FROM dbo.Cartelas WHERE Cd_Cartela=$cardId),(SELECT COUNT(*) FROM dbo.BolasRodada WHERE ID_Rodada=$roundId);
DBCC CHECKDB(N'dbBingo') WITH NO_INFOMSGS;
"@
    [IO.File]::WriteAllText($worker1,$worker1Sql,[Text.Encoding]::ASCII)
    [IO.File]::WriteAllText($worker2,$worker2Sql,[Text.Encoding]::ASCII)
    [IO.File]::WriteAllText($verify,$verifySql,[Text.Encoding]::ASCII)
    [IO.File]::WriteAllText($cleanup,$cleanupSql,[Text.Encoding]::ASCII)
    $args1=@('-S','localhost','-E','-d',$database,'-b','-h','-1','-W','-s','|','-i',$worker1,'-o',$out1)
    $p1=Start-Process -FilePath $sqlcmd -ArgumentList $args1 -PassThru
    Start-Sleep -Milliseconds 500
    $args2=@('-S','localhost','-E','-d',$database,'-b','-h','-1','-W','-s','|','-i',$worker2,'-o',$out2)
    $p2=Start-Process -FilePath $sqlcmd -ArgumentList $args2 -PassThru
    $p1.WaitForExit(); $p2.WaitForExit()
    if($p1.ExitCode -ne 0 -or $p2.ExitCode -ne 0){throw "Worker failure p1=$($p1.ExitCode) p2=$($p2.ExitCode): W1=$(Get-Content $out1 -Raw) W2=$(Get-Content $out2 -Raw)"}
    $w1=Get-Content $out1 -Raw; $w2=Get-Content $out2 -Raw
    if($w1 -notmatch 'W1_LOCK\|0' -or $w2 -notmatch 'W2_LOCK\|1'){throw "Unexpected applock results W1=$w1 W2=$w2"}
    & $sqlcmd -S localhost -E -d $database -b -h -1 -W -s '|' -i $verify -o $verifyOut
    if($LASTEXITCODE -ne 0){throw 'Verification query failed'}
    $v=Get-Content $verifyOut -Raw
    if($v -notmatch 'SEQ\|1\|1\|1' -or $v -notmatch 'SEQ\|2\|1\|1' -or $v -notmatch 'CARD\|3\|2'){throw "Legacy procedure state mismatch: $v"}
    $report=[ordered]@{status='PASS_SQLSERVER2008R2_LEGACY_SP_SORTEIO_APPLOCK_WRAPPER';server_version=($version -join '').Trim();database=$database;round_id=$roundId;card_id=$cardId;worker1_output=$w1.Trim();worker2_output=$w2.Trim();verified_sequence_rows=@('SEQ|1|1|1','SEQ|2|1|1');card_state='CARD|3|2';scope='Test fixture created and removed only in authorized dbBingo copy; dbBingo_origem_2004 not accessed; dbo.sp_SORTEIO unchanged.'}
    $report | ConvertTo-Json -Depth 6 | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot 'sql2008r2-legacy-sp-sorteio-applock-smoke.json')
    $report | ConvertTo-Json -Depth 6
    $success=$true
}
finally {
    if($roundId -and $cardId -and $programId){
        try { & $sqlcmd -S localhost -E -d $database -b -i $cleanup -o $cleanupOut 2>$null; if($LASTEXITCODE -eq 0){Write-Output (Get-Content $cleanupOut -Raw)} }
        catch { Write-Output "CLEANUP_WARNING=$($_.Exception.Message)" }
    }
    if($success){Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue}
    else{Write-Output "DEBUG_SQL_FILES=$temp"}
}
