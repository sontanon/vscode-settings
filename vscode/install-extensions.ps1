<#
Installs extensions listed in extensions.txt using VS Code CLI in Windows PowerShell
#>
param(
    [string]$ExtensionsFile = "$PSScriptRoot\extensions.txt"
)

function Get-CodeCLI {
    $candidates = @('code', 'code-insiders')

    foreach ($c in $candidates) {
        $cmd = Get-Command $c -ErrorAction SilentlyContinue
        if ($cmd) { return $c }
    }
    return $null
}

$cli = Get-CodeCLI
if (-not $cli) {
    Write-Error "VS Code CLI not found. Ensure 'code' or 'code-insiders' is in PATH."
    exit 1
}

if (-not (Test-Path -Path $ExtensionsFile)) {
    Write-Error "Extensions file not found: $ExtensionsFile"
    exit 1
}

Get-Content $ExtensionsFile | ForEach-Object {
    $ext = $_.Trim()
    if ([string]::IsNullOrWhiteSpace($ext)) { return }
    Write-Host "Installing $ext..."
    & $cli --install-extension $ext 2>$null
}

Write-Host "Done installing extensions."
