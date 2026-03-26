@echo off
setlocal

echo ========================================
echo  Copy Full Path - Uninstall Script
echo  (v2 - Multi-select support)
echo ========================================
echo.

:: Remove registry entries
echo Removing registry entries...
reg delete "HKEY_CLASSES_ROOT\*\shell\CopyFullPath" /f >nul 2>&1
reg delete "HKEY_CLASSES_ROOT\Directory\shell\CopyFullPath" /f >nul 2>&1
echo Done.
echo.

:: Remove the scripts
set "SCRIPT_DIR=%LOCALAPPDATA%\CopyPathScript"
if exist "%SCRIPT_DIR%\copy_path_launcher.ps1" (
    echo Removing copy_path_launcher.ps1...
    del /f "%SCRIPT_DIR%\copy_path_launcher.ps1" >nul
    echo Done.
) else (
    echo copy_path_launcher.ps1 not found, skipping.
)
if exist "%SCRIPT_DIR%\copy_path_launcher.vbs" (
    echo Removing copy_path_launcher.vbs...
    del /f "%SCRIPT_DIR%\copy_path_launcher.vbs" >nul
    echo Done.
) else (
    echo copy_path_launcher.vbs not found, skipping.
)

:: Remove temp accumulator files if present
del /f "%TEMP%\CopyPathAccumulator.txt" >nul 2>&1
del /f "%TEMP%\CopyPathCollector.lock" >nul 2>&1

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
