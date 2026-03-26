# Copy Full Path — Windows Explorer Context Menu Utility (v2)

Adds a **"Copy Full Path"** option to the Windows right-click context menu for files and folders. Supports both single and multi-file selection — all selected paths are copied to the clipboard, one per line.

**Single file example:**
Right-click `myconfig.ini` → click "Copy Full Path" → clipboard contains:
```
C:\Users\john\Documents\myconfig.ini
```

**Multi-file example:**
Select 3 files → right-click → "Copy Full Path" → clipboard contains:
```
C:\Users\john\Documents\file1.txt
C:\Users\john\Documents\file2.txt
C:\Users\john\Documents\file3.txt
```

---

## Features

- Works on **files and folders**
- **True multi-select support** — all selected paths copied at once, one per line
- Supports **15+ file selections** via the multi-select registry fix
- Runs **completely silently** — no windows or popups
- Works for **any Windows user** — the installer detects the current username automatically

---

## Changes from v1

| | v1 | v2 |
|---|---|---|
| Script type | VBScript (`.vbs`) | PowerShell (`.ps1`) |
| Multi-select | Each file overwrites clipboard | All paths copied at once |
| Registry model | Default | `MultiSelectModel`=`Player` |

---

## Package Contents

| File | Purpose |
|---|---|
| `install.bat` | Installs the utility for the current user |
| `uninstall.bat` | Removes the utility and cleans up all changes |
| `copy_path_launcher.ps1` | The PowerShell script that copies paths to clipboard (deployed by the installer) |
| `FixMultiSelectLimit.reg` | Registry fix that enables the menu when 15+ items are selected (applied by the installer) |

---

## Prerequisites

- Windows 10 or Windows 11
- Administrator rights (required to write to `HKEY_CLASSES_ROOT`)
- PowerShell (included with all supported Windows versions)

---

## Installation

1. Copy the entire package folder to the target machine.
2. Right-click `install.bat` and select **"Run as administrator"**.
3. Follow the on-screen prompts.
4. If the "Copy Full Path" option does not appear immediately, restart Windows Explorer:
   - Press `Ctrl + Shift + Esc` to open Task Manager
   - Find **Windows Explorer**, right-click it, and select **Restart**

---

## Usage

1. Select one or more **files** or **folders** in Windows Explorer.
2. Right-click → select **"Copy Full Path"** from the context menu.
3. All selected paths are copied silently to your clipboard, one per line.

---

## Uninstall

1. Right-click `uninstall.bat` and select **"Run as administrator"**.
2. The script will:
   - Remove the context menu entries from the registry
   - Delete `copy_path_launcher.ps1` from `%LOCALAPPDATA%\CopyPathScript\`
   - Remove the multi-select registry fix
   - Also clean up the v1 VBScript if present

---

## How It Works

The registry entry uses `MultiSelectModel`=`Player`, which instructs Windows Explorer to invoke the registered command **once** with all selected items passed as separate arguments (instead of invoking once per file). The command calls `powershell.exe` directly (with `-WindowStyle Hidden` for silent operation) to run `copy_path_launcher.ps1`, which joins all received paths with newlines and writes the result to the clipboard.

### Registry keys set

- `HKEY_CLASSES_ROOT\*\shell\CopyFullPath` — for files
- `HKEY_CLASSES_ROOT\Directory\shell\CopyFullPath` — for folders
- `HKEY_CURRENT_USER\...\Explorer\MultipleInvokePromptMinimum` — raises the 15-file selection limit
