# DevOps Challenge: SysAdmin Starter Pack

## Overview
This project contains a Bash script (`setup.sh`) that automates the setup of a basic folder structure for DevOps projects. The script creates directories and files, sets permissions, and displays the resulting structure and permissions. It is designed to be idempotent and handles various scenarios gracefully.

## How the Script Works
- **Directory Creation:** Checks for the existence of `logs/`, `configs/`, and `scripts/` directories. If a directory is missing, it creates only the missing one(s) and prints a message. If all exist, it skips creation.
- **File Creation:** Checks for the existence of `logs/system.log`, `configs/app.conf`, and `scripts/backup.sh`. If a file is missing, it creates only the missing file(s) with sample content and sets the correct permissions. If all exist, it skips creation.
- **Permissions:**
  - `logs/system.log`: `644` (rw-r--r--)
  - `configs/app.conf`: `444` (r--r--r--)
  - `scripts/backup.sh`: `755` (rwxr-xr-x)
- **Output:** Displays the directory structure (using `tree` or `ls -R`) and a permissions overview (`ls -lR`).

## Scenarios Demonstrated

### 1. No Folders or Files Present(screenshot1)
- **Behavior:** The script creates all required directories and files, sets permissions, and displays the structure.
- **Output:** All directories and files are created from scratch.

### 2. One Folder Missing(screenshot2)
- **Behavior:** The script creates only the missing directory and its required file(s). Existing directories and files are left untouched.
- **Output:** Only the missing folder and its file(s) are created; others are skipped.

### 3. All Folders Present, One File Missing(screenshot3)
- **Behavior:** The script skips directory creation and creates only the missing file in the appropriate folder, setting its permissions.
- **Output:** Only the missing file is created; all other files and folders are left as is.

### 4. All Folders Present, No Files Present(screenshot4)
- **Behavior:** The script skips directory creation and creates all required files in the existing folders, setting permissions for each.
- **Output:** All files are created in their respective folders; no directories are created.

## Usage
1. Place `setup.sh` in your project directory.
2. Make it executable: `chmod +x setup.sh`
3. Run the script: `./setup.sh`

## Example Output
```
Starting environment setup...
Checking directories...
Created directory: logs
Created directory: configs
Created directory: scripts
Checking files...
Created logs/system.log with permissions 
Created configs/app.conf with permissions 
Created scripts/backup.sh with permissions 

Directory structure:
.
├── configs
│   └── app.conf
├── logs
│   └── system.log
└── scripts
    └── backup.sh

Permissions Overview:
logs/system.log     -rw-r--r--
configs/app.conf    -r--r--r--
scripts/backup.sh   -rwxr-xr-x

Environment setup complete!
```

## Screenshots
Screenshots of the script execution for each scenario are included in the `screenshots/` directory.

---

**Author:** [Jean Luc Ishimwe]

## testing PR (making a PR to test the workflow)