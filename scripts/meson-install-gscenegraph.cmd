@echo off
setlocal

set "BUILD_DIR=%~1"
set "INCLUDE_REL=%~2"
set "VAPI_REL=%~3"
set "GIR_REL=%~4"
set "TYPELIB_REL=%~5"

set "DEST_PREFIX=%MESON_INSTALL_DESTDIR_PREFIX%"
if "%DEST_PREFIX%"=="" set "DEST_PREFIX=%MESON_INSTALL_PREFIX%"

if "%DEST_PREFIX%"=="" (
  echo MESON_INSTALL_DESTDIR_PREFIX and MESON_INSTALL_PREFIX are not set.
  exit /b 1
)

set "HEADER_DIR=%DEST_PREFIX%\%INCLUDE_REL%"
set "VAPI_DIR=%DEST_PREFIX%\%VAPI_REL%"
set "GIR_DIR=%DEST_PREFIX%\%GIR_REL%"
set "TYPELIB_DIR=%DEST_PREFIX%\%TYPELIB_REL%"

if not exist "%HEADER_DIR%" mkdir "%HEADER_DIR%"
if not exist "%VAPI_DIR%" mkdir "%VAPI_DIR%"
if not exist "%GIR_DIR%" mkdir "%GIR_DIR%"
if not exist "%TYPELIB_DIR%" mkdir "%TYPELIB_DIR%"

copy /Y "%BUILD_DIR%\gscenegraph.h" "%HEADER_DIR%\gscenegraph.h" >NUL
if errorlevel 1 exit /b %errorlevel%

copy /Y "%BUILD_DIR%\gscenegraph.vapi" "%VAPI_DIR%\gscenegraph.vapi" >NUL
if errorlevel 1 exit /b %errorlevel%

copy /Y "%BUILD_DIR%\GSceneGraph-0.1.gir" "%GIR_DIR%\GSceneGraph-0.1.gir" >NUL
if errorlevel 1 exit /b %errorlevel%

for /f "usebackq delims=" %%G in (`pkg-config --variable=girdir gobject-introspection-1.0`) do set "SYSTEM_GIR_DIR=%%G"

gi-compile-repository ^
  "--includedir=%BUILD_DIR%" ^
  "--includedir=%GIR_DIR%" ^
  "--includedir=%SYSTEM_GIR_DIR%" ^
  "--shared-library=libgscenegraph.dll" ^
  -o "%TYPELIB_DIR%\GSceneGraph-0.1.typelib" ^
  "%BUILD_DIR%\GSceneGraph-0.1.gir"

if errorlevel 1 exit /b %errorlevel%

echo Installed GSceneGraph headers, VAPI, GIR, and typelib.
