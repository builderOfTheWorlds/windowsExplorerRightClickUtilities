' Silent launcher for Copy Full Path command
' This VBScript copies the full path of the selected file/folder to the clipboard

Set objShell = CreateObject("WScript.Shell")
strPath = WScript.Arguments(0)
strCommand = "powershell.exe -NoProfile -ExecutionPolicy Bypass -Command ""Set-Clipboard -Value '" & strPath & "'"""

objShell.Run strCommand, 0, False
