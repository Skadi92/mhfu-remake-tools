[CmdletBinding()]
param([string]$Root = "$env:LOCALAPPDATA\MHForever-builds")

$ErrorActionPreference = 'Stop'
$client = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'Client.json') -Raw | ConvertFrom-Json
$revision = $client.Revision
$base = Join-Path ([IO.Path]::GetFullPath($Root)) ("hall-" + $revision.Substring(0, 7))
$src = Join-Path $base 'src'
$game = Join-Path $base 'app\mhfu.exe'
$launcher = Join-Path $base 'MHForever.exe'
$cli = Join-Path $base 'MHForever-cli.exe'
$stamp = Join-Path $base 'hall-launcher-revision.txt'
$expectedVersion = 'MHForever 0.17.1'

if (!(Test-Path -LiteralPath $game -PathType Leaf)) {
    throw 'Install the Hall game with Installer.cmd first.'
}
if ((Test-Path -LiteralPath $launcher -PathType Leaf) -and
    (Test-Path -LiteralPath $cli -PathType Leaf) -and
    (Test-Path -LiteralPath $stamp -PathType Leaf) -and
    ((Get-Content -LiteralPath $stamp -Raw).Trim() -eq $revision)) {
    $installedVersion = & $cli --version
    if ($LASTEXITCODE -eq 0 -and $installedVersion -eq $expectedVersion) {
        Write-Host "Launcher ready - $launcher"
        return
    }
}

foreach ($tool in 'git','cmake','ninja','clang-cl','npm.cmd') {
    Get-Command $tool -ErrorAction Stop | Out-Null
}
Push-Location -LiteralPath $src
try {
    $sourceRevision = git rev-parse HEAD
    if ($LASTEXITCODE -or $sourceRevision -ne $revision) { throw 'Unexpected Hall source revision.' }

    # The game build lives in build/game. Keep the graphical launcher in its own build.
    cmake --preset windows-clang -B build/hall-launcher "-DMHF_BUILD_TESTS=OFF" "-DMHF_BUILD_LAUNCHER=ON"
    if ($LASTEXITCODE) { throw 'Launcher configuration failed.' }
    cmake --build build/hall-launcher --target mhf_launcher
    if ($LASTEXITCODE) { throw 'Launcher build failed.' }

    $output = Join-Path $src 'build\hall-launcher\launcher'
    $builtLauncher = Join-Path $output 'MHForever.exe'
    $builtCli = Join-Path $output 'MHForever-cli.exe'
    $builtVersion = & $builtCli --version
    if ($LASTEXITCODE -or $builtVersion -ne $expectedVersion) {
        throw "Expected $expectedVersion, got $builtVersion."
    }
    Copy-Item -LiteralPath $builtLauncher -Destination $launcher -Force
    Copy-Item -LiteralPath $builtCli -Destination $cli -Force
    Set-Content -LiteralPath $stamp -Value $revision -Encoding Ascii
    Write-Host "Launcher ready - $launcher"
} finally {
    Pop-Location
}
