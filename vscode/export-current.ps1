<#
Exports the current user's VS Code settings into the repository for Windows PowerShell.
#>
[CmdletBinding()]
param(
    [string]$RepoDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)\.."
)

$userDir = Join-Path -Path $env:APPDATA -ChildPath "Code\User"

Write-Host "Exporting settings from $userDir to $RepoDir\vscode"

$dest = Join-Path -Path $RepoDir -ChildPath 'vscode'
New-Item -ItemType Directory -Path $dest -Force | Out-Null
New-Item -ItemType Directory -Path (Join-Path $dest 'snippets') -Force | Out-Null

foreach ($file in @('settings.json', 'keybindings.json')) {
    $src = Join-Path -Path $userDir -ChildPath $file
    if (Test-Path $src) { Copy-Item -Path $src -Destination (Join-Path $dest $file) -Force }
}

# snippets
$snips = Join-Path -Path $userDir -ChildPath 'snippets'
if (Test-Path $snips) {
    Get-ChildItem -Path $snips -File | ForEach-Object { Copy-Item -Path $_.FullName -Destination (Join-Path $dest 'snippets') -Force }
}

# Export extensions
$codeCLI = (Get-Command code -ErrorAction SilentlyContinue) -or (Get-Command code-insiders -ErrorAction SilentlyContinue)
if ($codeCLI) {
    & $codeCLI --list-extensions > (Join-Path $dest 'extensions.txt')
    & $codeCLI --list-extensions --show-versions > (Join-Path $dest 'extensions-with-versions.txt')
}

Write-Host "Export complete. Commit or review files in $dest if needed."