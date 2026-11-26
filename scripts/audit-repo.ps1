#!/usr/bin/env pwsh
# Repository audit script (PowerShell)
# Run: ./scripts/audit-repo.ps1 [path]

param(
    [string]$Path = "."
)

$TARGET_DIR = Resolve-Path $Path
Set-Location $TARGET_DIR

$PASS = 0
$FAIL = 0
$WARN = 0

function Write-Info { param($msg) Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [INFO] $msg" -ForegroundColor Cyan }
function Write-Success { param($msg) Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [OK] $msg" -ForegroundColor Green }
function Write-Warning { param($msg) Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [WARN] $msg" -ForegroundColor Yellow }
function Write-Error { param($msg) Write-Host "[$(Get-Date -Format 'HH:mm:ss')] [FAIL] $msg" -ForegroundColor Red }

function Check { param($desc, $scriptblock)
    Write-Host -NoNewline "  $desc... "
    if (& $scriptblock) {
        Write-Host "[OK]" -ForegroundColor Green
        $global:PASS++
    } else {
        Write-Host "[FAIL]" -ForegroundColor Red
        $global:FAIL++
    }
}

function CheckWarn { param($desc, $scriptblock)
    Write-Host -NoNewline "  $desc... "
    if (& $scriptblock) {
        Write-Host "[OK]" -ForegroundColor Green
        $global:PASS++
    } else {
        Write-Host "[WARN]" -ForegroundColor Yellow
        $global:WARN++
    }
}

Write-Host "========================================"
Write-Host "  Repository Audit: $(Split-Path $TARGET_DIR -Leaf)"
Write-Host "========================================"
Write-Host ""

Write-Info "Checking required files..."
Check "README.md exists" { Test-Path README.md }
Check "LICENSE exists" { Test-Path LICENSE }
Check ".gitignore exists" { Test-Path .gitignore }
Check ".env.example exists" { Test-Path .env.example }
Check "CONTRIBUTING.md exists" { Test-Path CONTRIBUTING.md }
Check "CHANGELOG.md exists" { Test-Path CHANGELOG.md }

Write-Info "Checking CI/CD..."
Check "CI workflow exists" { Test-Path .github/workflows/ci.yml }
CheckWarn "Release workflow exists" { Test-Path .github/workflows/release.yml }
CheckWarn "Dependabot config exists" { Test-Path .github/dependabot.yml }
CheckWarn "Pages deploy workflow exists" { Test-Path .github/workflows/deploy-pages.yml }

Write-Info "Checking code standards..."
if (Test-Path Cargo.toml) {
    Check "cargo fmt passes" { cargo fmt --all -- --check }
    Check "cargo clippy passes" { cargo clippy --workspace -- -D warnings }
    CheckWarn "cargo test passes" { cargo test --workspace --release }
}

if (Test-Path frontend) {
    Push-Location frontend
    CheckWarn "npm install works" { npm ci }
    CheckWarn "prettier passes" { npx prettier --check . }
    CheckWarn "TypeScript compiles" { npx tsc --noEmit }
    CheckWarn "npm test passes" { npm test }
    Pop-Location
}

Write-Info "Checking branding..."
CheckWarn "Nocta accent in README" { Select-String -Path README.md -Pattern 'd4a843' }
CheckWarn "Flat-square badges" { Select-String -Path README.md -Pattern 'flat-square' }
CheckWarn "Nocta theme mentioned" { Select-String -Path README.md -Pattern 'nocta' -CaseSensitive:$false }

Write-Info "Checking git hooks..."
if (Test-Path .git/hooks) {
    CheckWarn "pre-commit hook installed" { Test-Path .git/hooks/pre-commit }
    CheckWarn "commit-msg hook installed" { Test-Path .git/hooks/commit-msg }
    CheckWarn "pre-push hook installed" { Test-Path .git/hooks/pre-push }
}

Write-Info "Checking documentation..."
CheckWarn "ARCHITECTURE.md exists" { Test-Path ARCHITECTURE.md }
CheckWarn "DECISIONS.md exists" { Test-Path DECISIONS.md }
CheckWarn "SPEC.md exists" { Test-Path SPEC.md }
CheckWarn "docs/ directory exists" { Test-Path docs }

Write-Host ""
Write-Host "========================================"
Write-Host "  Summary"
Write-Host "========================================"
Write-Host "  Passed: $PASS" -ForegroundColor Green
Write-Host "  Warnings: $WARN" -ForegroundColor Yellow
Write-Host "  Failed: $FAIL" -ForegroundColor Red
Write-Host ""

if ($FAIL -gt 0) { exit 1 } else { exit 0 }