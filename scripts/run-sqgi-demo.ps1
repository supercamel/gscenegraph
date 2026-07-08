param(
    [Parameter(Mandatory = $true)]
    [string]$Script,
    [string[]]$ScriptArgs = @()
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$build = Join-Path $root "build"

& (Join-Path $PSScriptRoot "build-local-typelib.ps1") -BuildDir $build

$env:GI_TYPELIB_PATH = "$build;$env:GI_TYPELIB_PATH"
$env:PATH = "$build;$env:PATH"

& sqgi $Script @ScriptArgs
