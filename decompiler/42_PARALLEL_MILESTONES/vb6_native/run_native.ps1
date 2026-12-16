param(
    [Parameter(Mandatory=$true)][string]$VB6Exe,
    [Parameter(Mandatory=$true)][string]$EvidenceDir,
    [ValidateSet("A","B","C","C2")][string]$Lote = "A"
)
$ErrorActionPreference = 'Stop'
if ($env:OS -ne 'Windows_NT') { throw 'Requires a locally installed licensed Windows VB6 compiler' }
$compiler = (Resolve-Path -LiteralPath $VB6Exe).Path
if ([IO.Path]::GetFileName($compiler) -ine 'VB6.EXE') { throw 'Expected installed VB6.EXE' }
$version = [Diagnostics.FileVersionInfo]::GetVersionInfo($compiler)
if ($version.FileMajorPart -ne 6) { throw 'Expected VB6 major version 6' }
if (Test-Path -LiteralPath $EvidenceDir) { throw 'Choose a new evidence directory' }
$dir = (New-Item -ItemType Directory -Path $EvidenceDir).FullName
$project = Join-Path $dir 'project'
$prep = switch ($Lote) { 'A' { 'prepare_native.py' } 'B' { 'lote_b/prepare_lote_b.py' } 'C' { 'lote_c/prepare_lote_c.py' } 'C2' { 'lote_c2/prepare_lote_c2.py' } }
python (Join-Path $PSScriptRoot $prep) $project
if ($LASTEXITCODE -ne 0) { throw 'Preparation failed' }
function Run-Bounded($File, $ArgumentText, $Work, $Seconds) {
    $params = @{FilePath=$File; WorkingDirectory=$Work; PassThru=$true}
    if ($ArgumentText) { $params.ArgumentList=$ArgumentText }
    $p = Start-Process @params
    if (!$p.WaitForExit($Seconds * 1000)) { $p.Kill(); throw "Process timed out: $File" }
    $p.Refresh()
    if ($p.ExitCode -ne 0) { throw "Process failed: $($p.ExitCode)" }
}
$vbp = Join-Path $project ('Lote' + $Lote + 'Probe.vbp')
$buildLog = Join-Path $dir 'build.log'
$exe = Join-Path $project ('SorteioLote' + $Lote + 'Probe.exe')
if (Test-Path $exe) { throw 'Unexpected stale executable' }
Run-Bounded $compiler ('/make "{0}" /out "{1}"' -f $vbp,$buildLog) $project 120
if (!(Test-Path $exe -PathType Leaf)) { throw 'Compiler did not create EXE' }
$b = [IO.File]::ReadAllBytes($exe)
if ($b.Length -lt 64 -or [BitConverter]::ToUInt16($b,0) -ne 0x5A4D) { throw 'Invalid MZ' }
$pe = [BitConverter]::ToInt32($b,60)
if ($pe -lt 0 -or $pe + 26 -gt $b.Length -or [BitConverter]::ToUInt32($b,$pe) -ne 0x4550 -or [BitConverter]::ToUInt16($b,$pe+4) -ne 0x14C -or [BitConverter]::ToUInt16($b,$pe+24) -ne 0x10B) { throw 'Invalid PE32 x86' }
$output = Join-Path $dir 'checks.txt'
$previous = $env:SORTEIO_PROBE_OUTPUT
try {
    $env:SORTEIO_PROBE_OUTPUT = $output
    Run-Bounded $exe '' $project 30
} finally { $env:SORTEIO_PROBE_OUTPUT = $previous }
$expected = if ($Lote -eq 'A') {
    @('00485D00.array','00485D00.bounds','00485D00.type','00485D00.value','00489A70.array','00489A70.bounds','00489A70.type','00489A70.value','00489790.case3','00489790.case4','00489790.case5','00489790.default') | ForEach-Object { "PASS|$_" }
} elseif ($Lote -eq 'B') {
    1..20 | ForEach-Object { 'PASS|B{0:D2}' -f $_ }
} elseif ($Lote -eq 'C') {
    1..24 | ForEach-Object { 'PASS|C{0:D2}' -f $_ }
} else {
    $prepData = Get-Content (Join-Path $project 'preparation.json') -Raw | ConvertFrom-Json
    if ($prepData.expected_markers.Count -ne 56) { throw 'C2 marker manifest mismatch' }
    $prepData.expected_markers
}
$actual = @(Get-Content -LiteralPath $output)
$marker = 'LOTE_{0}_{1}_PASS' -f $Lote,$expected.Count
if ($actual.Count -ne ($expected.Count + 1) -or $actual[-1] -cne $marker) { throw 'Observed checks count or terminal marker mismatch' }
for ($i=0; $i -lt $expected.Count; $i++) {
    if ($actual[$i] -cne $expected[$i]) { throw "Observed check mismatch at index $i" }
}
@{status='PASS_NATIVE_VB6_ADAPTERS'; lote=$Lote; compiler_version=$version.FileVersion; compiler_sha256=(Get-FileHash $compiler -Algorithm SHA256).Hash; exe_sha256=(Get-FileHash $exe -Algorithm SHA256).Hash; checks=$expected.Count; certified_files=0; original_vb6_evaluations=0; scope='isolated partial helpers only'} | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $dir 'result.json')
Get-Content -LiteralPath (Join-Path $dir 'result.json')
