<#
Restores settings & keybindings from repository to the user's VS Code user folder on Windows.
Creates a timestamped backup of existing files under %USERPROFILE%\vscode-settings-backup-<timestamp>.
#>
[CmdletBinding()]
param(
    [string]$RepoDir = "$PSScriptRoot"
)

$timestamp = Get-Date -Format 'yyyyMMddTHHmmss'
$backupDir = Join-Path -Path $env:USERPROFILE -ChildPath "vscode-settings-backup-$timestamp"
$userDir = Join-Path -Path $env:APPDATA -ChildPath "Code\User"

Write-Host "Backing up existing settings to $backupDir"
New-Item -ItemType Directory -Path $backupDir -Force | Out-Null

foreach ($f in @('settings.json', 'keybindings.json')) {
    $userFile = Join-Path $userDir $f
    if (Test-Path $userFile) {
        Copy-Item -Path $userFile -Destination $backupDir -Recurse -Force
    }
}

# copy settings
$repoSettings = Join-Path -Path $RepoDir -ChildPath 'settings.json'
$repoKeybindings = Join-Path -Path $RepoDir -ChildPath 'keybindings.json'
$repoSnippetsDir = Join-Path -Path $RepoDir -ChildPath 'snippets'

if (Test-Path $repoSettings) { Copy-Item -Path $repoSettings -Destination $userDir -Force }
if (Test-Path $repoKeybindings) { Copy-Item -Path $repoKeybindings -Destination $userDir -Force }

# Snippets
if (Test-Path $repoSnippetsDir) {
    $targetSnippets = Join-Path -Path $userDir -ChildPath 'snippets'
    New-Item -ItemType Directory -Path $targetSnippets -Force | Out-Null
    Get-ChildItem -Path $repoSnippetsDir -File | ForEach-Object {
        Copy-Item -Path $_.FullName -Destination $targetSnippets -Force
    }
}

Write-Host "Settings restored. Reload or restart VS Code to apply changes."