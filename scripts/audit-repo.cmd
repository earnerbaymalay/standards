@echo off
REM Repository audit script (Windows) - FIXED VERSION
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

REM Get repo name for display
for %%I in ("%TARGET_DIR%") do set "REPO_NAME=%%~nxI"

set PASS=0
set FAIL=0
set WARN=0

echo ========================================
echo   Repository Audit: %REPO_NAME%
echo ========================================
echo.

call :check_file "README.md" "README.md exists"
call :check_file "LICENSE" "LICENSE exists"
call :check_file ".gitignore" ".gitignore exists"
call :check_file ".env.example" ".env.example exists"
call :check_file "CONTRIBUTING.md" "CONTRIBUTING.md exists"
call :check_file "CHANGELOG.md" "CHANGELOG.md exists"

echo %BLUE%[INFO]%NC% Checking CI/CD...
call :check_file ".github\workflows\ci.yml" "CI workflow exists"
call :check_file_warn ".github\workflows\release.yml" "Release workflow exists"
call :check_file_warn ".github\dependabot.yml" "Dependabot config exists"
call :check_file_warn ".github\workflows\deploy-pages.yml" "Pages deploy workflow exists"

if exist Cargo.toml (
    echo %BLUE%[INFO]%NC% Checking Rust...
    call :check_cmd "cargo fmt passes" cargo fmt --all -- --check
    call :check_cmd "cargo clippy passes" cargo clippy --workspace -- -D warnings
    call :check_cmd_warn "cargo test passes" cargo test --workspace --release
)

if exist frontend (
    echo %BLUE%[INFO]%NC% Checking frontend...
    cd frontend
    call :check_cmd_warn "npm install works" npm ci
    call :check_cmd_warn "prettier passes" npx prettier --check .
    call :check_cmd_warn "TypeScript compiles" npx tsc --noEmit
    call :check_cmd_warn "npm test passes" npm test
    cd ..
)

echo %BLUE%[INFO]%NC% Checking branding...
call :check_cmd_warn "Nocta accent in README" findstr /C:"d4a843" README.md
call :check_cmd_warn "Flat-square badges" findstr /C:"flat-square" README.md
call :check_cmd_warn "Nocta theme mentioned" findstr /I /C:"nocta" README.md

echo %BLUE%[INFO]%NC% Checking git hooks...
if exist .git\hooks (
    call :check_file_warn ".git\hooks\pre-commit" "pre-commit hook"
    call :check_file_warn ".git\hooks\commit-msg" "commit-msg hook"
    call :check_file_warn ".git\hooks\pre-push" "pre-push hook"
)

echo %BLUE%[INFO]%NC% Checking documentation...
call :check_file_warn "ARCHITECTURE.md" "ARCHITECTURE.md"
call :check_file_warn "DECISIONS.md" "DECISIONS.md"
call :check_file_warn "SPEC.md" "SPEC.md"
call :check_file_warn "docs" "docs/ directory"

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

:check_file
set "file=%~1"
set "desc=%~2"
dir /b "%file%" >nul 2>nul
if not errorlevel 1 (
    echo %GREEN%[OK]%NC% %desc%
    set /a PASS+=1
) else (
    echo %RED%[FAIL]%NC% %desc%
    set /a FAIL+=1
)
goto :eof

:check_file_warn
set "file=%~1"
set "desc=%~2"
dir /b "%file%" >nul 2>nul
if not errorlevel 1 (
    echo %GREEN%[OK]%NC% %desc%
    set /a PASS+=1
) else (
    echo %YELLOW%[WARN]%NC% %desc%
    set /a WARN+=1
)
goto :eof

:check_cmd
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

:check_cmd_warn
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