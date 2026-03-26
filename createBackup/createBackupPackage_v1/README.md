# Create Backup — Windows Explorer Context Menu Utility

Adds a **"Create Backup"** option to the Windows right-click context menu for files and folders. When clicked, it silently creates a copy of the selected item in the same location with the current date appended to the filename.

**Example:**
`myconfig.ini` → `myconfig.ini.bkp_031325`
`reports/` → `reports/.bkp_031325`

---

## Features

- Works on **files and folders**
- Supports **selecting multiple items** (15+ files)
- Runs **completely silently** — no windows or popups
- Works for **any Windows user** — the installer detects the current username automatically

---

## Package Contents

| File | Purpose |
|---|---|
| `install.bat` | Installs the utility for the current user |
| `uninstall.bat` | Removes the utility and cleans up all changes |
| `backup_launcher.vbs` | The script that performs the backup (deployed by the installer) |
| `FixMultiSelectLimit.reg` | Registry fix that enables the menu when 15+ items are selected (applied by the installer) |

---

## Prerequisites

- Windows 10 or Windows 11
- Administrator rights (required to write to `HKEY_CLASSES_ROOT`)

---

## Installation

1. Copy the entire package folder to the target machine.
2. Right-click `install.bat` and select **"Run as administrator"**.
3. Follow the on-screen prompts.
4. If the "Create Backup" option does not appear immediately, restart Windows Explorer:
   - Press `Ctrl + Shift + Esc` to open Task Manager
   - Find **Windows Explorer**, right-click it, and select **Restart**

---

## Usage

1. Right-click any **file** or **folder** in Windows Explorer.
2. Select **"Create Backup"** from the context menu.
3. A backup is created silently in the same directory with the format `.bkp_MMDDYY`.

To back up multiple items at once, select them all first, then right-click any one of them and choose **"Create Backup"**.

---

## Uninstall

1. Right-click `uninstall.bat` and select **"Run as administrator"**.
2. The script will:
   - Remove the context menu entries from the registry
   - Delete the `backup_launcher.vbs` script from `%LOCALAPPDATA%\BackupScript\`
   - Remove the multi-select registry fix

---

## What the Installer Does

1. Detects the current Windows username via `whoami`.
2. Creates `%LOCALAPPDATA%\BackupScript\` if it does not exist.
3. Copies `backup_launcher.vbs` into that directory.
4. Generates and imports registry entries under:
   - `HKEY_CLASSES_ROOT\*\shell\CreateBackup` — for files
   - `HKEY_CLASSES_ROOT\Directory\shell\CreateBackup` — for folders
5. Applies `FixMultiSelectLimit.reg` to set `MultipleInvokePromptMinimum` in `HKEY_CURRENT_USER`, allowing the menu item to appear when 15+ items are selected.

---

## How It Works

The context menu entry calls `wscript.exe` to run `backup_launcher.vbs`, passing the selected file or folder path as an argument. The VBScript launches PowerShell silently (window style 0) to perform the copy:

- **Files:** `Copy-Item -Path <source> -Destination <source>.bkp_MMDDYY -Force`
- **Folders:** `Copy-Item -Path <source> -Destination <source>.bkp_MMDDYY -Recurse -Force`

Using `wscript.exe` as the launcher ensures no console window appears during execution.
