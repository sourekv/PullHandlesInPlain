# Renders the two halves (output\flush_handle_head.stl, ..._nut.stl) and
# output\preview.png. Door: .\render.ps1 -DoorT 18 -CutL 101 -CutW 30.5 -CutR 10.25
param([double]$DoorT = 18, [double]$CutL = 101, [double]$CutW = 30.5, [double]$CutR = 10.25)
$ErrorActionPreference = 'Stop'
$openscad = 'C:\Program Files\OpenSCAD\openscad.com'
$out = Join-Path $PSScriptRoot 'output'
New-Item -ItemType Directory -Force $out | Out-Null
$lib = Join-Path $PSScriptRoot '..\OpenscadPrintLib'
$libCommit = git -C $lib rev-parse HEAD
$libDirty = if (git -C $lib status --porcelain -- chamfers fillets holes) { ' (uncommitted changes)' } else { '' }
Set-Content (Join-Path $out 'library_version.txt') "OpenscadPrintLib $libCommit$libDirty"
$model = Join-Path $PSScriptRoot 'flush_handle.scad'
$door = '-D', "door_t=$DoorT", '-D', "cut_l=$CutL", '-D', "cut_w=$CutW", '-D', "cut_r=$CutR"
foreach ($part in 'head', 'nut') {
    & $openscad -o (Join-Path $out "flush_handle_$part.stl") -D "part=""$part""" @door $model
    if ($LASTEXITCODE -ne 0) { throw "OpenSCAD failed ($part)" }
}
& $openscad -o (Join-Path $out 'preview.png') @door --imgsize=1024,1024 --camera=0,0,6,45,0,30,360 --colorscheme=Tomorrow $model
if ($LASTEXITCODE -ne 0) { throw 'OpenSCAD failed (PNG)' }
