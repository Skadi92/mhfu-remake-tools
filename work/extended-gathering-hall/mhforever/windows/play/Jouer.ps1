[CmdletBinding()]
param(
    [switch]$Configurer,
    [switch]$ConfigurerSeulement,
    [switch]$Diagnostic,
    [switch]$EquipementFigurants,
    [string]$Game,
    [string]$Iso,
    [string]$Exe,
    [string]$Memstick,
    [string]$Server,
    [ValidateSet('Etendu', 'Classique')]
    [string]$Mode,
    [AllowEmptyString()]
    [ValidatePattern('^(?:[0-9A-HJ-KM-NP-TV-Z]{8})?$')]
    [string]$RoomCode
)

$ErrorActionPreference = 'Stop'
$revision = 'd8f9a6e'
$manifest = Join-Path $PSScriptRoot 'Client.json'
if (Test-Path -LiteralPath $manifest -PathType Leaf) {
    $client = Get-Content -LiteralPath $manifest -Raw | ConvertFrom-Json
    if ($client.Revision -notmatch '^[0-9a-f]{40}$') { throw 'Revision de client invalide.' }
    $revision = $client.Revision.Substring(0, 7)
}
$settingsDir = Join-Path $env:LOCALAPPDATA 'MHForever-Hall-Play'
$settingsFile = if ($revision -eq 'd8f9a6e') { Join-Path $settingsDir 'settings.json' } else {
    Join-Path $settingsDir "settings-$revision.json"
}
$launcherData = if ($env:MHF_DATA_DIR) { $env:MHF_DATA_DIR } else { Join-Path $env:APPDATA 'MHForever' }

function Select-LocalFile([string]$Path, [string]$Title, [string]$Filter) {
    if ($Path) {
        if (!(Test-Path -LiteralPath $Path -PathType Leaf)) { throw "Fichier introuvable - $Path" }
        return (Resolve-Path -LiteralPath $Path).Path
    }

    Add-Type -AssemblyName System.Windows.Forms
    $dialog = New-Object System.Windows.Forms.OpenFileDialog
    try {
        $dialog.Title = $Title
        $dialog.Filter = $Filter
        if ($dialog.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) {
            throw 'Configuration annulee.'
        }
        return $dialog.FileName
    } finally {
        $dialog.Dispose()
    }
}

