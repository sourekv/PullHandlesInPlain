# Renders output\flush_handle.stl and output\preview.png.
$ErrorActionPreference = 'Stop'
$openscad = 'C:\Program Files\OpenSCAD\openscad.com'
$out = Join-Path $PSScriptRoot 'output'
New-Item -ItemType Directory -Force $out | Out-Null
$lib = Join-Path $PSScriptRoot '..\OpenscadPrintLib'
$libCommit = git -C $lib rev-parse HEAD
$libDirty = if (git -C $lib status --porcelain -- chamfers fillets) { ' (uncommitted changes)' } else { '' }
Set-Content (Join-Path $out 'library_version.txt') "OpenscadPrintLib $libCommit$libDirty"
$model = Join-Path $PSScriptRoot 'flush_handle.scad'
& $openscad -o (Join-Path $out 'flush_handle.stl') $model
if ($LASTEXITCODE -ne 0) { throw 'OpenSCAD failed (STL)' }
& $openscad -o (Join-Path $out 'preview.png') --imgsize=1024,1024 --camera=0,0,8,55,0,30,320 --colorscheme=Tomorrow $model
if ($LASTEXITCODE -ne 0) { throw 'OpenSCAD failed (PNG)' }
