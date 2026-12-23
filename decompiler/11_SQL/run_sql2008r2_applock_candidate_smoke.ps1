$ErrorActionPreference = 'Stop'
$sqlcmd = 'C:\Program Files\Microsoft SQL Server\100\Tools\Binn\SQLCMD.EXE'
if (-not (Test-Path $sqlcmd)) { throw "SQLCMD not found: $sqlcmd" }
$token = [guid]::NewGuid().ToString('N')
$balls = "__SorteioCandidateBalls_$token"
$state = "__SorteioCandidateState_$token"
$resource = "SorteioDecompiler:compat:$token"
$temp = Join-Path $env:TEMP "sorteio-applock-$token"
New-Item -ItemType Directory -Path $temp -Force | Out-Null
$setup = Join-Path $temp 'setup.sql'
$worker1 = Join-Path $temp 'worker1.sql'
$worker2 = Join-Path $temp 'worker2.sql'
$verify = Join-Path $temp 'verify.sql'
$rollback = Join-Path $temp 'rollback.sql'
$cleanup = Join-Path $temp 'cleanup.sql'
$out1 = Join-Path $temp 'worker1.out'
$out2 = Join-Path $temp 'worker2.out'
$verifyOut = Join-Path $temp 'verify.out'
$rollbackOut = Join-Path $temp 'rollback.out'
$cleanupOut = Join-Path $temp 'cleanup.out'
$success = $false
$versionOut = & $sqlcmd -S localhost -E -d master -b -h -1 -W -s '|' -Q "SET NOCOUNT ON; SELECT CONVERT(varchar(128),SERVERPROPERTY('ProductVersion')) + '|' + CONVERT(varchar(128),SERVERPROPERTY('ProductLevel')) + '|' + CONVERT(varchar(20),OBJECT_ID(N'sys.sp_getapplock'));"
if ($LASTEXITCODE -ne 0) { throw "SQL Server metadata probe failed: $versionOut" }
$versionLine = ($versionOut | Where-Object { $_ -match '^10\.50\.' } | Select-Object -First 1)
if (-not $versionLine) { throw "Expected SQL Server 2008 R2 (10.50.x), got: $versionOut" }
@"
USE tempdb;
SET NOCOUNT ON;
IF OBJECT_ID(N'dbo.$balls', N'U') IS NOT NULL DROP TABLE dbo.[$balls];
IF OBJECT_ID(N'dbo.$state', N'U') IS NOT NULL DROP TABLE dbo.[$state];
CREATE TABLE dbo.[$balls] (RoundId int NOT NULL, BolaNum int NOT NULL, Ball int NOT NULL, Cancelled int NOT NULL);
CREATE TABLE dbo.[$state] (RoundId int NOT NULL PRIMARY KEY, CardState int NOT NULL);
INSERT INTO dbo.[$state] (RoundId, CardState) VALUES (1, 0);
"@ | Set-Content -Encoding ASCII $setup
@"
USE tempdb;
SET NOCOUNT ON;
DECLARE @lockResult int, @ballNum int;
BEGIN TRANSACTION;
EXEC @lockResult = sys.sp_getapplock @Resource=N'$resource', @LockMode='Exclusive', @LockOwner='Transaction', @LockTimeout=15000;
IF @lockResult < 0 BEGIN ROLLBACK TRANSACTION; RAISERROR('worker1 applock failed',16,1); RETURN; END;
SELECT 'W1_LOCK', @lockResult;
WAITFOR DELAY '00:00:08';
SELECT @ballNum=COUNT(*)+1 FROM dbo.[$balls] WITH (UPDLOCK,HOLDLOCK) WHERE RoundId=1 AND Cancelled=0;
UPDATE dbo.[$state] SET CardState=CardState+1 WHERE RoundId=1;
INSERT INTO dbo.[$balls] (RoundId,BolaNum,Ball,Cancelled) VALUES (1,@ballNum,7,0);
COMMIT TRANSACTION;
SELECT 'W1_BOLA_NUM', @ballNum;
"@ | Set-Content -Encoding ASCII $worker1
@"
USE tempdb;
SET NOCOUNT ON;
DECLARE @lockResult int, @ballNum int;
BEGIN TRANSACTION;
EXEC @lockResult = sys.sp_getapplock @Resource=N'$resource', @LockMode='Exclusive', @LockOwner='Transaction', @LockTimeout=15000;
IF @lockResult < 0 BEGIN ROLLBACK TRANSACTION; RAISERROR('worker2 applock failed',16,1); RETURN; END;
SELECT 'W2_LOCK', @lockResult;
SELECT @ballNum=COUNT(*)+1 FROM dbo.[$balls] WITH (UPDLOCK,HOLDLOCK) WHERE RoundId=1 AND Cancelled=0;
UPDATE dbo.[$state] SET CardState=CardState+1 WHERE RoundId=1;
INSERT INTO dbo.[$balls] (RoundId,BolaNum,Ball,Cancelled) VALUES (1,@ballNum,8,0);
COMMIT TRANSACTION;
SELECT 'W2_BOLA_NUM', @ballNum;
"@ | Set-Content -Encoding ASCII $worker2
@"
USE tempdb;
SET NOCOUNT ON;
SELECT 'SEQ',BolaNum,COUNT(*),COUNT(DISTINCT Ball) FROM dbo.[$balls] WHERE RoundId=1 AND Cancelled=0 GROUP BY BolaNum ORDER BY BolaNum;
SELECT 'CARD',CardState FROM dbo.[$state] WHERE RoundId=1;
"@ | Set-Content -Encoding ASCII $verify
@"
USE tempdb;
SET NOCOUNT ON;
DECLARE @lockResult int;
BEGIN TRY
  BEGIN TRANSACTION;
  EXEC @lockResult = sys.sp_getapplock @Resource=N'$resource', @LockMode='Exclusive', @LockOwner='Transaction', @LockTimeout=10000;
  IF @lockResult < 0 RAISERROR('rollback probe applock failed',16,1);
  UPDATE dbo.[$state] SET CardState=CardState+10 WHERE RoundId=1;
  RAISERROR('intentional candidate rollback probe',16,1);
  COMMIT TRANSACTION;
