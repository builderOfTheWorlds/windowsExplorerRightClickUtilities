# Windows Explorer Right-Click Utilities

A collection of utilities that add useful options to the Windows Explorer right-click context menu. Each utility is self-contained — with its own installer, uninstaller, and documentation — and can be deployed independently.

---

## Utilities

### [Copy Full Path](copyPath/)

Adds a **"Copy Full Path"** option to the context menu for files and folders. Copies the full path(s) of all selected items to the clipboard, one per line. Supports single and multi-file selection (15+ files).

- Latest: `copyPathPackage_v2` (PowerShell-based, true multi-select)
- Previous: `copyPathPackage_v1` (VBScript-based, single-select only)

### [Create Backup](createBackup/)

Adds a **"Create Backup"** option to the context menu for files and folders. Silently creates a copy of the selected item(s) in the same location with the current date appended to the name.

Example: `myconfig.ini` → `myconfig.ini.bkp_031325`

- Latest: `createBackupPackage_v1`

---

## Prerequisites

- Windows 10 or Windows 11
- Administrator rights (required for registry writes to `HKEY_CLASSES_ROOT`)

---

## Installation

Each utility has its own installer. Navigate to the package folder of the utility you want and follow its README:

- [copyPath/copyPathPackage_v2/README.md](copyPath/copyPathPackage_v2/README.md)
- [createBackup/createBackupPackage_v1/README.md](createBackup/createBackupPackage_v1/README.md)

**General steps (per utility):**

1. Copy the package folder to the target machine.
2. Right-click `install.bat` → **Run as administrator**.
3. If the menu option doesn't appear immediately, restart Windows Explorer via Task Manager.

---

## Uninstallation

Each package includes an `uninstall.bat`. Right-click it and select **Run as administrator** to fully remove the utility and all associated registry entries.

---

## Project Structure

```
windowsExplorerRightClickUtilities/
├── copyPath/
│   ├── copyPathPackage_v1/     # VBScript-based (legacy)
│   ├── copyPathPackage_v1.zip
│   ├── copyPathPackage_v2/     # PowerShell-based (current)
│   └── copyPathPackage_v2.zip
└── createBackup/
    ├── createBackupPackage_v1/ # Current version
    ├── createBackupPackage_v1.zip
    ├── deployFiles/
    └── oldObjects/             # Archived/experimental registry files
```
