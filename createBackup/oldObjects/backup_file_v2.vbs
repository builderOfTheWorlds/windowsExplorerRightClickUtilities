' Backup File/Folder Script - VBScript version
' Runs silently without showing any windows
' Handles both files and folders

Set objFSO = CreateObject("Scripting.FileSystemObject")
Set objShell = CreateObject("WScript.Shell")

' Get the file/folder path from command line argument
strPath = WScript.Arguments(0)

' Get today's date in MMDDYY format
objDate = Now
strDate = Right("0" & Month(objDate), 2) & Right("0" & Day(objDate), 2) & Right(Year(objDate), 2)

' Create backup name
strBackupPath = strPath & ".bkp_" & strDate

' Check if path exists
If objFSO.FolderExists(strPath) Then
    ' It's a folder - use CopyFolder
    objFSO.CopyFolder strPath, strBackupPath, True
ElseIf objFSO.FileExists(strPath) Then
    ' It's a file - use CopyFile
    objFSO.CopyFile strPath, strBackupPath, True
End If
