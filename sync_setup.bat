@echo off
:: 1. Admin Check
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [ERROR] Please run as Administrator!
    pause
    exit /b
)

echo ===============================================
echo    Antigravity Sync Setup Tool (English Logic)
echo ===============================================

set "localGeminiDir=%USERPROFILE%\.gemini"
set "localConfigDir=%USERPROFILE%\.gemini\config"
set "localAntigravityDir=%USERPROFILE%\.gemini\antigravity-ide"

:: 2. Input
echo Enter your Google Drive Path 
echo (Example: G:\My Drive\Antigravity_Sync)
set /p drivePath="Path: "

:: 3. Mode
echo.
echo Select Mode:
echo 1. Computer A (Move to Cloud)
echo 2. Computer B (Link from Cloud)
set /p mode="Number (1 or 2): "

if "%mode%"=="1" goto ModeA
if "%mode%"=="2" goto ModeB
exit /b

:ModeA
echo [A] Setting up Computer A...
:: GEMINI.md
if exist "%localGeminiDir%\GEMINI.md" (
    if not exist "%drivePath%\GEMINI.md" move "%localGeminiDir%\GEMINI.md" "%drivePath%\GEMINI.md"
    mklink "%localGeminiDir%\GEMINI.md" "%drivePath%\GEMINI.md"
)
:: global_workflows
if exist "%localConfigDir%\global_workflows" (
    if not exist "%drivePath%\global_workflows" move "%localConfigDir%\global_workflows" "%drivePath%\global_workflows"
    mklink /J "%localConfigDir%\global_workflows" "%drivePath%\global_workflows"
)
:: mcp_config.json
if exist "%localAntigravityDir%\mcp_config.json" (
    if not exist "%drivePath%\mcp_config.json" move "%localAntigravityDir%\mcp_config.json" "%drivePath%\mcp_config.json"
    mklink "%localAntigravityDir%\mcp_config.json" "%drivePath%\mcp_config.json"
)
:: skills
if not exist "%drivePath%\skills" mkdir "%drivePath%\skills"
if exist "%localAntigravityDir%\skills" rd /s /q "%localAntigravityDir%\skills"
mklink /J "%localAntigravityDir%\skills" "%drivePath%\skills"

goto End

:ModeB
echo [B] Setting up Computer B...
:: Clean and Link
rd /s /q "%localConfigDir%\global_workflows"
rd /s /q "%localAntigravityDir%\skills"
del /f /q "%localAntigravityDir%\mcp_config.json"
del /f /q "%localGeminiDir%\GEMINI.md"

if not exist "%localConfigDir%" mkdir "%localConfigDir%"
mklink /J "%localConfigDir%\global_workflows" "%drivePath%\global_workflows"
mklink /J "%localAntigravityDir%\skills" "%drivePath%\skills"
mklink "%localAntigravityDir%\mcp_config.json" "%drivePath%\mcp_config.json"
mklink "%localGeminiDir%\GEMINI.md" "%drivePath%\GEMINI.md"

goto End

:End
echo DONE! Please restart Antigravity.
pause
