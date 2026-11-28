@echo off
REM Repository audit script (Windows) - DEBUG VERSION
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

echo DEBUG: TARGET_DIR=%TARGET_DIR%
echo DEBUG: CD=%CD%
dir README.md 2>nul && echo "README.md FOUND by dir" || echo "README.md NOT FOUND by dir"

REM Get repo name for display
for %%I in ("%TARGET_DIR%") do set "REPO_NAME=%%~nxI"

set PASS=0
set FAIL=0
set WARN=0

echo ========================================
echo   Repository Audit: %REPO_NAME%
echo ========================================
echo.

call :check "README.md exists" if exist README.md
call :check "LICENSE exists" if exist LICENSE
call :check ".gitignore exists" if exist .gitignore
call :check ".env.example exists" if exist .env.example
call :check "CONTRIBUTING.md exists" if exist CONTRIBUTING.md
call :check "CHANGELOG.md exists" if exist CHANGELOG.md

goto :summary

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

:summary
echo.
echo ========================================
echo   Summary
echo ========================================
echo %GREEN%Passed: %PASS%%NC%
echo %RED%Failed: %FAIL%%NC%
echo.

if %FAIL% gtr 0 exit /b 1
exit /b 0