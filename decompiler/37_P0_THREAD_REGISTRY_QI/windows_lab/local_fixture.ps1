param([Parameter(Mandatory=$true)][string]$Lab,[Parameter(Mandatory=$true)][string]$Out)
$ErrorActionPreference='Stop'
$z=[ordered]@{scope='fresh_localdb_only';status='PARTIAL';production_database_used=$false;synthetic_rows=0;ado_preflight=$false;trace_started=$false}
$instance='SorteioObjective6Lab'
$created=$false
$registryPath=$null
$registryTouched=$false
$conn=$null
function Save-Result { $z | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath (Join-Path $Out 'local_fixture.json') -Encoding utf8 }
try {
  $baseline=Get-Content -LiteralPath (Join-Path $Out 'baseline.json') -Raw | ConvertFrom-Json
  $setting=@($baseline.events | Where-Object { $_.kind -eq 'get_connection_setting' -and $_.section_matches -and $_.key_matches -and $_.application }) | Select-Object -Last 1
  if (-not $setting -or $setting.application -notin @('LOTO','Sorteio')) { throw 'Application identifier not confirmed at GetSetting' }
  $app=[string]$setting.application
  $z.application=$app
  $flag=if($app -ieq 'LOTO'){$env:OBJECTIVE6_LOTO_EXISTED}else{$env:OBJECTIVE6_SORTEIO_EXISTED}
  if ($flag -ne 'False') { throw 'Registry key existed before baseline, refusing overwrite' }
  $cmd=Get-Command SqlLocalDB.exe -ErrorAction SilentlyContinue
  $localdb=if($cmd){$cmd.Source}else{(Get-ChildItem 'C:\Program Files\Microsoft SQL Server\*\Tools\Binn\SqlLocalDB.exe' -ErrorAction SilentlyContinue | Select-Object -First 1).FullName}
  $z.localdb_available=[bool]$localdb
  if(-not $localdb){throw 'SQL Server LocalDB not present; no download or remote substitute'}
  $existing=@(& $localdb info 2>$null)
  if($existing -contains $instance){throw 'Lab instance already exists'}
  & $localdb create $instance | Out-Null
  if($LASTEXITCODE -ne 0){throw 'LocalDB create failed'}
  $created=$true
  & $localdb start $instance | Out-Null
  if($LASTEXITCODE -ne 0){throw 'LocalDB start failed'}
  $info=(& $localdb info $instance) -join [Environment]::NewLine
  $pipe=[regex]::Match($info,'(?im)Instance pipe name:\s*(np:\\\\\.\\pipe\\[^\r\n]+)').Groups[1].Value.Trim()
  if($pipe -notmatch '^np:\\\\\.\\pipe\\LOCALDB#[^\\]+\\tsql\\query$'){throw 'Local named pipe not confirmed'}
  $z.local_named_pipe_confirmed=$true
  $conn=[System.Data.SqlClient.SqlConnection]::new("Data Source=$pipe;Initial Catalog=master;Integrated Security=True;Connect Timeout=5;TrustServerCertificate=True")
  $conn.Open()
  $q=$conn.CreateCommand();$q.CommandText='CREATE DATABASE [dbBingoLab]';[void]$q.ExecuteNonQuery()
  $conn.ChangeDatabase('dbBingoLab')
  $q=$conn.CreateCommand()
  $q.CommandText='CREATE TABLE dbo.CadFranquia (Cd_Franquia int NOT NULL PRIMARY KEY, Fl_Ativo smallint NOT NULL, Fl_Matriz smallint NOT NULL); INSERT dbo.CadFranquia (Cd_Franquia,Fl_Ativo,Fl_Matriz) VALUES (1,-1,-1); CREATE TABLE dbo.[_TabCod] (CHAVE varchar(50) NOT NULL, ULTIMO varchar(50) NULL);'
  [void]$q.ExecuteNonQuery();$z.synthetic_rows=1;$z.tabcod_schema_only=$true;$z.tabcod_rows=0;$conn.Close()
  $env:OBJECTIVE6_LOCAL_CONNECTION="Provider=SQLOLEDB;Data Source=$pipe;Initial Catalog=dbBingoLab;Integrated Security=SSPI;Connect Timeout=5;"
  $ps32=Join-Path $env:WINDIR 'SysWOW64\WindowsPowerShell\v1.0\powershell.exe'
  if(-not(Test-Path $ps32)){throw 'x86 PowerShell unavailable'}
  New-NetFirewallRule -DisplayName 'Sorteio objective6 x86 ADO probe outbound block' -Direction Outbound -Action Block -Program $ps32 -Profile Any | Out-Null
  $preflight=@'
$ErrorActionPreference='Stop'
try {
  $c=New-Object -ComObject ADODB.Connection
  $c.Open($env:OBJECTIVE6_LOCAL_CONNECTION)
  if($c.State -ne 1){exit 2}
  $c.Close();exit 0
} catch { exit 3 }
'@
  $encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($preflight))
  & $ps32 -NoProfile -NonInteractive -EncodedCommand $encoded
  $z.ado_preflight_exit=$LASTEXITCODE
  if($LASTEXITCODE -ne 0){throw 'SQLOLEDB x86 could not open local named pipe'}
  $z.ado_preflight=$true
  $registryPath="HKCU:\Software\VB and VBA Program Settings\$app\Conexao"
  $registryTouched=$true
  New-Item -Path $registryPath -Force | Out-Null
  foreach($pair in @{StrConexao=$env:OBJECTIVE6_LOCAL_CONNECTION;Nm_Server=$pipe;Nm_Database='dbBingoLab';User='';Password=''}.GetEnumerator()){
    New-ItemProperty -Path $registryPath -Name $pair.Key -Value $pair.Value -PropertyType String -Force | Out-Null
  }
  $z.trace_started=$true;Save-Result
  python decompiler/37_P0_THREAD_REGISTRY_QI/windows_lab/trace.py --lab $Lab --out (Join-Path $Out 'fixture_trace.json') --seconds 60 --stop-after-tab-open
  $z.trace_exit=$LASTEXITCODE
  $trace=Get-Content -LiteralPath (Join-Path $Out 'fixture_trace.json') -Raw | ConvertFrom-Json
  $z.actual_sorteio_instance_confirmed=$trace.actual_sorteio_instance_confirmed
  $z.ado_open_results=@($trace.events | Where-Object kind -eq 'ado_open_after' | ForEach-Object hresult)
  $z.tab_open_results=@($trace.events | Where-Object kind -eq 'tab_recordset_open_after' | ForEach-Object hresult)
  $z.stops_before_authorization_evaluation=$true
  $z.status=if($trace.actual_sorteio_instance_confirmed){'PASS_LAB_INSTANCE'}else{'PARTIAL'}
} catch {
  $z.error_type=$_.Exception.GetType().Name
  $z.reason=if($_.Exception.Message -in @('Application identifier not confirmed at GetSetting','Registry key existed before baseline, refusing overwrite','SQL Server LocalDB not present; no download or remote substitute','Lab instance already exists','LocalDB create failed','LocalDB start failed','Local named pipe not confirmed','x86 PowerShell unavailable','SQLOLEDB x86 could not open local named pipe')){$_.Exception.Message}else{'Local fixture setup failed; details withheld'}
} finally {
  if($conn){$conn.Dispose()}
  if($registryTouched -and $registryPath){Remove-Item -LiteralPath $registryPath -Recurse -Force -ErrorAction SilentlyContinue}
  Remove-Item Env:OBJECTIVE6_LOCAL_CONNECTION -ErrorAction SilentlyContinue
  if($created){& $localdb stop $instance -k 2>$null | Out-Null;& $localdb delete $instance 2>$null | Out-Null}
  Save-Result
}