END TRY
BEGIN CATCH
  IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
  SELECT 'ROLLBACK_ERROR', ERROR_MESSAGE();
END CATCH;
SELECT 'ROLLBACK_STATE',CardState FROM dbo.[$state] WHERE RoundId=1;
"@ | Set-Content -Encoding ASCII $rollback
@"
USE tempdb;
SET NOCOUNT ON;
IF OBJECT_ID(N'dbo.$balls', N'U') IS NOT NULL DROP TABLE dbo.[$balls];
IF OBJECT_ID(N'dbo.$state', N'U') IS NOT NULL DROP TABLE dbo.[$state];
"@ | Set-Content -Encoding ASCII $cleanup
try {
  & $sqlcmd -S localhost -E -d tempdb -b -h -1 -W -s '|' -i $setup
  if ($LASTEXITCODE -ne 0) { throw 'SQL Server 2008 R2 tempdb setup failed' }
  $args1 = @('-S','localhost','-E','-d','tempdb','-b','-h','-1','-W','-s','|','-i',$worker1,'-o',$out1)
  $p1 = Start-Process -FilePath $sqlcmd -ArgumentList $args1 -PassThru
  Start-Sleep -Milliseconds 500
  $args2 = @('-S','localhost','-E','-d','tempdb','-b','-h','-1','-W','-s','|','-i',$worker2,'-o',$out2)
  $p2 = Start-Process -FilePath $sqlcmd -ArgumentList $args2 -PassThru
  $p1.WaitForExit(); $p2.WaitForExit()
  if ($p1.ExitCode -ne 0 -or $p2.ExitCode -ne 0) { throw "Worker failure: p1=$($p1.ExitCode), p2=$($p2.ExitCode)" }
  $w1 = Get-Content $out1 -Raw; $w2 = Get-Content $out2 -Raw
  if ($w1 -notmatch 'W1_LOCK\|0' -or $w2 -notmatch 'W2_LOCK\|1') { throw "Expected first lock result 0 and second waited result 1. W1=$w1 W2=$w2" }
  & $sqlcmd -S localhost -E -d tempdb -b -h -1 -W -s '|' -i $verify -o $verifyOut
  if ($LASTEXITCODE -ne 0) { throw 'Candidate sequence verification failed' }
  $v = Get-Content $verifyOut -Raw
  if ($v -notmatch 'SEQ\|1\|1\|1' -or $v -notmatch 'SEQ\|2\|1\|1' -or $v -notmatch 'CARD\|2') { throw "Unexpected serialized state: $v" }
  & $sqlcmd -S localhost -E -d tempdb -b -h -1 -W -s '|' -i $rollback -o $rollbackOut
  if ($LASTEXITCODE -ne 0) { throw 'Rollback probe failed' }
  $rb = Get-Content $rollbackOut -Raw
  if ($rb -notmatch 'ROLLBACK_ERROR\|intentional candidate rollback probe' -or $rb -notmatch 'ROLLBACK_STATE\|2') { throw "Rollback state mismatch: $rb" }
  $report = [ordered]@{
    status = 'PASS_SQLSERVER2008R2_APPLOCK_SERIALIZATION_CANDIDATE'
    server_version = $versionLine
    lock_resource_scope = 'tempdb only'
    worker1_lock_result = 0
    worker2_lock_result = 1
    worker1_output = $w1.Trim()
    worker2_output = $w2.Trim()
    verified_sequence_rows = @('SEQ|1|1|1','SEQ|2|1|1')
    card_state = 2
    rollback_error_observed = $true
    card_state_after_rollback = 2
    scope = 'Isolated dbo test tables in tempdb only; no user database or original database accessed; no legacy procedure called or changed.'
  }
  $outJson = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) 'sql2008r2-applock-candidate-smoke.json'
  $report | ConvertTo-Json -Depth 6 | Set-Content -Encoding UTF8 $outJson
  $report | ConvertTo-Json -Depth 6
  $success = $true
}
finally {
  & $sqlcmd -S localhost -E -d tempdb -b -i $cleanup -o $cleanupOut 2>$null
  if ($success) { Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue } else { Write-Output "DEBUG_SQL_FILES=$temp" }
}
