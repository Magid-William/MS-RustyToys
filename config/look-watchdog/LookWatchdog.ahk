#Requires AutoHotkey v2.0
#SingleInstance Force

; Restart Look when it crashes. Create a file named pause next to this
; script to suspend restarts, for example during an upgrade.

exePath := EnvGet("USERPROFILE") "\scoop\apps\look\current\lookapp.exe"
pauseFile := A_ScriptDir "\pause"
seenRunning := false
checksUntilStart := 4

SetTimer(CheckLook, 5000)

CheckLook() {
    global exePath, pauseFile, seenRunning, checksUntilStart

    if FileExist(pauseFile)
        return

    if ProcessExist("lookapp.exe") {
        seenRunning := true
        return
    }

    if !FileExist(exePath)
        return

    if seenRunning || checksUntilStart <= 0 {
        Run('"' exePath '" --hidden')
        seenRunning := true
        return
    }

    checksUntilStart -= 1
}
