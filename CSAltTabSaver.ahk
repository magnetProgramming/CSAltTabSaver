#Requires AutoHotkey v2.0
#SingleInstance Force

; ---------------------------
; Script to block Alt+Tab and Windows key when playing CS2,
; to prevent accidental switching out of the game. Which I have done in 6 different gunfights before,
; and will do again if I didn't make this to fix it.
; ---------------------------

; ---------------------------
; Tray setup
; ---------------------------
A_TrayMenu.Delete() ; clean default items
A_TrayMenu.Add("CS2 Focus Lock (Running)", (*) => 0)
A_TrayMenu.Add()
A_TrayMenu.Add("Exit", (*) => ExitApp())

TrayTip "CS2 Focus Lock",
    "Running in background.`n"
    . "F12 = Toggle Alt+Tab Lock`n"
    . "F11 = Toggle Windows Key Lock",
    2

; ---------------------------
; State
; ---------------------------
global BlockAltTab := true
global BlockWinKey := true

; ---------------------------
; Beep patterns
; ---------------------------
Beep_AltTab(isOn) {
    if isOn {
        SoundBeep 1400, 70
        SoundBeep 1400, 70
    } else {
        SoundBeep 700, 140
    }
}

Beep_WinKey(isOn) {
    if isOn {
        SoundBeep 1000, 80
        SoundBeep 1000, 80
    } else {
        SoundBeep 400, 160
    }
}

; ---------------------------
; Toggles
; ---------------------------
F12:: {
    global BlockAltTab
    KeyWait "F12"
    BlockAltTab := !BlockAltTab
    Beep_AltTab(BlockAltTab)
}

F11:: {
    global BlockWinKey
    KeyWait "F11"
    BlockWinKey := !BlockWinKey
    Beep_WinKey(BlockWinKey)
}

; ---------------------------
; Active only in CS2
; ---------------------------
#HotIf WinActive("ahk_exe cs2.exe") && BlockAltTab
!Tab:: return
!Esc:: return
#HotIf

#HotIf WinActive("ahk_exe cs2.exe") && BlockWinKey
LWin:: return
RWin:: return
#Tab:: return
#d:: return
#e:: return
#r:: return
#i:: return
#x:: return
#v:: return
#s:: return
#c:: return
#HotIf