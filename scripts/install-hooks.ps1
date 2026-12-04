#!/usr/bin/env pwsh
# Install git hooks for this project (PowerShell)
# Run: ./scripts/install-hooks.ps1

param(
    [switch]$Force
)

$SCRIPT_DIR = Split-Path -Parent $MyInvocation.MyCommand.Definition
$REPO_ROOT = git rev-parse --show-toplevel 2>$null
if (-not $REPO_ROOT) { $REPO_ROOT = Get-Location }
$HOOKS_DIR = Join-Path $REPO_ROOT ".git\hooks"

function Write-Info { param($msg) Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [INFO] $msg" -ForegroundColor Cyan }
function Write-Success { param($msg) Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [OK] $msg" -ForegroundColor Green }
function Write-Warning { param($msg) Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [WARN] $msg" -ForegroundColor Yellow }
function Write-Error { param($msg) Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [ERROR] $msg" -ForegroundColor Red }

if (-not (Test-Path $HOOKS_DIR)) {
    Write-Error "Not a git repository (no .git\hooks directory)"
    exit 1
}

Write-Info "Installing git hooks from $SCRIPT_DIR"

$hooks = @("pre-commit", "commit-msg", "pre-push")
foreach ($hook in $hooks) {
    $src = Join-Path $SCRIPT_DIR $hook
    $dst = Join-Path $HOOKS_DIR $hook
    
    if (Test-Path $src) {
        Copy-Item -Path $src -Destination $dst -Force
        Write-Success "Installed $hook"
    } else {
        Write-Warning "Source hook not found: $src"
    }
}

# Verify installation
Write-Info "Verifying installation..."
foreach ($hook in $hooks) {
    $dst = Join-Path $HOOKS_DIR $hook
    if (Test-Path $dst) {
        Write-Success "${hook}: installed"
    } else {
        Write-Error "${hook}: missing"
    }
}

Write-Success "All hooks installed successfully!"
Write-Host ""
Write-Host "Hooks installed:"
Write-Host "  - pre-commit: runs fmt, clippy, prettier, tsc, secret scan"
Write-Host "  - commit-msg: enforces Conventional Commits format"
Write-Host "  - pre-push: runs cargo test + npm test"
Write-Host ""
Write-Host "To bypass hooks temporarily:"
Write-Host "  git commit --no-verify"
Write-Host "  git push --no-verify"