$previous = if (Test-Path -LiteralPath $settingsFile -PathType Leaf) {
    Get-Content -LiteralPath $settingsFile -Raw | ConvertFrom-Json
}
if ($Configurer -or !$previous -or $previous.Revision -ne $revision -or $PSBoundParameters.Count) {
    if (!$Game) { $Game = $previous.Game }
    if (!$Game) {
        $builtGame = Join-Path $env:LOCALAPPDATA "MHForever-builds\hall-$revision\app\mhfu.exe"
        if (Test-Path -LiteralPath $builtGame -PathType Leaf) { $Game = $builtGame }
    }
    if (!$Exe) { $Exe = $previous.Exe }
    if (!$Exe) {
        $prepared = Join-Path $launcherData 'games\ULES01213\executable.elf'
        if (Test-Path -LiteralPath $prepared -PathType Leaf) { $Exe = $prepared }
    }
    if (!$Iso) {
        if (!$Configurer) { $Iso = $previous.Iso }
        $installedImage = Join-Path $launcherData 'games\ULES01213\image.iso'
        if (!$Iso -and !$Configurer -and (Test-Path -LiteralPath $installedImage -PathType Leaf)) { $Iso = $installedImage }
    }
    if (!$Memstick) { $Memstick = $previous.Memstick }
    if (!$Memstick) {
        $launcherSettings = Join-Path $launcherData 'launcher.json'
        $saves = if (Test-Path -LiteralPath $launcherSettings -PathType Leaf) {
            (Get-Content -LiteralPath $launcherSettings -Raw | ConvertFrom-Json).savesFolder
        }
        if (!$saves) { $saves = $env:MHF_SAVES_DIR }
        if (!$saves) {
            $documents = [Environment]::GetFolderPath('MyDocuments')
            $saves = if ($documents) { Join-Path $documents 'MHForever\saves' } else { Join-Path $launcherData 'saves' }
        }
        $Memstick = Join-Path $saves 'ULES01213'
    }
    if (!$Server) { $Server = if ($previous.Server) { $previous.Server } else { 'socom.cc' } }
    if (!$Mode) { $Mode = if ($previous.Mode) { $previous.Mode } else { 'Etendu' } }
    if (!$PSBoundParameters.ContainsKey('RoomCode')) { $RoomCode = [string]$previous.RoomCode }

    $mac = $previous.Mac
    if (!$mac) {
        $bytes = [Guid]::NewGuid().ToByteArray()[0..4]
        $mac = '02:' + (($bytes | ForEach-Object { '{0:X2}' -f $_ }) -join ':')
    }
    $settings = [ordered]@{
        Revision = $revision
        Game = Select-LocalFile $Game "Choisir le mhfu.exe de MHForever Hall ($revision)" 'MHForever|mhfu.exe'
        Iso = Select-LocalFile $Iso 'Choisir le disque MHFU Europe v1.01' 'Image ISO|*.iso'
        Exe = Select-LocalFile $Exe 'Choisir executable.elf prepare par MHForever' 'Executable PSP|*.elf'
        Memstick = [IO.Path]::GetFullPath($Memstick)
        Server = $Server
        RoomCode = $RoomCode
        Mac = $mac
        Mode = $Mode
    }
    New-Item -ItemType Directory -Path $settingsDir -Force | Out-Null
    $settings | ConvertTo-Json | Set-Content -LiteralPath $settingsFile -Encoding UTF8
} else {
    $settings = $previous
}
if ($ConfigurerSeulement) {
    Write-Host "Configuration enregistree - $settingsFile"
    return
}

foreach ($path in @($settings.Game, $settings.Iso, $settings.Exe)) {
    if (!(Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Fichier introuvable - $path. Relancer Jouer.cmd avec les nouveaux chemins."
    }
}
New-Item -ItemType Directory -Path $settings.Memstick -Force | Out-Null

# Use the same hall and quest behavior as the validated revision.
$gameArgs = @(
    '--iso', $settings.Iso, '--exe', $settings.Exe, '--memstick', $settings.Memstick,
    '--window', '--fullscreen', '--scale', '3',
    '--hall-change-equipment', '--hall-felyne-meal',
    '--adhoc-server', $settings.Server, '--adhoc-mac', $settings.Mac
)
if ($settings.Mode -ne 'Classique') { $gameArgs += '--hall-no-group' }
if ($settings.RoomCode) { $gameArgs += @('--adhoc-room', $settings.RoomCode) }
foreach ($name in 'MHF_TRACE_ADHOC', 'MHF_HUB_TRACE', 'MHF_HUB_SEAT_PROBE', 'MHF_HALL_FAULT_TRACE', 'MHF_HALL_FIGURANT_EQUIPMENT') {
    Remove-Item -LiteralPath "Env:$name" -ErrorAction SilentlyContinue
}
if ($Diagnostic) {
    $env:MHF_HALL_FAULT_TRACE = '1'
    $env:MHF_HUB_TRACE = '1'
    $diagnosticLog = Join-Path $settingsDir ('diagnostic-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + "-$PID.log")
    Write-Host "Journal du diagnostic - $diagnosticLog"
}
if ($EquipementFigurants) { $env:MHF_HALL_FIGURANT_EQUIPMENT = '1' }
Push-Location -LiteralPath (Split-Path -Parent $settings.Game)
try {
    if ($Diagnostic) {
        # Windows PowerShell wraps native stderr in error records.
        $ErrorActionPreference = 'Continue'
        & $settings.Game @gameArgs 2> $diagnosticLog
        $ErrorActionPreference = 'Stop'
    } else {
        & $settings.Game @gameArgs
    }
    if ($LASTEXITCODE) { throw "Le jeu s'est termine avec le code $LASTEXITCODE." }
} finally {
    Pop-Location
}
