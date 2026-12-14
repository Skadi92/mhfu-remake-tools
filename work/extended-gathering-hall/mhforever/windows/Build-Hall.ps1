# Run from Developer PowerShell for VS 2022 (x64), with clang-cl, Ninja and Python.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Iso,
    [Parameter(Mandatory)][string]$Exe,
    [Parameter(Mandatory)][string]$ReleaseApp,
    [string]$Root = "$env:LOCALAPPDATA\MHForever-builds"
)
$ErrorActionPreference = 'Stop'
$revision = '1b9171a91e28865ad2c5e5e8b58cf138374a702d'
$isoPath = (Resolve-Path -LiteralPath $Iso).Path
$elfPath = (Resolve-Path -LiteralPath $Exe).Path
$app = (Resolve-Path -LiteralPath $ReleaseApp).Path
if (!(Test-Path -LiteralPath "$app\mhfu.exe" -PathType Leaf)) { throw 'Expected the release app folder containing mhfu.exe.' }
$base = Join-Path $Root ("hall-" + $revision.Substring(0,7))
if (Test-Path -LiteralPath $base) { throw "Already exists: $base. Choose another -Root for a new build." }
foreach ($tool in 'git','python','cmake','ctest','ninja','clang-cl') { Get-Command $tool -ErrorAction Stop | Out-Null }
New-Item -ItemType Directory -Path $base -Force | Out-Null
Push-Location -LiteralPath $base
try {
    git clone --single-branch --branch hall-board-stability --no-checkout https://github.com/Skadi92/MHForever.git src
    if ($LASTEXITCODE) { throw 'Clone failed' }
    Set-Location src
    git checkout --detach $revision
    if ($LASTEXITCODE -or (git rev-parse HEAD) -ne $revision) { throw 'Unexpected revision' }
    cmake --preset windows-clang "-DMHF_BUILD_LAUNCHER=OFF"
    if ($LASTEXITCODE) { throw 'Tool configuration failed' }
    cmake --build --preset windows-clang --target mhf_recomp mhfu_extract_overlays test_mhfu_hall_roster test_mhfu_hall_card test_mhfu_hall_gift test_mhfu_hall_board test_mhfu_hall_extended test_adhoc_hub_seats
    if ($LASTEXITCODE) { throw 'Tool build failed' }
    ctest --test-dir build/windows-clang -R '^(mhfu_hall_(roster|card|gift|board|extended)|psp_adhoc_hub_seats)$' --no-tests=error --output-on-failure
    if ($LASTEXITCODE) { throw 'Hall tests failed' }
    python games/mhfu/tools/prepare.py --iso $isoPath --exe $elfPath --tools build/windows-clang
    if ($LASTEXITCODE) { throw 'Game preparation failed' }
    cmake --preset windows-clang -B build/game "-DMHF_MHFU_GENERATED=user_data/generated/ULES01213" "-DMHF_BUILD_TESTS=OFF" "-DMHF_BUILD_LAUNCHER=OFF"
    if ($LASTEXITCODE) { throw 'Game configuration failed' }
    cmake --build build/game --target mhfu
    if ($LASTEXITCODE) { throw 'Game build failed' }
    $built = 'build\game\games\mhfu\mhfu.exe'
    if (!(Test-Path -LiteralPath $built -PathType Leaf)) { throw 'Missing mhfu.exe' }
    Copy-Item -LiteralPath $app -Destination ..\app -Recurse
    Copy-Item -LiteralPath $built -Destination ..\app\mhfu.exe -Force
    Get-FileHash ..\app\mhfu.exe
    Write-Host "Ready: $((Resolve-Path ..\app\mhfu.exe).Path)"
} finally {
    Pop-Location
}
