param(
  [Parameter(Mandatory=$true)][string]$RepoRoot,
  [Parameter(Mandatory=$true)][string]$OutDir,
  [switch]$SkipSqlServer
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$RepoRoot = (Resolve-Path -LiteralPath $RepoRoot).Path
New-Item -ItemType Directory -Force -Path $OutDir,(Join-Path $OutDir 'tools'),(Join-Path $OutDir 'tools\x32dbg'),(Join-Path $OutDir 'tools\sysinternals') | Out-Null
$manifest = [ordered]@{
  status = 'IN_PROGRESS'
  host = @{ os = [System.Environment]::OSVersion.VersionString; architecture = $env:PROCESSOR_ARCHITECTURE }
  tools = [ordered]@{}
  security = @{
    github_checkout_token_persisted = $false
    original_binaries_executed_by_provisioner = $false
    outbound_blocking_required_before_runtime = $true
    runner_is_ephemeral = $true
  }
}
function Assert-MicrosoftSignature([string]$Path,[string]$Label) {
  $sig = Get-AuthenticodeSignature -LiteralPath $Path
  if ($sig.Status -ne 'Valid' -or -not $sig.SignerCertificate -or $sig.SignerCertificate.Subject -notmatch 'Microsoft') {
    throw "$Label failed Microsoft Authenticode verification: $($sig.Status)"
  }
  return $sig.SignerCertificate.Subject
}
$release = Invoke-RestMethod -Uri 'https://api.github.com/repos/x64dbg/x64dbg/releases/latest' -Headers @{ 'Accept'='application/vnd.github+json'; 'X-GitHub-Api-Version'='2022-11-28' }
$asset = $release.assets | Where-Object { $_.name -like 'snapshot_*.zip' } | Select-Object -First 1
if (-not $asset -or -not $asset.digest -or $asset.digest -notmatch '^sha256:([0-9a-fA-F]{64})$') {
  throw 'Official x64dbg release has no SHA-256 digest; refusing unverified download.'
}
$xexpected = $Matches[1].ToLowerInvariant()
$xzip = Join-Path $env:RUNNER_TEMP $asset.name
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $xzip
$xactual = (Get-FileHash -LiteralPath $xzip -Algorithm SHA256).Hash.ToLowerInvariant()
if ($xactual -ne $xexpected) { throw "x64dbg SHA-256 mismatch: $xactual" }
Expand-Archive -LiteralPath $xzip -DestinationPath (Join-Path $OutDir 'tools\x32dbg') -Force
$x32 = Get-ChildItem -LiteralPath (Join-Path $OutDir 'tools\x32dbg') -Filter 'x32dbg.exe' -Recurse | Select-Object -First 1
if (-not $x32) { throw 'x32dbg.exe not found in the verified official release.' }
$manifest.tools.x32dbg = @{ source='https://github.com/x64dbg/x64dbg'; release=$release.tag_name; asset=$asset.name; sha256=$xactual; executable=$x32.FullName }

$sdkSetup = Join-Path $env:RUNNER_TEMP 'winsdksetup.exe'
Invoke-WebRequest -Uri 'https://go.microsoft.com/fwlink/?linkid=2389013' -OutFile $sdkSetup
$sdkSigner = Assert-MicrosoftSignature -Path $sdkSetup -Label 'Windows SDK debugger installer'
$sdkProc = Start-Process -FilePath $sdkSetup -ArgumentList '/features OptionId.WindowsDesktopDebuggers /q /norestart /ceip off' -Wait -PassThru -NoNewWindow
if ($sdkProc.ExitCode -notin @(0,3010)) { throw "Windows SDK Debugging Tools installation failed with exit code $($sdkProc.ExitCode)." }
$debuggerRoot = Join-Path ${env:ProgramFiles(x86)} 'Windows Kits\10\Debuggers'
$windbg32 = Join-Path $debuggerRoot 'x86\windbg.exe'
$windbg64 = Join-Path $debuggerRoot 'x64\windbg.exe'
$deadline = (Get-Date).AddMinutes(3)
do {
  if ((Test-Path -LiteralPath $windbg32) -and (Test-Path -LiteralPath $windbg64)) { break }
  Start-Sleep -Seconds 5
} while ((Get-Date) -lt $deadline)
if (-not (Test-Path -LiteralPath $windbg32)) { throw 'WinDbg x86 was not installed by Windows SDK Debugging Tools.' }
if (-not (Test-Path -LiteralPath $windbg64)) { throw 'WinDbg x64 was not installed by Windows SDK Debugging Tools.' }
$manifest.tools.windbg = @{ package='Windows SDK Debugging Tools'; sdk_installer_signer=$sdkSigner; installer_exit_code=$sdkProc.ExitCode; x86=$windbg32; x64=$windbg64; x86_version=(Get-Item $windbg32).VersionInfo.FileVersion; x64_version=(Get-Item $windbg64).VersionInfo.FileVersion; source='Microsoft Windows SDK / OptionId.WindowsDesktopDebuggers' }

$procZip = Join-Path $env:RUNNER_TEMP 'ProcessMonitor.zip'
Invoke-WebRequest -Uri 'https://download.sysinternals.com/files/ProcessMonitor.zip' -OutFile $procZip
$procTemp = Join-Path $env:RUNNER_TEMP 'ProcessMonitor'
Expand-Archive -LiteralPath $procZip -DestinationPath $procTemp -Force
$proc64 = Join-Path $procTemp 'Procmon64.exe'
if (-not (Test-Path -LiteralPath $proc64)) { throw 'Procmon64.exe missing from Microsoft Sysinternals package.' }
$procSigner = Assert-MicrosoftSignature -Path $proc64 -Label 'Process Monitor'
Copy-Item -LiteralPath (Join-Path $procTemp 'Procmon.exe') -Destination (Join-Path $OutDir 'tools\sysinternals\Procmon.exe') -Force
Copy-Item -LiteralPath $proc64 -Destination (Join-Path $OutDir 'tools\sysinternals\Procmon64.exe') -Force
$manifest.tools.process_monitor = @{ product='Microsoft Sysinternals Process Monitor'; version=(Get-Item $proc64).VersionInfo.FileVersion; signer=$procSigner; sha256=(Get-FileHash $proc64 -Algorithm SHA256).Hash.ToLowerInvariant(); executable='tools/sysinternals/Procmon64.exe' }

if (-not $SkipSqlServer) {
  $serviceName = 'MSSQL$SORTEIOAUDIT'
  $service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
  if (-not $service) {
    $sqlSetup = Join-Path $env:RUNNER_TEMP 'SQLServer2017-SSEI-Expr.exe'
    $sqlUrl = 'https://download.microsoft.com/download/6c9ea8c2-2512-4368-a9a3-3c6901a6e78c/SQLServer2017-SSEI-Expr.exe'
    Invoke-WebRequest -Uri $sqlUrl -OutFile $sqlSetup
    $sqlSigner = Assert-MicrosoftSignature -Path $sqlSetup -Label 'SQL Server 2017 Express setup'
    $args = '/QS /IACCEPTSQLSERVERLICENSETERMS /ACTION=INSTALL /FEATURES=SQL /INSTANCENAME=SORTEIOAUDIT /ADDCURRENTUSERASSQLADMIN=TRUE /TCPENABLED=0 /NPENABLED=1'
    $sqlProc = Start-Process -FilePath $sqlSetup -ArgumentList $args -Wait -PassThru -NoNewWindow
    if ($sqlProc.ExitCode -notin @(0,3010)) { throw "SQL Server 2017 Express setup failed with exit code $($sqlProc.ExitCode)." }
    $manifest.tools.sql_server = @{ edition='Express'; version='2017'; installer='SQLServer2017-SSEI-Expr.exe'; signer=$sqlSigner; instance='SORTEIOAUDIT'; installer_exit_code=$sqlProc.ExitCode; source='Microsoft Download Center'; compatibility_note='Use only as a side-by-side migration/inspection engine; direct supported upgrade from SQL Server 2008 R2 requires SP3.' }
  } else {
    $manifest.tools.sql_server = @{ edition='Express'; version='existing'; instance='SORTEIOAUDIT'; already_installed=$true }
  }
  $deadline = (Get-Date).AddMinutes(5)
  do {
    $service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
    if ($service -and $service.Status -eq 'Running') { break }
    Start-Sleep -Seconds 5
  } while ((Get-Date) -lt $deadline)
  if (-not $service -or $service.Status -ne 'Running') { throw 'SQL Server SORTEIOAUDIT service did not reach Running state.' }
  $conn = New-Object System.Data.SqlClient.SqlConnection('Server=localhost\SORTEIOAUDIT;Integrated Security=True;TrustServerCertificate=True;Connection Timeout=10')
  try {
    $conn.Open()
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT CONVERT(nvarchar(128),SERVERPROPERTY('ProductVersion')) AS product_version, CONVERT(nvarchar(128),SERVERPROPERTY('Edition')) AS edition, @@SERVERNAME AS server_name"
    $reader = $cmd.ExecuteReader()
    if ($reader.Read()) { $manifest.tools.sql_server.runtime = @{ product_version=$reader['product_version']; edition=$reader['edition']; server_name=$reader['server_name'] } }
    $reader.Close()
  } finally { $conn.Dispose() }
}
$manifest.status = 'PASS_TOOLCHAIN_PROVISIONED'
$manifest.generated_utc = [DateTime]::UtcNow.ToString('o')
$manifest | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $OutDir 'provision_manifest.json') -Encoding utf8
Write-Output ($manifest | ConvertTo-Json -Depth 12)
