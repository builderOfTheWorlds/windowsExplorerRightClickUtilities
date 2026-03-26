' Silent launcher for Copy Full Path (v2)
' Invokes the PowerShell accumulator script with no visible window.

Dim objShell, strPath, strPS1, strCommand
Set objShell = CreateObject("WScript.Shell")
strPath = WScript.Arguments(0)
strPS1   = "%LOCALAPPDATA%\CopyPathScript\copy_path_launcher.ps1"
strPS1   = objShell.ExpandEnvironmentStrings(strPS1)

strCommand = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & strPS1 & """ """ & strPath & """"
objShell.Run strCommand, 0, False
