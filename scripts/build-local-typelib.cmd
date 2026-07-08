@echo off
setlocal

set "BUILD_DIR=%~1"
if "%BUILD_DIR%"=="" set "BUILD_DIR=build"

for %%I in ("%BUILD_DIR%") do set "BUILD_PATH=%%~fI"
set "GIR=%BUILD_PATH%\GSceneGraph-0.1.gir"
set "TYPELIB=%BUILD_PATH%\GSceneGraph-0.1.typelib"
set "BUILD_DLL=%BUILD_PATH:\=/%/libgscenegraph.dll"

if not exist "%GIR%" (
  echo Missing "%GIR%". Run "meson compile -C %BUILD_DIR%" first.
  exit /b 1
)

for /f "usebackq delims=" %%G in (`pkg-config --variable=girdir gobject-introspection-1.0`) do set "GIRDIR=%%G"

gi-compile-repository ^
  "--includedir=%BUILD_PATH%" ^
  "--includedir=%GIRDIR%" ^
  "--shared-library=%BUILD_DLL%" ^
  -o "%TYPELIB%" ^
  "%GIR%"

if errorlevel 1 exit /b %errorlevel%
echo Wrote "%TYPELIB%"
