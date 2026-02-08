# install.ps1 - Install Hacker Nord theme for Windows Terminal + PowerShell
# Run: powershell -ExecutionPolicy Bypass -File install.ps1

$ErrorActionPreference = "Stop"

Write-Host "=== Hacker Nord - Windows Terminal Installer ===" -ForegroundColor Cyan
Write-Host ""

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# --- 1. Install Hack font ---
Write-Host "[1/4] Checking Hack font..." -ForegroundColor Yellow
$hackInstalled = (Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts" -ErrorAction SilentlyContinue).PSObject.Properties |
    Where-Object { $_.Name -like "Hack*" }

if (-not $hackInstalled) {
    Write-Host "       Hack font not found. Installing via winget..." -ForegroundColor Gray
    try {
        winget install --id SourceFoundry.HackFonts --accept-source-agreements --accept-package-agreements --silent
        Write-Host "       Hack font installed." -ForegroundColor Green
    } catch {
        Write-Host "       WARNING: Could not install Hack font automatically." -ForegroundColor Red
        Write-Host "       Download manually from: https://github.com/source-foundry/Hack/releases" -ForegroundColor Red
    }
} else {
    Write-Host "       Hack font already installed." -ForegroundColor Green
}

# --- 2. Copy Windows Terminal settings ---
Write-Host "[2/4] Installing Windows Terminal settings..." -ForegroundColor Yellow
$wtSettingsDir = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState"
$wtPreviewDir  = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminalPreview_8wekyb3d8bbwe\LocalState"

$installed = $false
foreach ($dir in @($wtSettingsDir, $wtPreviewDir)) {
    if (Test-Path $dir) {
        $target = Join-Path $dir "settings.json"
        if (Test-Path $target) {
            $backupPath = Join-Path $dir "settings.backup.json"
            Copy-Item $target $backupPath -Force
            Write-Host "       Backed up existing settings to: $backupPath" -ForegroundColor Gray
        }
        Copy-Item (Join-Path $scriptDir "settings.json") $target -Force
        Write-Host "       Installed to: $target" -ForegroundColor Green
        $installed = $true
    }
}

# Also check for unpackaged (scoop/GitHub release) install
$wtScoopDir = "$env:LOCALAPPDATA\Microsoft\Windows Terminal"
if (Test-Path $wtScoopDir) {
    $target = Join-Path $wtScoopDir "settings.json"
    if (Test-Path $target) {
        $backupPath = Join-Path $wtScoopDir "settings.backup.json"
        Copy-Item $target $backupPath -Force
        Write-Host "       Backed up existing settings to: $backupPath" -ForegroundColor Gray
    }
    Copy-Item (Join-Path $scriptDir "settings.json") $target -Force
    Write-Host "       Installed to: $target" -ForegroundColor Green
    $installed = $true
}

if (-not $installed) {
    Write-Host "       WARNING: Windows Terminal settings directory not found." -ForegroundColor Red
    Write-Host "       Is Windows Terminal installed?" -ForegroundColor Red
}

# --- 3. Install PowerShell prompt profile ---
Write-Host "[3/4] Installing PowerShell prompt..." -ForegroundColor Yellow

$configDir = Join-Path $env:USERPROFILE ".config\kitty-wt"
if (-not (Test-Path $configDir)) {
    New-Item -ItemType Directory -Path $configDir -Force | Out-Null
}
Copy-Item (Join-Path $scriptDir "prompt.ps1") (Join-Path $configDir "prompt.ps1") -Force
Write-Host "       Copied prompt.ps1 to: $configDir" -ForegroundColor Green

# Add sourcing line to PowerShell profile (if not already present)
$profileDir = Split-Path -Parent $PROFILE
if (-not (Test-Path $profileDir)) {
    New-Item -ItemType Directory -Path $profileDir -Force | Out-Null
}
if (-not (Test-Path $PROFILE)) {
    New-Item -ItemType File -Path $PROFILE -Force | Out-Null
}

$sourceLine = '. "$env:USERPROFILE\.config\kitty-wt\prompt.ps1"'
$profileContent = Get-Content $PROFILE -Raw -ErrorAction SilentlyContinue
if (-not $profileContent -or $profileContent -notlike "*kitty-wt*prompt.ps1*") {
    Add-Content -Path $PROFILE -Value "`n# Hacker Nord prompt (kitty-style)`n$sourceLine"
    Write-Host "       Added prompt sourcing to: $PROFILE" -ForegroundColor Green
} else {
    Write-Host "       Profile already sources prompt.ps1" -ForegroundColor Green
}

# --- 4. CMD prompt (via AutoRun registry) ---
Write-Host "[4/4] Configuring CMD prompt colors..." -ForegroundColor Yellow

# Create a cmd init script that sets the prompt
$cmdInit = Join-Path $configDir "cmd_init.cmd"
@"
@echo off
prompt $E[1;32m%USERNAME%@%COMPUTERNAME% $E[1;34m$P$E[0m$$
"@ | Set-Content -Path $cmdInit -Encoding ASCII

# Set CMD AutoRun to load our init script
$regPath = "HKCU:\Software\Microsoft\Command Processor"
$currentAutoRun = (Get-ItemProperty -Path $regPath -Name AutoRun -ErrorAction SilentlyContinue).AutoRun

if (-not $currentAutoRun -or $currentAutoRun -notlike "*cmd_init.cmd*") {
    $newAutoRun = if ($currentAutoRun) { "$currentAutoRun & `"$cmdInit`"" } else { "`"$cmdInit`"" }
    Set-ItemProperty -Path $regPath -Name AutoRun -Value $newAutoRun
    Write-Host "       Set CMD AutoRun to load prompt colors." -ForegroundColor Green
} else {
    Write-Host "       CMD AutoRun already configured." -ForegroundColor Green
}

Write-Host ""
Write-Host "=== Installation complete! ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "What was installed:" -ForegroundColor White
Write-Host "  - Windows Terminal color scheme: Hacker Nord (Nord palette, #1D2128 background)" -ForegroundColor Gray
Write-Host "  - Font: Hack 14pt" -ForegroundColor Gray
Write-Host "  - PowerShell prompt: green user@host, blue path, yellow git branch" -ForegroundColor Gray
Write-Host "  - CMD prompt: green user@host, blue path" -ForegroundColor Gray
Write-Host "  - Tab bar: Nord dark (#242933)" -ForegroundColor Gray
Write-Host "  - Cursor: Frost cyan (#88C0D0)" -ForegroundColor Gray
Write-Host ""
Write-Host "Restart Windows Terminal to see changes." -ForegroundColor Yellow
