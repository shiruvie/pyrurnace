Global $sGame = "Roblox"
Global $bRunning = False

Opt("MouseCoordMode", 2)
Opt("PixelCoordMode", 2)

HotKeySet("{F9}", "ToggleMacro")
HotKeySet("{END}", "QuitMacro")
HotKeySet("{-}", "PlusHeal")
HotKeySet("{F10}", "HealToggle")
HotKeySet("{F8}", "OneshotToggle")

Global $bInBattle = False
Global $bMovement = False
Global $iHeal = 0
Global $bHealToggle = False
Global $bOneshotToggle = False

Func CanRun()
    Return $bRunning And WinActive($sGame)
EndFunc

Func ToggleMacro()
    $bRunning = Not $bRunning
EndFunc

Func HealToggle()
	$bHealToggle = Not $bHealToggle
EndFunc

Func OneshotToggle()
	$bOneshotToggle = Not $bOneshotToggle
EndFunc

While True
    If CanRun() Then
        MouseMove(960, 300, 3)
        Sleep(500)
        MouseClick("left")

		If $bInBattle = False Then
				If $bMovement = False Then
					Send("{w down}")
					Sleep(600)
					Send("{w up}")
					$bMovement = True
				Else
					Send("{s down}")
					Sleep(600)
					Send("{s up}")
					$bMovement = False
				EndIf
			EndIf

        Local $timer = TimerInit()
        While CanRun() And TimerDiff($timer) < 1000
            If detectBattle() Then
                fightAndEnd()
                $bInBattle = False
                ExitLoop
            EndIf
            Sleep(900)
        WEnd
    EndIf
    Sleep(20)
WEnd

Func detectBattle()
    PixelSearch(955, 535, 965, 545, 0xFE5D5D, 3)
    $bInBattle = Not @error
    Return $bInBattle
EndFunc

Func fightAndEnd()
    Sleep(6000)
    If Not CanRun() Then Return
    MouseMove(1605, 872, 3)
    Sleep(20)
    MouseClick("left")
    Sleep(200)
	MouseMove(1594, 708, 3)
	Sleep(200)
	MouseClick("left")
	Sleep(10000)
	MouseMove(1605, 872, 3)
    Sleep(200)
	If $bOneshotToggle = False Then
		Sleep(200)
		MouseClick("left")
		Sleep(200)

		If $iHeal >= 1 And $bHealToggle = True Then
			$iHeal = 0
			MouseMove(1595, 790, 3)
			MouseClick("left")
			Sleep(9000)
			MouseMove(1605, 872, 3)
			MouseClick("left")
		EndIf

		MouseMove(1595, 960 ,3)
		Sleep(100)
		MouseClick("left")
		Sleep(200)
	EndIf

	MouseMove(1605, 874, 3)
	Sleep(400)

    MouseClick("left")
    Sleep(200)
	MouseMove(1605, 874, 3)
	Sleep(1000)

	While CanRun()
		PixelSearch(1603, 870, 1607, 874, 0xFFF944, 15)
		If Not @error Then
			ExitLoop
		EndIf
		Sleep(100)
        MouseClick("left")
        Sleep(50)
	WEnd

	$iHeal += 1
EndFunc

Func PlusHeal()
	$iHeal += 1
EndFunc

Func QuitMacro()
    Send("{w up}")
    Send("{s up}")
    Exit
EndFunc