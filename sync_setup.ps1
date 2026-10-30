<#
.SYNOPSIS
    Antigravity 2.0 & Antigravity IDE Cloud Sync Setup Tool
.DESCRIPTION
    Automates the synchronization of Skills, Rules (GEMINI.md), MCP configuration,
    and Workflows across Windows machines using Google Drive.
#>

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::InputEncoding  = [System.Text.Encoding]::UTF8
$Host.UI.RawUI.WindowTitle = "Antigravity Cloud Sync Setup Tool (v2.0)"

# 1. Administrator Check and Auto-Elevation
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "=======================================================" -ForegroundColor Yellow
    Write-Host " [NOTICE] Administrator privileges required for symlinks." -ForegroundColor Yellow
    Write-Host " Attempting automatic elevation..." -ForegroundColor Yellow
    Write-Host "=======================================================" -ForegroundColor Yellow
    try {
        Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs -ErrorAction Stop
        exit
    } catch {
        Write-Host "`n[NOTICE] Please right-click on sync_setup.bat and select 'Run as administrator'," -ForegroundColor Yellow
        Write-Host "or open PowerShell as Administrator and run: .\sync_setup.ps1" -ForegroundColor Yellow
        Write-Host ""
        Read-Host "Press Enter to exit"
        exit 1
    }
}

Clear-Host
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "   Antigravity Cloud Sync Setup Tool (v2.0)" -ForegroundColor Cyan
Write-Host "   Supported: Antigravity 2.0 + Antigravity IDE" -ForegroundColor Cyan
Write-Host "   Sync items: Skills, Rules (GEMINI.md), MCP, Workflows" -ForegroundColor Cyan
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host ""

$scriptDir = $PSScriptRoot
$localGeminiDir = Join-Path $env:USERPROFILE ".gemini"
$localConfigDir = Join-Path $localGeminiDir "config"
$localIdeDir    = Join-Path $localGeminiDir "antigravity-ide"

# Ensure local directories exist
foreach ($dir in @($localGeminiDir, $localConfigDir, $localIdeDir)) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
}

# Auto-detect default Google Drive path from script location if applicable
$suggestedPath = ""
try {
    $parentCandidate = (Get-Item "$scriptDir\..\..").FullName
    if (Test-Path $parentCandidate) {
        $suggestedPath = $parentCandidate
    }
} catch {}

# 2. Input Drive Path
while ($true) {
    Write-Host "Enter your Google Drive Sync Folder Path:" -ForegroundColor White
    if ($suggestedPath -ne "") {
        Write-Host "Detected default: $suggestedPath" -ForegroundColor DarkGray
        Write-Host "Press Enter to use detected path, or paste your custom path:" -ForegroundColor DarkGray
    } else {
        Write-Host "(Example: Z:\我的雲端硬碟\Antigravity_Sync or G:\My Drive\Antigravity_Sync)" -ForegroundColor DarkGray
    }
    
    $inputPath = Read-Host "Path"
    if ([string]::IsNullOrWhiteSpace($inputPath)) {
        if ($suggestedPath -ne "") {
            $drivePath = $suggestedPath
        } else {
            Write-Host "[ERROR] Path cannot be empty!`n" -ForegroundColor Red
            continue
        }
    } else {
        $drivePath = $inputPath.Trim().Trim('"').Trim("'")
    }

    if (-not (Test-Path $drivePath)) {
        Write-Host "`n[WARNING] Directory '$drivePath' does not exist." -ForegroundColor Yellow
        $create = Read-Host "Do you want to create it now? (Y/N)"
        if ($create -match "^[Yy]$") {
            try {
                New-Item -ItemType Directory -Path $drivePath -Force | Out-Null
                Write-Host "Directory created successfully." -ForegroundColor Green
                break
            } catch {
                Write-Host "[ERROR] Failed to create '$drivePath'. Please verify path/permissions.`n" -ForegroundColor Red
                continue
            }
        }
    } else {
        break
    }
}

# Create backup folder
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backupDir = Join-Path $localGeminiDir "backup_$timestamp"

function Safe-RemoveJunctionOrDir($path) {
    if (Test-Path $path) {
        $item = Get-Item $path -Force
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            cmd /c "rmdir /q `"$path`"" 2>`$null
        } else {
            if (-not (Test-Path $backupDir)) { New-Item -ItemType Directory -Path $backupDir -Force | Out-Null }
            $leaf = Split-Path $path -Leaf
            Move-Item -Path $path -Destination (Join-Path $backupDir $leaf) -Force
        }
    }
}

function Safe-RemoveSymlinkOrFile($path) {
    if (Test-Path $path) {
        $item = Get-Item $path -Force
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            Remove-Item $path -Force
        } else {
            if (-not (Test-Path $backupDir)) { New-Item -ItemType Directory -Path $backupDir -Force | Out-Null }
            $leaf = Split-Path $path -Leaf
            Copy-Item -Path $path -Destination (Join-Path $backupDir $leaf) -Force
            Remove-Item $path -Force
        }
    }
}

function Create-SafeJunction($linkPath, $targetPath) {
    Safe-RemoveJunctionOrDir $linkPath
    New-Item -ItemType Junction -Path $linkPath -Value $targetPath -Force | Out-Null
}

function Create-SafeSymlink($linkPath, $targetPath) {
    Safe-RemoveSymlinkOrFile $linkPath
    cmd /c "mklink `"$linkPath`" `"$targetPath`"" > $null
}

