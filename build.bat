@echo off
setlocal

set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

set "SRC=%ROOT%\_src\aseprite"
set "BUILD=%ROOT%\_build\aseprite"
set "NINJA=%ROOT%\_deps\ninja\ninja.exe"
set "SKIA=%ROOT%\_deps\skia"

for /f "delims=" %%I in ('powershell -NoProfile -ExecutionPolicy Bypass -Command "$cmd=(Get-Command cmake.exe -ErrorAction SilentlyContinue).Source; if ($cmd) { $cmd }"') do set "CMAKE=%%I"

set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if exist "%VSWHERE%" (
  for /f "delims=" %%I in ('"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath') do set "VSINSTALL=%%I"
)

if not defined CMAKE (
  echo Missing CMake. Install CMake and make sure cmake.exe is in PATH.
  exit /b 1
)

if not defined VSINSTALL (
  echo Missing Visual Studio 2022 C++ toolchain. Install "Desktop development with C++".
  exit /b 1
)

set "VSDEVCMD=%VSINSTALL%\Common7\Tools\VsDevCmd.bat"

if not exist "%SRC%\CMakeLists.txt" (
  echo Missing source directory: "%SRC%"
  echo Run setup.bat first.
  exit /b 1
)

if not exist "%NINJA%" (
  echo Missing Ninja: "%NINJA%"
  echo Run setup.bat first.
  exit /b 1
)

if not exist "%SKIA%\out\Release-x64\skia.lib" (
  echo Missing Skia library: "%SKIA%\out\Release-x64\skia.lib"
  echo Run setup.bat first.
  exit /b 1
)

if not exist "%VSDEVCMD%" (
  echo Missing VS developer command script: "%VSDEVCMD%"
  exit /b 1
)

for %%I in ("%CMAKE%") do set "CMAKE_DIR=%%~dpI"
if "%CMAKE_DIR:~-1%"=="\" set "CMAKE_DIR=%CMAKE_DIR:~0,-1%"

set "PATH=C:\Windows\System32;C:\Windows;C:\Windows\System32\Wbem;C:\Windows\System32\WindowsPowerShell\v1.0;%ROOT%\_deps\ninja;%CMAKE_DIR%"

call "%VSDEVCMD%" -arch=x64 -host_arch=x64
if errorlevel 1 exit /b %errorlevel%

if not exist "%BUILD%\build.ninja" (
  "%CMAKE%" -S "%SRC%" -B "%BUILD%" -G Ninja ^
    -DCMAKE_BUILD_TYPE=RelWithDebInfo ^
    -DLAF_BACKEND=skia ^
    -DSKIA_DIR="%SKIA%" ^
    -DSKIA_LIBRARY_DIR="%SKIA%\out\Release-x64" ^
    -DSKIA_LIBRARY="%SKIA%\out\Release-x64\skia.lib" ^
    -DCMAKE_MAKE_PROGRAM="%NINJA%"
  if errorlevel 1 exit /b %errorlevel%
)

"%CMAKE%" --build "%BUILD%" --target aseprite --parallel
if errorlevel 1 exit /b %errorlevel%

echo.
echo Built: "%BUILD%\bin\aseprite.exe"
