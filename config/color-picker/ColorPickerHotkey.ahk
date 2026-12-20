#Requires AutoHotkey v2.0
#SingleInstance Force

; Win+Alt+C opens Color Picker in picking mode. Press it again to minimize Color Picker.
; Change the hotkey on the last line if Win+Alt+C conflicts with another app.

ToggleColorPicker() {
    static exePath := EnvGet("LOCALAPPDATA") "\Programs\ColorPicker\color_picker.exe"

    if WinExist("ahk_exe color_picker.exe") {
        if WinActive("ahk_exe color_picker.exe") {
            WinMinimize("ahk_exe color_picker.exe")
        } else {
            WinRestore("ahk_exe color_picker.exe")
            WinActivate("ahk_exe color_picker.exe")
        }
        return
    }

    if !FileExist(exePath) {
        MsgBox("Color Picker was not found at:`n" exePath, "Color Picker Hotkey", "Icon!")
        return
    }

    Run('"' exePath '" --pick')
    if WinWait("ahk_exe color_picker.exe", , 4)
        WinActivate("ahk_exe color_picker.exe")
}

!#c::ToggleColorPicker()
