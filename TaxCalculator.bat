@echo off
setlocal
set "SCRIPT_PATH=%~dp0TaxCalculator.ps1"

if not exist "%SCRIPT_PATH%" (
    echo Could not find TaxCalculator.ps1.
    echo Keep TaxCalculator.bat and TaxCalculator.ps1 together in the same folder.
    pause
    exit /b 1
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Minimized -File "%SCRIPT_PATH%"
if errorlevel 1 pause
