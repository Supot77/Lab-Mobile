<#
.SYNOPSIS
    Reusable environment & lab workflow helper for COE67-332 (all labs).

.EXAMPLE
    .\scripts\lab-env.ps1
    .\scripts\lab-env.ps1 -LaunchEmulator
    .\scripts\lab-env.ps1 -Lab lab01_profile -Test
#>
param(
    [string]$Lab = "",
    [switch]$LaunchEmulator,
    [switch]$Test
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot

Write-Host "=== 1. Flutter Doctor ===" -ForegroundColor Cyan
flutter doctor

Write-Host "`n=== 2. Connected Devices ===" -ForegroundColor Cyan
flutter devices

if ($LaunchEmulator) {
    Write-Host "`n=== 3. Launching Android Emulator (Medium_Phone_API_37.0) ===" -ForegroundColor Cyan
    flutter emulators --launch Medium_Phone_API_37.0
}

if ($Lab -ne "") {
    $LabPath = Join-Path $RepoRoot $Lab
    if (-not (Test-Path $LabPath)) {
        throw "Lab folder not found: $LabPath"
    }

    if ($Test) {
        Write-Host "`n=== 4. Running flutter test in $Lab ===" -ForegroundColor Cyan
        Push-Location $LabPath
        try {
            flutter test
        }
        finally {
            Pop-Location
        }
    }
}

Write-Host "`n=== Git Status (Monorepo Root) ===" -ForegroundColor Cyan
git -C $RepoRoot status --short
