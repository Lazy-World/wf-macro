;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;               Imports               ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
#include %A_ScriptDir%\..\presets\game_settings.ahk
#include %A_ScriptDir%\cfg\cfg_%A_Scriptname%
#include %A_ScriptDir%\..\lib\macro.ahk

sleepTime := 2000 / fps + 15

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;                 UI                  ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
status.new_text("key", "PT:", "main", "left x6 ym")
status.new_text("value", "stay", "accent", "left x" (6 + status.measure("key")[1] + 6) " yp")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;               Hotkeys               ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
Hotkey, *%StartStopKey%, StartStop
return

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;               Source                ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
StartStop:
    status.edit_text("value", "PEPE")

    
    ; While GetKeyState(StartStopKey, "P") {
    ;     SendKey(shootKey, "Down")
    ;     Wait(500)

    ;     SendKey(shootKey, "Up")
    ;     Wait(100)

        Gosub, ZawThrow
        Wait(200)
        SendKey(shootKey)
    ; }

    status.edit_text("value", "")
return

ZawThrow:
    SendKey(jumpKey)
    Wait(sleepTime)

    SendKey(aimKey, "Down")
    Wait(sleepTime)

    SendKey(jumpKey)
    Wait(sleepTime)

    SendKey(meleeKey)
    Wait(sleepTime)

    SendKey(aimKey, "Up")
return
