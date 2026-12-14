# Run only in a licensed, isolated Windows VM with a disposable snapshot.
[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)][string]$VB6Exe,
    [Parameter(Mandatory=$true)][ValidatePattern('^[0-9a-fA-F]{64}$')][string]$ApprovedCompilerSha256,
    [Parameter(Mandatory=$true)][string]$OutputDirectory,
    [switch]$IsolatedLab,
    [switch]$LicensedCompiler,
    [switch]$Compile
)
$ErrorActionPreference = 'Stop'
if ($env:OS -ne 'Windows_NT') { throw 'Windows required' }
if (-not $IsolatedLab -or -not $LicensedCompiler) { throw 'Explicit isolation and license attestations required' }
$compiler = Get-Item -LiteralPath $VB6Exe
if ($compiler.PSIsContainer -or $compiler.Name -ine 'VB6.EXE') { throw 'Select licensed VB6.EXE' }
$compilerHash = (Get-FileHash -LiteralPath $compiler.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
if ($compilerHash -ne $ApprovedCompilerSha256.ToLowerInvariant()) { throw 'Compiler hash mismatch' }
function Get-PeMachine([string]$Path) {
    $bytes = [IO.File]::ReadAllBytes($Path)
    if ($bytes.Length -lt 64 -or $bytes[0] -ne 77 -or $bytes[1] -ne 90) { throw 'Not MZ' }
    $p = [BitConverter]::ToInt32($bytes,60)
    if ($p -lt 0 -or $p -gt ($bytes.Length-26) -or [BitConverter]::ToUInt32($bytes,$p) -ne 0x4550) { throw 'Not PE' }
    if ([BitConverter]::ToUInt16($bytes,($p+24)) -ne 0x10b) { throw 'Not PE32' }
    return [BitConverter]::ToUInt16($bytes,($p+4))
}
if ((Get-PeMachine $compiler.FullName) -ne 0x14c) { throw 'VB6 compiler must be x86' }
$runtime = Join-Path $env:windir 'System32\MSVBVM60.DLL'
if ([Environment]::Is64BitOperatingSystem) { $runtime = Join-Path $env:windir 'SysWOW64\MSVBVM60.DLL' }
if (-not (Test-Path -LiteralPath $runtime -PathType Leaf) -or (Get-PeMachine $runtime) -ne 0x14c) { throw 'x86 VB6 runtime not found' }
$original = Join-Path (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent) ('utilit' + [char]0x00E1 + 'rios\AlteraConfig.exe')
$originalHash = (Get-FileHash -LiteralPath $original -Algorithm SHA256).Hash.ToLowerInvariant()
if ($originalHash -ne '1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1') { throw 'Original hash mismatch' }
$stage = [IO.Path]::GetFullPath($OutputDirectory)
if (Test-Path -LiteralPath $stage) { throw 'Use a new empty output path' }
New-Item -ItemType Directory -Path $stage | Out-Null
$names = @('AlteraConfigLab.vbp','frmConfigura.frm','frmVBGuard.frm','modVBGuard.bas')
$sourceHashes = [ordered]@{}
foreach ($name in $names) {
    $src = Join-Path $PSScriptRoot $name
    $dst = Join-Path $stage $name
    Copy-Item -LiteralPath $src -Destination $dst
    $sourceHashes[$name] = (Get-FileHash -LiteralPath $dst -Algorithm SHA256).Hash.ToLowerInvariant()
}
$result = [ordered]@{
    status = 'PREFLIGHT_PASS'; isolated_lab_attested = $true; licensed_compiler_attested = $true
    compiler_sha256 = $compilerHash; compiler_version = $compiler.VersionInfo.FileVersion
    runtime_sha256 = (Get-FileHash -LiteralPath $runtime -Algorithm SHA256).Hash.ToLowerInvariant()
    runtime_version = (Get-Item -LiteralPath $runtime).VersionInfo.FileVersion
    original_sha256 = $originalHash; sources = $sourceHashes
    compile_requested = [bool]$Compile; compile_executed = $false
    compiled_exe_sha256 = $null; compiler_exit_code = $null
    original_executed = $false; output_executed = $false; equivalence = $false
}
try {
    if ($Compile) {
        $result.status = 'COMPILE_FAILED'
        $project = Join-Path $stage 'AlteraConfigLab.vbp'
        $log = Join-Path $stage 'compile.log'
        $result.compile_executed = $true
        $proc = Start-Process -FilePath $compiler.FullName -ArgumentList @('/make', ('"' + $project + '"'), '/out', ('"' + $log + '"')) -WorkingDirectory $stage -Wait -PassThru
        $result.compiler_exit_code = $proc.ExitCode
        $exe = Join-Path $stage 'AlteraConfigLab.exe'
        if ($proc.ExitCode -ne 0 -or -not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'Compiler failed or no output' }
        if ((Get-PeMachine $exe) -ne 0x14c) { throw 'Unexpected output architecture' }
        $result.compiled_exe_sha256 = (Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash.ToLowerInvariant()
        $result.status = 'SMOKE_COMPILE_PASS'
    }
} finally {
    $result | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Join-Path $stage 'lab-report.json') -Encoding UTF8
}
