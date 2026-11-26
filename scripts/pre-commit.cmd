@echo off
REM pre-commit hook for Rust + TypeScript projects (Windows)
REM Install: copy scripts\pre-commit.cmd .git\hooks\pre-commit

setlocal enabledelayedexpansion

for /f "tokens=*" %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "RED=%ESC%[0;31m"
set "GREEN=%ESC%[0;32m"
set "YELLOW=%ESC%[1;33m"
set "BLUE=%ESC%[0;34m"
set "NC=%ESC%[0m"

REM Get staged files
for /f "tokens=*" %%f in ('git diff --name-only --cached') do set "staged_files=!staged_files! %%f"

if "!staged_files!"=="" (
    echo %BLUE%[INFO]%NC% No staged files
    exit /b 0
)

REM Check for Rust files
echo !staged_files! | findstr /R "\.rs$" >nul
if not errorlevel 1 (
    echo %BLUE%[INFO]%NC% Running Rust checks...
    
    echo %BLUE%[INFO]%NC% Checking Rust formatting...
    cargo fmt --all -- --check >nul 2>nul
    if errorlevel 1 (
        echo %RED%[ERROR]%NC% Rust formatting check failed. Run 'cargo fmt --all'
        exit /b 1
    )
    echo %GREEN%[OK]%NC% Rust formatting OK
    
    echo %BLUE%[INFO]%NC% Running clippy...
    cargo clippy --workspace -- -D warnings >nul 2>nul
    if errorlevel 1 (
        echo %RED%[ERROR]%NC% Clippy check failed
        exit /b 1
    )
    echo %GREEN%[OK]%NC% Clippy OK
)

REM Check for TypeScript files
echo !staged_files! | findstr /R "\.ts$ \.tsx$ \.js$ \.jsx$" >nul
if not errorlevel 1 if exist frontend (
    echo %BLUE%[INFO]%NC% Running frontend checks...
    cd frontend
    
    echo %BLUE%[INFO]%NC% Checking Prettier formatting...
    npx prettier --check . >nul 2>nul
    if errorlevel 1 (
        echo %RED%[ERROR]%NC% Prettier check failed. Run 'npx prettier --write .'
        exit /b 1
    )
    echo %GREEN%[OK]%NC% Prettier OK
    
    echo %BLUE%[INFO]%NC% TypeScript type check...
    npx tsc --noEmit >nul 2>nul
    if errorlevel 1 (
        echo %RED%[ERROR]%NC% TypeScript check failed
        exit /b 1
    )
    echo %GREEN%[OK]%NC% TypeScript OK
    
    cd ..
)

REM Check for secrets
echo %BLUE%[INFO]%NC% Scanning for secrets...
echo !staged_files! | xargs grep -l -i -E "api[_-]?key|secret|password|token|private[_-]?key" 2>nul | findstr /R "." >nul
if not errorlevel 1 (
    echo %RED%[ERROR]%NC% Potential secrets found in staged files!
    exit /b 1
)
echo %GREEN%[OK]%NC% No secrets detected

echo %GREEN%[SUCCESS]%NC% All pre-commit checks passed!
exit /b 0