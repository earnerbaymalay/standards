@echo off
REM pre-push hook for running tests (Windows)
REM Install: copy scripts\pre-push.cmd .git\hooks\pre-push

setlocal enabledelayedexpansion

for /f "tokens=*" %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "RED=%ESC%[0;31m"
set "GREEN=%ESC%[0;32m"
set "YELLOW=%ESC%[1;33m"
set "BLUE=%ESC%[0;34m"
set "NC=%ESC%[0m"

echo %BLUE%[INFO]%NC% Running pre-push checks...

echo %BLUE%[INFO]%NC% Running Rust tests...
cargo test --workspace --release 2>&1 | tail -20
if errorlevel 1 (
    echo %RED%[ERROR]%NC% Rust tests failed
    exit /b 1
)
echo %GREEN%[OK]%NC% Rust tests passed

if exist frontend (
    echo %BLUE%[INFO]%NC% Running frontend tests...
    cd frontend
    npm test 2>&1 | tail -20
    if errorlevel 1 (
        echo %RED%[ERROR]%NC% Frontend tests failed
        exit /b 1
    )
    cd ..
    echo %GREEN%[OK]%NC% Frontend tests passed
)

echo %GREEN%[SUCCESS]%NC% All pre-push checks passed!
exit /b 0