# 3. Select Mode
while ($true) {
    Write-Host "`n=======================================================" -ForegroundColor Cyan
    Write-Host "Select Setup Mode:" -ForegroundColor White
    Write-Host "1. Computer A (First Setup: Move local configs to Cloud)"
    Write-Host "2. Computer B (Sync Existing: Link Cloud configs to this PC)"
    Write-Host "3. Migrate & Upgrade (Deploy modern Skills to Cloud and Link)"
    Write-Host "4. Exit"
    Write-Host "=======================================================" -ForegroundColor Cyan
    $mode = Read-Host "Choice (1-4)"

    switch ($mode.Trim()) {
        "1" { $selectedMode = "A"; break }
        "2" { $selectedMode = "B"; break }
        "3" { $selectedMode = "Upgrade"; break }
        "4" { exit }
        default { Write-Host "Invalid choice, please select 1, 2, 3, or 4." -ForegroundColor Red }
    }
    if ($selectedMode) { break }
}

$cloudSkills    = Join-Path $drivePath "skills"
$cloudRules     = Join-Path $drivePath "GEMINI.md"
$cloudMcp       = Join-Path $drivePath "mcp_config.json"
$cloudWorkflows = Join-Path $drivePath "global_workflows"
$migratedSkills = Join-Path $scriptDir "migrated_skills"

# Execute Selected Mode
Write-Host "`nProcessing configuration..." -ForegroundColor Green

if ($selectedMode -eq "Upgrade" -or $selectedMode -eq "A") {
    # Deploy skills if cloud skills folder doesn't exist or during upgrade
    if (-not (Test-Path $cloudSkills)) {
        New-Item -ItemType Directory -Path $cloudSkills -Force | Out-Null
    }
    if (Test-Path $migratedSkills) {
        Write-Host "Deploying 6 modern skills to cloud skills folder..." -ForegroundColor Cyan
        Copy-Item -Path "$migratedSkills\*" -Destination $cloudSkills -Recurse -Force
        Write-Host "[OK] Skills deployed to $cloudSkills" -ForegroundColor Green
    }
}

if ($selectedMode -eq "A") {
    # Computer A: Move local files to cloud if not already there
    $localRules = Join-Path $localGeminiDir "GEMINI.md"
    if ((Test-Path $localRules) -and (-not (Test-Path $cloudRules))) {
        Move-Item -Path $localRules -Destination $cloudRules -Force
    }

    $localMcpConfig = Join-Path $localConfigDir "mcp_config.json"
    $localIdeMcp    = Join-Path $localIdeDir "mcp_config.json"
    if ((Test-Path $localMcpConfig) -and (-not (Test-Path $cloudMcp))) {
        Move-Item -Path $localMcpConfig -Destination $cloudMcp -Force
    } elseif ((Test-Path $localIdeMcp) -and (-not (Test-Path $cloudMcp))) {
        Move-Item -Path $localIdeMcp -Destination $cloudMcp -Force
    }
}

# Check existence for Computer B
if ($selectedMode -eq "B") {
    if ((-not (Test-Path $cloudRules)) -and (-not (Test-Path $cloudSkills))) {
        Write-Host "`n[ERROR] Cloud configs not found in '$drivePath'!" -ForegroundColor Red
        Write-Host "Please ensure Computer A or Mode 3 (Upgrade) has run first." -ForegroundColor Yellow
        Read-Host "`nPress Enter to exit"
        exit
    }
}

# Create Junctions and Symlinks
Write-Host "Setting up Symbolic Links and Junctions..." -ForegroundColor Cyan

# 1. Rules (GEMINI.md)
if (Test-Path $cloudRules) {
    Create-SafeSymlink (Join-Path $localGeminiDir "GEMINI.md") $cloudRules
    Write-Host "[OK] Rules: $localGeminiDir\GEMINI.md" -ForegroundColor Green
}

# 2. MCP Config
if (Test-Path $cloudMcp) {
    Create-SafeSymlink (Join-Path $localConfigDir "mcp_config.json") $cloudMcp
    Create-SafeSymlink (Join-Path $localIdeDir "mcp_config.json") $cloudMcp
    Write-Host "[OK] MCP: config\mcp_config.json and antigravity-ide\mcp_config.json" -ForegroundColor Green
}

# 3. Skills
if (Test-Path $cloudSkills) {
    Create-SafeJunction (Join-Path $localConfigDir "skills") $cloudSkills
    Create-SafeJunction (Join-Path $localIdeDir "skills") $cloudSkills
    Write-Host "[OK] Skills: config\skills and antigravity-ide\skills" -ForegroundColor Green
}

# 4. Workflows (Legacy Backward Compatibility)
if (Test-Path $cloudWorkflows) {
    Create-SafeJunction (Join-Path $localConfigDir "global_workflows") $cloudWorkflows
    Write-Host "[OK] Legacy Workflows: config\global_workflows" -ForegroundColor Green
}

Write-Host "`n=======================================================" -ForegroundColor Cyan
Write-Host " [SUCCESS] Antigravity Sync setup completed successfully!" -ForegroundColor Green
if (Test-Path $backupDir) {
    Write-Host " Original local files backed up to: $backupDir" -ForegroundColor DarkGray
}
Write-Host "`n * IMPORTANT: Please completely restart Antigravity 2.0" -ForegroundColor Yellow
Write-Host "   and your Antigravity IDE / VS Code for changes to apply." -ForegroundColor Yellow
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host ""
Read-Host "Press Enter to exit"
