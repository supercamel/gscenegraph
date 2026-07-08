param(
    [string]$BuildDir = "build"
)

$ErrorActionPreference = "Stop"

$buildPath = (Resolve-Path $BuildDir).Path
$gir = Join-Path $buildPath "GSceneGraph-0.1.gir"
$typelib = Join-Path $buildPath "GSceneGraph-0.1.typelib"
$buildDll = (Join-Path $buildPath "libgscenegraph.dll").Replace("\", "/")
$girDir = (& pkg-config --variable=girdir gobject-introspection-1.0).Trim()

if (-not (Test-Path $gir)) {
    throw "Missing $gir. Run 'meson compile -C $BuildDir' first."
}

& gi-compile-repository `
    "--includedir=$buildPath" `
    "--includedir=$girDir" `
    "--shared-library=$buildDll" `
    "-o" $typelib `
    $gir

Write-Host "Wrote $typelib"
