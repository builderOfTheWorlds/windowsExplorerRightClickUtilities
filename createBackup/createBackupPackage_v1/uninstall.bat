@echo off
setlocal

echo ========================================
echo  Create Backup - Uninstall Script
echo ========================================
echo.

:: Remove registry entries
echo Removing registry entries...
reg delete "HKEY_CLASSES_ROOT\*\shell\CreateBackup" /f >nul 2>&1
reg delete "HKEY_CLASSES_ROOT\Directory\shell\CreateBackup" /f >nul 2>&1
echo Done.
echo.

:: Remove the VBScript launcher
set "SCRIPT_DIR=%LOCALAPPDATA%\BackupScript"
if exist "%SCRIPT_DIR%\backup_launcher.vbs" (
    echo Removing backup_launcher.vbs...
    del /f "%SCRIPT_DIR%\backup_launcher.vbs" >nul
    echo Done.
) else (
    echo backup_launcher.vbs not found, skipping.
)

:: Remove the script directory if empty
if exist "%SCRIPT_DIR%" (
    rd "%SCRIPT_DIR%" >nul 2>&1
    if not exist "%SCRIPT_DIR%" (
        echo Removed directory: %SCRIPT_DIR%
    ) else (
        echo Directory not empty, left in place: %SCRIPT_DIR%
    )
)
echo.

:: Remove the multi-select fix
echo Removing multi-select fix...
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer" /v "MultipleInvokePromptMinimum" /f >nul 2>&1
echo Done.
echo.

echo ========================================
echo  Uninstall complete!
echo ========================================
echo.
echo  Restart Windows Explorer or log off/on to
echo  confirm the menu item has been removed.
echo.
pause
endlocal
