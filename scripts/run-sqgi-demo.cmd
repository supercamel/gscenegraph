@echo off
setlocal

if "%~1"=="" (
  echo Usage: scripts\run-sqgi-demo.cmd examples\sqgi\01-primitives.nut [args...]
  exit /b 2
)

set "ROOT=%~dp0.."
for %%I in ("%ROOT%\build") do set "BUILD=%%~fI"

call "%~dp0build-local-typelib.cmd" "%BUILD%"
if errorlevel 1 exit /b %errorlevel%

set "GI_TYPELIB_PATH=%BUILD%;%GI_TYPELIB_PATH%"
set "PATH=%BUILD%;%PATH%"

sqgi %*
