[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Iso,
    [Parameter(Mandatory)][string]$Exe,
    [Parameter(Mandatory)][string]$ReleaseApp,
    [string]$Root = "$env:LOCALAPPDATA\MHForever-builds",
    [string]$Memstick,
    [string]$Server = 'socom.cc',
    [ValidateSet('Etendu', 'Classique')]
    [string]$Mode = 'Etendu'
)

$ErrorActionPreference = 'Stop'
$manifest = Join-Path $PSScriptRoot 'Client.json'
$client = Get-Content -LiteralPath $manifest -Raw | ConvertFrom-Json
$build = Join-Path $PSScriptRoot 'Build-Hall.ps1'
if (!(Test-Path -LiteralPath $build -PathType Leaf)) {
    $build = Join-Path (Split-Path -Parent $PSScriptRoot) 'Build-Hall.ps1'
}
$base = Join-Path $Root ("hall-" + $client.Revision.Substring(0, 7))
$game = Join-Path $base 'app\mhfu.exe'
if (!(Test-Path -LiteralPath $game -PathType Leaf)) {
    & $build -Manifest $manifest -Iso $Iso -Exe $Exe -ReleaseApp $ReleaseApp -Root $Root
}
$config = @{ ConfigurerSeulement = $true; Game = $game; Iso = $Iso; Exe = $Exe; Server = $Server; Mode = $Mode }
if ($Memstick) { $config.Memstick = $Memstick }
& (Join-Path $PSScriptRoot 'Jouer.ps1') @config
& (Join-Path $PSScriptRoot 'Build-Launcher.ps1') -Root $Root
