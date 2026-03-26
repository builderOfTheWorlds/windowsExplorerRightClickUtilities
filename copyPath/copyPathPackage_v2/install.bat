@echo off
setlocal

echo ========================================
echo  Copy Full Path - Installation Script
echo  (v2 - Multi-select support)
echo ========================================
echo.

:: Detect current username dynamically
for /f "tokens=2 delims=\" %%a in ('whoami') do set "CURRENT_USER=%%a"
echo Detected user: %CURRENT_USER%
echo.

:: Set install paths
set "SCRIPT_DIR=%LOCALAPPDATA%\CopyPathScript"
set "PS1_FILE=%SCRIPT_DIR%\copy_path_launcher.ps1"
set "VBS_FILE=%SCRIPT_DIR%\copy_path_launcher.vbs"
set "REG_FILE=%TEMP%\CopyPath_install.reg"

:: Create the script directory
if not exist "%SCRIPT_DIR%" (
    mkdir "%SCRIPT_DIR%"
    echo Created directory: %SCRIPT_DIR%
) else (
    echo Directory already exists: %SCRIPT_DIR%
)
echo.

:: Copy the PowerShell accumulator script
echo Copying copy_path_launcher.ps1...
copy /y "%~dp0copy_path_launcher.ps1" "%PS1_FILE%" >nul
if errorlevel 1 (
    echo ERROR: Failed to copy copy_path_launcher.ps1
    pause
    exit /b 1
)
echo Done.

:: Copy the VBScript silent launcher (prevents PowerShell window from flashing)
echo Copying copy_path_launcher.vbs...
copy /y "%~dp0copy_path_launcher.vbs" "%VBS_FILE%" >nul
if errorlevel 1 (
    echo ERROR: Failed to copy copy_path_launcher.vbs
    pause
    exit /b 1
)
echo Done.
echo.

:: Generate registry file
:: wscript.exe runs the VBS shim silently (window style 0), which in turn
:: calls the PowerShell accumulator. Each file invocation appends to a temp
:: file; a delayed collector process reads it and sets the clipboard once.
echo Generating registry entries for user: %CURRENT_USER%...
(
    echo Windows Registry Editor Version 5.00
    echo.
    echo [HKEY_CLASSES_ROOT\*\shell\CopyFullPath]
    echo @="Copy Full Path"
    echo "Icon"="C:\\Windows\\System32\\imageres.dll,-5362"
    echo.
    echo [HKEY_CLASSES_ROOT\*\shell\CopyFullPath\command]
    echo @="wscript.exe \"C:\\Users\\%CURRENT_USER%\\AppData\\Local\\CopyPathScript\\copy_path_launcher.vbs\" \"%%1\""
    echo.
    echo [HKEY_CLASSES_ROOT\Directory\shell\CopyFullPath]
    echo @="Copy Full Path"
    echo "Icon"="C:\\Windows\\System32\\imageres.dll,-5362"
    echo.
    echo [HKEY_CLASSES_ROOT\Directory\shell\CopyFullPath\command]
    echo @="wscript.exe \"C:\\Users\\%CURRENT_USER%\\AppData\\Local\\CopyPathScript\\copy_path_launcher.vbs\" \"%%1\""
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
echo  - Right-click any file or folder to use "Copy Full Path"
echo  - Select multiple files to copy all paths at once (one per line)
echo  - Paths are copied silently to your clipboard
echo.
echo  Restart Windows Explorer or log off/on if the
echo  menu item does not appear immediately.
echo.
pause
endlocal
