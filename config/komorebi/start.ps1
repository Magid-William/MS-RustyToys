# Start komorebi (+ whkd hotkey daemon) and apply the
# Scrolling layout (2 visible columns) to every workspace on the primary monitor.
#
# Why this script exists:
# komorebi 0.1.41 refuses the Scrolling layout coming from the static config (or
# from `change-layout scrolling`) whenever more than one monitor is detected
# (here: laptop panel + AOC external). It logs
#   "scrolling layout is only supported for a single monitor; falling back to columns layout"
# Applying the layout per workspace with `workspace-layout` works anyway, so
# this script does that right after startup.

$ErrorActionPreference = 'SilentlyContinue'
$komorebic = 'C:\Program Files\komorebi\bin\komorebic.exe'

function Test-Komorebi {
    & $komorebic query focused-workspace-index *> $null
    return ($LASTEXITCODE -eq 0)
}

if (-not (Test-Komorebi)) {
    & $komorebic start --whkd --clean-state *> $null
    for ($i = 0; $i -lt 60; $i++) {
        Start-Sleep -Milliseconds 250
        if (Test-Komorebi) { break }
    }
}

if (-not (Test-Komorebi)) { exit 1 }

& $komorebic focus-monitor 0 *> $null
Start-Sleep -Milliseconds 300

# Primary workspace first, then make every workspace on monitor 0 a 2-column scroller.
for ($ws = 0; $ws -lt 1; $ws++) {
    & $komorebic focus-workspace $ws *> $null
    & $komorebic workspace-layout 0 $ws scrolling *> $null
    & $komorebic scrolling-layout-columns 2 *> $null
}

& $komorebic focus-workspace 0 *> $null
