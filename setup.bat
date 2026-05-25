@echo off
setlocal

set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

set "SKIA_URL=https://github.com/aseprite/skia/releases/download/m124-08a5439a6b/Skia-Windows-Release-x64.zip"
set "NINJA_URL=https://github.com/ninja-build/ninja/releases/download/v1.13.1/ninja-win.zip"

set "SRC=%ROOT%\_src\aseprite"
set "DEPS=%ROOT%\_deps"
set "DOWNLOADS=%ROOT%\_downloads"
set "SKIA=%DEPS%\skia"
set "NINJA=%DEPS%\ninja\ninja.exe"

where git.exe >nul 2>nul
if errorlevel 1 (
  echo Missing Git. Install Git for Windows first.
  exit /b 1
)

where powershell.exe >nul 2>nul
if errorlevel 1 (
  echo Missing PowerShell.
  exit /b 1
)

if not exist "%DEPS%" mkdir "%DEPS%"
if not exist "%DOWNLOADS%" mkdir "%DOWNLOADS%"

git submodule update --init --recursive "%SRC%"
if errorlevel 1 exit /b %errorlevel%

if not exist "%DOWNLOADS%\Skia-Windows-Release-x64.zip" (
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri '%SKIA_URL%' -OutFile '%DOWNLOADS%\Skia-Windows-Release-x64.zip'"
  if errorlevel 1 exit /b %errorlevel%
)

if not exist "%SKIA%\out\Release-x64\skia.lib" (
  if not exist "%SKIA%" mkdir "%SKIA%"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%DOWNLOADS%\Skia-Windows-Release-x64.zip' -DestinationPath '%SKIA%' -Force"
  if errorlevel 1 exit /b %errorlevel%
)

if not exist "%DOWNLOADS%\ninja-win.zip" (
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri '%NINJA_URL%' -OutFile '%DOWNLOADS%\ninja-win.zip'"
  if errorlevel 1 exit /b %errorlevel%
)

if not exist "%NINJA%" (
  if not exist "%DEPS%\ninja" mkdir "%DEPS%\ninja"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%DOWNLOADS%\ninja-win.zip' -DestinationPath '%DEPS%\ninja' -Force"
  if errorlevel 1 exit /b %errorlevel%
)

echo.
echo Setup complete.
echo Source: "%SRC%"
echo Skia:   "%SKIA%"
echo Ninja:  "%NINJA%"
echo.
echo Next: run build.bat
