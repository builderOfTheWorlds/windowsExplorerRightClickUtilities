# Copy Full Path — Windows Explorer Context Menu Utility

Adds a **"Copy Full Path"** option to the Windows right-click context menu for files and folders. When clicked, it silently copies the full absolute path of the selected item to the clipboard.

**Example:**
Right-click `myconfig.ini` → click "Copy Full Path" → clipboard contains `C:\Users\john\Documents\myconfig.ini`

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
| `copy_path_launcher.vbs` | The script that copies the path to clipboard (deployed by the installer) |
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
4. If the "Copy Full Path" option does not appear immediately, restart Windows Explorer:
   - Press `Ctrl + Shift + Esc` to open Task Manager
   - Find **Windows Explorer**, right-click it, and select **Restart**

---

## Usage

1. Right-click any **file** or **folder** in Windows Explorer.
2. Select **"Copy Full Path"** from the context menu.
3. The full absolute path is copied silently to your clipboard.

---

## Uninstall

1. Right-click `uninstall.bat` and select **"Run as administrator"**.
2. The script will:
   - Remove the context menu entries from the registry
   - Delete the `copy_path_launcher.vbs` script from `%LOCALAPPDATA%\CopyPathScript\`
   - Remove the multi-select registry fix

---

## What the Installer Does

1. Detects the current Windows username via `whoami`.
2. Creates `%LOCALAPPDATA%\CopyPathScript\` if it does not exist.
3. Copies `copy_path_launcher.vbs` into that directory.
4. Generates and imports registry entries under:
   - `HKEY_CLASSES_ROOT\*\shell\CopyFullPath` — for files
   - `HKEY_CLASSES_ROOT\Directory\shell\CopyFullPath` — for folders
5. Applies `FixMultiSelectLimit.reg` to set `MultipleInvokePromptMinimum` in `HKEY_CURRENT_USER`, allowing the menu item to appear when 15+ items are selected.

---

## How It Works

The context menu entry calls `wscript.exe` to run `copy_path_launcher.vbs`, passing the selected file or folder path as an argument. The VBScript launches PowerShell silently (window style 0) to copy the path to the clipboard:

- `Set-Clipboard -Value '<full path>'`

Using `wscript.exe` as the launcher ensures no console window appears during execution.
