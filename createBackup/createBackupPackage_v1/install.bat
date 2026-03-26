@echo off
setlocal

echo ========================================
echo  Create Backup - Installation Script
echo ========================================
echo.

:: Detect current username dynamically
for /f "tokens=2 delims=\" %%a in ('whoami') do set "CURRENT_USER=%%a"
echo Detected user: %CURRENT_USER%
echo.

:: Set install paths
set "SCRIPT_DIR=%LOCALAPPDATA%\BackupScript"
set "VBS_FILE=%SCRIPT_DIR%\backup_launcher.vbs"
set "REG_FILE=%TEMP%\CreateBackup_install.reg"

:: Create the script directory
if not exist "%SCRIPT_DIR%" (
    mkdir "%SCRIPT_DIR%"
    echo Created directory: %SCRIPT_DIR%
) else (
    echo Directory already exists: %SCRIPT_DIR%
)
echo.

:: Copy the VBScript launcher
echo Copying backup_launcher.vbs...
copy /y "%~dp0backup_launcher.vbs" "%VBS_FILE%" >nul
if errorlevel 1 (
    echo ERROR: Failed to copy backup_launcher.vbs
    pause
    exit /b 1
)
echo Done.
echo.

:: Generate registry file with the correct username/path hardcoded
echo Generating registry entries for user: %CURRENT_USER%...
(
    echo Windows Registry Editor Version 5.00
    echo.
    echo [HKEY_CLASSES_ROOT\*\shell\CreateBackup]
    echo @="Create Backup"
    echo "Icon"="C:\\Windows\\System32\\imageres.dll,-87"
    echo.
    echo [HKEY_CLASSES_ROOT\*\shell\CreateBackup\command]
    echo @="wscript.exe \"C:\\Users\\%CURRENT_USER%\\AppData\\Local\\BackupScript\\backup_launcher.vbs\" \"%%1\""
    echo.
    echo [HKEY_CLASSES_ROOT\Directory\shell\CreateBackup]
    echo @="Create Backup"
    echo "Icon"="C:\\Windows\\System32\\imageres.dll,-87"
    echo.
    echo [HKEY_CLASSES_ROOT\Directory\shell\CreateBackup\command]
    echo @="wscript.exe \"C:\\Users\\%CURRENT_USER%\\AppData\\Local\\BackupScript\\backup_launcher.vbs\" \"%%1\""
) > "%REG_FILE%"

:: Import the registry file
regedit /s "%REG_FILE%"
if errorlevel 1 (
    echo ERROR: Failed to import registry entries
    del "%REG_FILE%" >nul 2>&1
    pause
    exit /b 1
)
del "%REG_FILE%" >nul 2>&1
echo Done.
echo.

:: Apply the multi-select limit fix
echo Applying multi-select fix...
regedit /s "%~dp0FixMultiSelectLimit.reg"
if errorlevel 1 (
    echo ERROR: Failed to apply multi-select fix
    pause
    exit /b 1
)
echo Done.
echo.

echo ========================================
echo  Installation complete!
echo ========================================
echo.
echo  - Right-click any file or folder to use "Create Backup"
echo  - Backups are created silently in the same location
echo  - Format: filename.bkp_MMDDYY
echo.
echo  Restart Windows Explorer or log off/on if the
echo  menu item does not appear immediately.
echo.
pause
endlocal
