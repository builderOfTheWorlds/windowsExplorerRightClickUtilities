' Silent launcher for backup command
' This VBScript runs PowerShell in the background without showing any window

Set objShell = CreateObject("WScript.Shell")
strPath = WScript.Arguments(0)
strCommand = "powershell.exe -NoProfile -ExecutionPolicy Bypass -Command ""$path = '" & strPath & "'; $date = (Get-Date).ToString('MMddyy'); $backup = $path + '.bkp_' + $date; if (Test-Path -LiteralPath $path -PathType Container) { Copy-Item -Path $path -Destination $backup -Recurse -Force } else { Copy-Item -Path $path -Destination $backup -Force }"""

objShell.Run strCommand, 0, False
