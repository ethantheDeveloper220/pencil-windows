@echo off
setlocal enabledelayedexpansion

echo ========================================
echo   Pencil Windows Launcher
echo ========================================
echo.

set SCRIPT=%~dp0scripts\run.ps1
if not exist "%SCRIPT%" (
  echo ERROR: Missing %SCRIPT%
  pause
  exit /b 1
)

:: Find DMG file
set "DMG_PATH="

:: Check for newPencil.dmg in current directory
if exist "%~dp0newPencil.dmg" (
  set "DMG_PATH=%~dp0newPencil.dmg"
  goto :found_dmg
)

:: Check for newPencil.dmg in parent directory
if exist "%~dp0..\newPencil.dmg" (
  set "DMG_PATH=%~dp0..\newPencil.dmg"
  goto :found_dmg
)

:: Check for any .dmg file in current directory
for %%f in ("%~dp0*.dmg") do (
  set "DMG_PATH=%%f"
  goto :found_dmg
)

:: Check for any .dmg file in parent directory
for %%f in ("%~dp0..\*.dmg") do (
  set "DMG_PATH=%%f"
  goto :found_dmg
)

echo ERROR: No newPencil.dmg found!
echo.
echo Please place newPencil.dmg in: %~dp0
echo Or in the parent folder: %~dp0..
echo.
pause
exit /b 1

:found_dmg
echo Found DMG: %DMG_PATH%
echo.

:: Check if work directory already exists (for -Reuse flag)
set "REUSE_FLAG="
if exist "%~dp0work\app\package.json" (
  set "REUSE_FLAG=-Reuse"
  echo Using existing work directory ^(faster startup^)
)

:: Run the PowerShell script
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" -DmgPath "%DMG_PATH%" %REUSE_FLAG% %*

if errorlevel 1 (
  echo.
  echo Script exited with errors.
  pause
)
