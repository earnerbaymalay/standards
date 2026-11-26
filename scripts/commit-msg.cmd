@echo off
REM commit-msg hook for conventional commits (Windows)
REM Install: copy scripts\commit-msg.cmd .git\hooks\commit-msg

setlocal enabledelayedexpansion

for /f "tokens=*" %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "RED=%ESC%[0;31m"
set "GREEN=%ESC%[0;32m"
set "YELLOW=%ESC%[1;33m"
set "BLUE=%ESC%[0;34m"
set "NC=%ESC%[0m"

set "msg_file=%~1"
set /p msg=<"%msg_file%"

REM Skip merge commits
echo !msg! | findstr /R /C:"^Merge " >nul
if not errorlevel 1 (
    exit /b 0
)

REM Conventional commit regex (simplified for Windows findstr)
echo !msg! | findstr /R /C:"^feat(" /C:"^fix(" /C:"^docs(" /C:"^style(" /C:"^refactor(" /C:"^perf(" /C:"^test(" /C:"^chore(" /C:"^build(" /C:"^ci(" >nul
if errorlevel 1 (
    echo %RED%[ERROR]%NC% Commit message does not follow Conventional Commits format
    echo.
    echo Expected format: ^<type>(^<scope^>): ^<description^>
    echo.
    echo Valid types:
    echo   feat     - New feature
    echo   fix      - Bug fix
    echo   docs     - Documentation only
    echo   style    - Formatting, no code change
    echo   refactor - Code restructure, no behavior change
    echo   perf     - Performance improvement
    echo   test     - Add or fix tests
    echo   chore    - Maintenance, no code change
    echo   build    - Build system changes
    echo   ci       - CI/CD changes
    echo.
    echo Examples:
    echo   feat(auth): add OAuth2 login
    echo   fix(memory): resolve leak in buffer pool
    echo   docs(readme): add installation section
    echo   refactor(config): simplify schema validation
    echo.
    echo Your message: !msg!
    exit /b 1
)

REM Check for issue reference
echo !msg! | findstr /R /C:"Fixes #" /C:"Closes #" /C:"Refs #" >nul
if errorlevel 1 (
    echo %YELLOW%[WARN]%NC% Consider adding issue reference (Fixes #123)
)

echo %GREEN%[OK]%NC% Commit message format OK
exit /b 0