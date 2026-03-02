@echo off

:: --- admin check ---
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] This command requires Administrator privileges.
    exit /b 1
)

:: --- arg check ---
if "%~1"=="" (
    echo Usage: killp ^<PID^>
    exit /b 1
)

echo Killing PID %1 ...
taskkill /F /PID %1
