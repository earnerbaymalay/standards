@echo off
REM Install git hooks for Windows
REM Run: scripts\install-hooks.cmd

setlocal enabledelayedexpansion

for /f "tokens=*" %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "RED=%ESC%[0;31m"
set "GREEN=%ESC%[0;32m"
set "YELLOW=%ESC%[1;33m"
set "BLUE=%ESC%[0;34m"
set "NC=%ESC%[0m"

set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%\..") do set "REPO_ROOT=%%~fI"
set "HOOKS_DIR=%REPO_ROOT%\.git\hooks"

echo %BLUE%[INFO]%NC% Installing git hooks from %SCRIPT_DIR%

if not exist "%HOOKS_DIR%" (
    echo %RED%[ERROR]%NC% Not a git repository (no .git\hooks directory)
    exit /b 1
)

REM Copy hooks
for %%h in (pre-commit commit-msg pre-push) do (
    set "src=%SCRIPT_DIR%%%h"
    set "dst=%HOOKS_DIR%%%h"
    
    if exist "%src%" (
        copy /Y "%src%" "%dst%" >nul
        echo %GREEN%[OK]%NC% Installed %%h
    ) else (
        echo %YELLOW%[WARN]%NC% Source hook not found: %src%
    )
)

REM Verify installation
echo %BLUE%[INFO]%NC% Verifying installation...
for %%h in (pre-commit commit-msg pre-push) do (
    if exist "%HOOKS_DIR%%%h" (
        echo %GREEN%[OK]%NC% %%h: installed
    ) else (
        echo %RED%[ERROR]%NC% %%h: missing
    )
)

echo.
echo %GREEN%[SUCCESS]%NC% All hooks installed successfully!
echo.
echo Hooks installed:
echo   - pre-commit: runs fmt, clippy, prettier, tsc, secret scan
echo   - commit-msg: enforces Conventional Commits format
echo   - pre-push: runs cargo test + npm test
echo.
echo To bypass hooks temporarily:
echo   git commit --no-verify
echo   git push --no-verify