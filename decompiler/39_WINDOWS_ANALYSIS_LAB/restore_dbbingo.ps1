param(
  [string]$MdfPath,
  [string]$LdfPath,
  [string]$BackupPath,
  [string]$Instance = '(localdb)\SORTEIOAUDIT',
  [string]$OutDir = (Join-Path $PSScriptRoot 'dbBingo-catalog')
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$hasPair = -not [string]::IsNullOrWhiteSpace($MdfPath) -or -not [string]::IsNullOrWhiteSpace($LdfPath)
$hasBak = -not [string]::IsNullOrWhiteSpace($BackupPath)
if (($hasPair -and ($MdfPath -eq '' -or $LdfPath -eq '')) -or ($hasPair -eq $hasBak)) {
  throw 'Provide exactly one complete source: MDF+LDF pair OR one .bak file.'
}
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$work = Join-Path $OutDir 'WORK'
if (Test-Path $work) { throw "WORK already exists; preserve it and choose a fresh OutDir: $work" }
New-Item -ItemType Directory -Path $work | Out-Null
function SqlLiteral([string]$s) { return "N'" + $s.Replace("'","''") + "'" }
$localDbExe = Get-ChildItem 'C:\Program Files\Microsoft SQL Server' -Filter 'SqlLocalDB.exe' -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $localDbExe) { throw 'SQL Server 2017 Express LocalDB is not installed.' }
$instanceName = 'SORTEIOAUDIT'
$instances = @(& $localDbExe.FullName info 2>$null)
if ($LASTEXITCODE -ne 0) { throw 'SqlLocalDB info failed.' }
if ($instances -notcontains $instanceName) {
  & $localDbExe.FullName create $instanceName
  if ($LASTEXITCODE -ne 0) { throw 'Could not create SORTEIOAUDIT LocalDB instance.' }
}
& $localDbExe.FullName start $instanceName
if ($LASTEXITCODE -ne 0) { throw 'Could not start SORTEIOAUDIT LocalDB instance.' }
$conn = New-Object System.Data.SqlClient.SqlConnection("Data Source=$Instance;Integrated Security=True;TrustServerCertificate=True;Connection Timeout=15")
function Invoke-Query([string]$Sql,[switch]$NonQuery) {
  $cmd = $conn.CreateCommand()
  $cmd.CommandTimeout = 0
  $cmd.CommandText = $Sql
  if ($NonQuery) { [void]$cmd.ExecuteNonQuery(); return $null }
  $table = New-Object System.Data.DataTable
  $adapter = New-Object System.Data.SqlClient.SqlDataAdapter($cmd)
  [void]$adapter.Fill($table)
  $adapter.Dispose()
  return ,$table
}
function Convert-Table([System.Data.DataTable]$Table) {
  $rows = @()
  foreach ($r in $Table.Rows) {
    $o = [ordered]@{}
    foreach ($c in $Table.Columns) { $o[$c.ColumnName] = if ($r.IsNull($c)) { $null } else { $r[$c] } }
    $rows += [pscustomobject]$o
  }
  return ,$rows
}
$report = [ordered]@{ status='IN_PROGRESS'; instance=$Instance; database='dbBingo_AUDIT'; source_mode=$(if($hasBak){'backup'}else{'mdf_ldf'}); originals_modified=$false; work_directory=$work; dbcc_checkdb=$null; catalog_batches=@(); modules=@() }
try {
  $conn.Open()
  $existing = Invoke-Query "SELECT DB_ID(N'dbBingo_AUDIT') AS dbid"
  if ($null -ne $existing.Rows[0].dbid -and $existing.Rows[0].dbid -ne [DBNull]::Value) {
    throw 'dbBingo_AUDIT already exists; refusing to overwrite.'
  }
  if ($hasPair) {
    $srcMdf = (Resolve-Path -LiteralPath $MdfPath).Path
    $srcLdf = (Resolve-Path -LiteralPath $LdfPath).Path
    $mdfHash = (Get-FileHash -LiteralPath $srcMdf -Algorithm SHA256).Hash.ToLowerInvariant()
    $ldfHash = (Get-FileHash -LiteralPath $srcLdf -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($mdfHash -ne 'cb528e299e715b4993a6c038c6b9dc891fb68c342b362541ae54b7d433717b65' -or
        $ldfHash -ne '16bda68709687aa4b80c7078d1b21a082f15a708e8b12f5f4414b958671f723f') {
      throw "MDF/LDF pair hash mismatch; do not attach unverified files. Observed MDF=$mdfHash LDF=$ldfHash"
    }
    $workMdf = Join-Path $work 'dbBingo_AUDIT.mdf'
    $workLdf = Join-Path $work 'dbBingo_AUDIT_log.ldf'
    Copy-Item -LiteralPath $srcMdf -Destination $workMdf
    Copy-Item -LiteralPath $srcLdf -Destination $workLdf
    $report.source_hashes = @{ mdf=$mdfHash; ldf=$ldfHash }
    $sql = "CREATE DATABASE [dbBingo_AUDIT] ON (FILENAME=$(SqlLiteral $workMdf)),(FILENAME=$(SqlLiteral $workLdf)) FOR ATTACH;"
    Invoke-Query $sql -NonQuery
  } else {
    $srcBak = (Resolve-Path -LiteralPath $BackupPath).Path
    $workBak = Join-Path $work 'dbBingo_AUDIT.bak'
    Copy-Item -LiteralPath $srcBak -Destination $workBak
    $bakSql = SqlLiteral $workBak
    Invoke-Query "RESTORE VERIFYONLY FROM DISK=$bakSql;" -NonQuery
    $files = Invoke-Query "RESTORE FILELISTONLY FROM DISK=$bakSql;"
    if ($files.Rows.Count -lt 2) { throw 'Backup does not contain both data and log files.' }
    $moves = @()
    $dataIndex = 0; $logIndex = 0
    foreach ($f in $files.Rows) {
      if ($f.Type -eq 'D') {
        $dataIndex++
        $dest = Join-Path $work $(if($dataIndex -eq 1){'dbBingo_AUDIT.mdf'}else{"dbBingo_AUDIT_$dataIndex.ndf"})
      } elseif ($f.Type -eq 'L') {
        $logIndex++
        $dest = Join-Path $work $(if($logIndex -eq 1){'dbBingo_AUDIT_log.ldf'}else{"dbBingo_AUDIT_log_$logIndex.ldf"})
      } else { continue }
      $moves += "MOVE $(SqlLiteral ([string]$f.LogicalName)) TO $(SqlLiteral $dest)"
    }
    if ($moves.Count -lt 2) { throw 'Backup FILELISTONLY did not expose data and log files.' }
    Invoke-Query ("RESTORE DATABASE [dbBingo_AUDIT] FROM DISK=$bakSql WITH " + ($moves -join ', ') + ', RECOVERY, STATS=5;') -NonQuery
    $report.backup_sha256 = (Get-FileHash -LiteralPath $workBak -Algorithm SHA256).Hash.ToLowerInvariant()
  }

  $dbcc = Invoke-Query 'DBCC CHECKDB (N''dbBingo_AUDIT'') WITH NO_INFOMSGS, ALL_ERRORMSGS;'
  $dbccRows = Convert-Table $dbcc
  $report.dbcc_checkdb = @{ status=$(if($dbccRows.Count -eq 0){'PASS_NO_ERRORS_REPORTED'}else{'ERROR_ROWS_REPORTED'}); rows=$dbccRows }
  if ($dbccRows.Count -gt 0) { throw 'DBCC CHECKDB reported errors; catalog export stopped. No repair options were used.' }

  $repoRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
  $catalogPath = Join-Path $repoRoot 'decompiler\11_SQL\INSPECIONAR_CATALOGO_SQLSERVER_READONLY.sql'
  $catalogSql = Get-Content -LiteralPath $catalogPath -Raw
  if ($catalogSql -match '(?im)^\s*(CREATE|ALTER|DROP|INSERT|UPDATE|DELETE|MERGE|EXEC|TRUNCATE)\b') {
    throw 'Catalog SQL contains a non-read-only statement; refusing execution.'
  }
  $batches = [regex]::Split($catalogSql, '(?im)^\s*GO\s*(?:--.*)?$')
  $batchNo = 0
  foreach ($batch in $batches) {
    if ([string]::IsNullOrWhiteSpace($batch)) { continue }
    $batchNo++
    $table = Invoke-Query $batch
    $rows = Convert-Table $table
    $file = ('catalog_{0:D2}.json' -f $batchNo)
    $rows | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $OutDir $file) -Encoding utf8
    $report.catalog_batches += @{ file=$file; rows=$rows.Count; columns=$table.Columns.Count }
  }

  $moduleSql = @"
SELECT SCHEMA_NAME(o.schema_id) AS schema_name, o.name AS object_name, o.type, o.type_desc,
       CONVERT(bit, OBJECTPROPERTYEX(o.object_id,'IsEncrypted')) AS is_encrypted,
       sm.definition
FROM sys.objects AS o
LEFT JOIN sys.sql_modules AS sm ON sm.object_id=o.object_id
WHERE o.is_ms_shipped=0 AND o.type IN ('P','PC','FN','IF','TF','V','TR')
ORDER BY SCHEMA_NAME(o.schema_id), o.type, o.name;
"@
  $moduleTable = Invoke-Query $moduleSql
  $moduleDir = Join-Path $OutDir 'modules'
  New-Item -ItemType Directory -Force -Path $moduleDir | Out-Null
  foreach ($m in $moduleTable.Rows) {
    $schema = [regex]::Replace([string]$m.schema_name,'[^A-Za-z0-9_.-]','_')
    $name = [regex]::Replace([string]$m.object_name,'[^A-Za-z0-9_.-]','_')
    $hasDefinition = -not $m.IsNull('definition')
    if ($hasDefinition) {
      $file = Join-Path $moduleDir ($schema+'.'+$name+'.sql')
      [string]$m.definition | Set-Content -LiteralPath $file -Encoding utf8
    }
    $report.modules += @{ schema=$m.schema_name; name=$m.object_name; type=$m.type_desc; encrypted=[bool]$m.is_encrypted; definition_exported=$hasDefinition }
  }
  $report.status = 'PASS_CATALOG_EXTRACTED'
  $report.module_count = $moduleTable.Rows.Count
  $report.module_definitions_exported = @($report.modules | Where-Object definition_exported).Count
  $report.completed_utc = [DateTime]::UtcNow.ToString('o')
  $report | ConvertTo-Json -Depth 16 | Set-Content -LiteralPath (Join-Path $OutDir 'restore_catalog_report.json') -Encoding utf8
  Write-Output ($report | ConvertTo-Json -Depth 16)
} catch {
  $report.status = 'FAILED'
  $report.error = $_.Exception.Message
  $report | ConvertTo-Json -Depth 16 | Set-Content -LiteralPath (Join-Path $OutDir 'restore_catalog_report.json') -Encoding utf8
  throw
} finally {
  $conn.Dispose()
}
