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
  $localDbExe = Get-ChildItem 'C:\Program Files\Microsoft SQL Server' -Filter 'SqlLocalDB.exe' -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
  if (-not $localDbExe) {
    $sqlBootstrapper = Join-Path $env:RUNNER_TEMP 'SQLServer2017-SSEI-Expr.exe'
    $sqlUrl = 'https://download.microsoft.com/download/6c9ea8c2-2512-4368-a9a3-3c6901a6e78c/SQLServer2017-SSEI-Expr.exe'
    Invoke-WebRequest -Uri $sqlUrl -OutFile $sqlBootstrapper
    $bootstrapperSigner = Assert-MicrosoftSignature -Path $sqlBootstrapper -Label 'SQL Server 2017 Express bootstrapper'
    $mediaPath = Join-Path $env:RUNNER_TEMP 'sql2017-localdb-media'
    New-Item -ItemType Directory -Force -Path $mediaPath | Out-Null
    $downloadArgs = "/ACTION=Download /MEDIAPATH=$mediaPath /MEDIATYPE=LocalDB /QUIET"
    $downloadProc = Start-Process -FilePath $sqlBootstrapper -ArgumentList $downloadArgs -Wait -PassThru -NoNewWindow
    if ($downloadProc.ExitCode -notin @(0,3010)) { throw "SQL Server LocalDB media download failed with exit code $($downloadProc.ExitCode)." }
    $localDbMsi = Get-ChildItem $mediaPath -Filter 'SqlLocalDB.msi' -Recurse | Select-Object -First 1
    if (-not $localDbMsi) { throw 'Official SQL Server 2017 media did not contain SqlLocalDB.msi.' }
    $localDbSigner = Assert-MicrosoftSignature -Path $localDbMsi.FullName -Label 'SQL Server 2017 Express LocalDB MSI'
    $quotedMsi = '"' + $localDbMsi.FullName + '"'
    $msiArgs = "/i $quotedMsi IACCEPTSQLLOCALDBLICENSETERMS=YES /qn /norestart"
    $msiProc = Start-Process -FilePath 'msiexec.exe' -ArgumentList $msiArgs -Wait -PassThru -NoNewWindow
    if ($msiProc.ExitCode -notin @(0,3010)) { throw "SQL Server 2017 Express LocalDB MSI failed with exit code $($msiProc.ExitCode)." }
    $localDbExe = Get-ChildItem 'C:\Program Files\Microsoft SQL Server' -Filter 'SqlLocalDB.exe' -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $localDbExe) { throw 'SqlLocalDB.exe not found after MSI installation.' }
    $localDbSigner = "$bootstrapperSigner; $localDbSigner"
  } else {
    $localDbSigner = 'already-installed'
  }
  $localDbInstance = 'SORTEIOAUDIT'
  $instances = @(& $localDbExe.FullName info 2>$null)
  if ($LASTEXITCODE -ne 0) { throw 'SqlLocalDB info failed.' }
  if ($instances -notcontains $localDbInstance) {
    & $localDbExe.FullName create $localDbInstance
    if ($LASTEXITCODE -ne 0) { throw 'Could not create the disposable SORTEIOAUDIT LocalDB instance.' }
  }
  & $localDbExe.FullName start $localDbInstance
  if ($LASTEXITCODE -ne 0) { throw 'Could not start the disposable SORTEIOAUDIT LocalDB instance.' }
  $info = (& $localDbExe.FullName info $localDbInstance) -join [Environment]::NewLine
  $pipe = [regex]::Match($info,'(?im)Instance pipe name:\s*(np:\\\\\.\\pipe\\[^\r\n]+)').Groups[1].Value.Trim()
  if ($pipe -notmatch '^np:\\\\\.\\pipe\\LOCALDB#[^\\]+\\tsql\\query$') { throw 'SORTEIOAUDIT LocalDB named pipe was not confirmed.' }
  $conn = New-Object System.Data.SqlClient.SqlConnection("Data Source=$pipe;Initial Catalog=master;Integrated Security=True;Connect Timeout=10;TrustServerCertificate=True")
  try {
    $conn.Open()
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = "SELECT CONVERT(nvarchar(128),SERVERPROPERTY('ProductVersion')) AS product_version, CONVERT(nvarchar(128),SERVERPROPERTY('Edition')) AS edition, @@SERVERNAME AS server_name"
    $reader = $cmd.ExecuteReader()
    if ($reader.Read()) {
      $manifest.tools.sql_server = @{ edition='Express LocalDB'; version='2017'; instance=$localDbInstance; named_pipe=$pipe; product_version=$reader['product_version']; engine_edition=$reader['edition']; server_name=$reader['server_name']; installer_signer=$localDbSigner; source='Microsoft SQL Server 2017 Express LocalDB' }
    }
    $reader.Close()
  } finally { $conn.Dispose() }
}
$manifest.status = 'PASS_TOOLCHAIN_PROVISIONED'
$manifest.generated_utc = [DateTime]::UtcNow.ToString('o')
$manifest | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $OutDir 'provision_manifest.json') -Encoding utf8
Write-Output ($manifest | ConvertTo-Json -Depth 12)
