@echo off
REM Repository audit script (Windows)
REM Run: scripts\audit-repo.cmd [path]

setlocal enabledelayedexpansion

for /f "tokens=*" %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "RED=%ESC%[0;31m"
set "GREEN=%ESC%[0;32m"
set "YELLOW=%ESC%[1;33m"
set "BLUE=%ESC%[0;34m"
set "NC=%ESC%[0m"

set "TARGET_DIR=%~1"
if "%TARGET_DIR%"=="" set "TARGET_DIR=%CD%"
cd /d "%TARGET_DIR%"

set PASS=0
set FAIL=0
set WARN=0

echo ========================================
echo   Repository Audit: %~n1
echo ========================================
echo.

call :check "README.md exists" if exist README.md
call :check "LICENSE exists" if exist LICENSE
call :check ".gitignore exists" if exist .gitignore
call :check ".env.example exists" if exist .env.example
call :check "CONTRIBUTING.md exists" if exist CONTRIBUTING.md
call :check "CHANGELOG.md exists" if exist CHANGELOG.md

echo %BLUE%[INFO]%NC% Checking CI/CD...
call :check "CI workflow exists" if exist .github\workflows\ci.yml
call :check_warn "Release workflow exists" if exist .github\workflows\release.yml
call :check_warn "Dependabot config exists" if exist .github\dependabot.yml
call :check_warn "Pages deploy workflow exists" if exist .github\workflows\deploy-pages.yml

if exist Cargo.toml (
    echo %BLUE%[INFO]%NC% Checking Rust...
    call :check "cargo fmt passes" cargo fmt --all -- --check
    call :check "cargo clippy passes" cargo clippy --workspace -- -D warnings
    call :check_warn "cargo test passes" cargo test --workspace --release
)

if exist frontend (
    echo %BLUE%[INFO]%NC% Checking frontend...
    cd frontend
    call :check_warn "npm install works" npm ci
    call :check_warn "prettier passes" npx prettier --check .
    call :check_warn "TypeScript compiles" npx tsc --noEmit
    call :check_warn "npm test passes" npm test
    cd ..
)

echo %BLUE%[INFO]%NC% Checking branding...
call :check_warn "Nocta accent in README" findstr /C:"d4a843" README.md
call :check_warn "Flat-square badges" findstr /C:"flat-square" README.md
call :check_warn "Nocta theme mentioned" findstr /I /C:"nocta" README.md

echo %BLUE%[INFO]%NC% Checking git hooks...
if exist .git\hooks (
    call :check_warn "pre-commit hook" if exist .git\hooks\pre-commit
    call :check_warn "commit-msg hook" if exist .git\hooks\commit-msg
    call :check_warn "pre-push hook" if exist .git\hooks\pre-push
)

echo %BLUE%[INFO]%NC% Checking documentation...
call :check_warn "ARCHITECTURE.md" if exist ARCHITECTURE.md
call :check_warn "DECISIONS.md" if exist DECISIONS.md
call :check_warn "SPEC.md" if exist SPEC.md
call :check_warn "docs/ directory" if exist docs

echo.
echo ========================================
echo   Summary
echo ========================================
echo %GREEN%Passed: %PASS%%NC%
echo %YELLOW%Warnings: %WARN%%NC%
echo %RED%Failed: %FAIL%%NC%
echo.

if %FAIL% gtr 0 exit /b 1
exit /b 0

:check
set "desc=%~1"
shift
%* >nul 2>nul
if not errorlevel 1 (
    echo %GREEN%[OK]%NC% %desc%
    set /a PASS+=1
) else (
    echo %RED%[FAIL]%NC% %desc%
    set /a FAIL+=1
)
goto :eof

:check_warn
set "desc=%~1"
shift
%* >nul 2>nul
if not errorlevel 1 (
    echo %GREEN%[OK]%NC% %desc%
    set /a PASS+=1
) else (
    echo %YELLOW%[WARN]%NC% %desc%
    set /a WARN+=1
)
goto :eof