# VSCode Settings Export

This repository contains a snapshot of VS Code user settings, keybindings, installed extensions list, and snippets. It is intended to be used as a central place to import or apply settings across accounts or machines.

## What’s included

- `vscode/settings.json` — User settings.
- `vscode/keybindings.json` — Keybindings.
- `vscode/snippets` — User snippets.
- `vscode/extensions.txt` — List of installed extensions (IDs only).
- `vscode/extensions-with-versions.txt` — List of installed extensions with versions (reference only).
- `vscode/install-extensions.sh` — Bash script to install extensions from `extensions.txt`.
- `vscode/install-extensions.ps1` — PowerShell script to install extensions from `extensions.txt` on Windows.
- `vscode/restore-settings.sh` — Bash script to restore settings and snippets on Linux/macOS (creates a timestamped backup).
- `vscode/restore-settings.ps1` — PowerShell script to restore settings and snippets on Windows (creates a timestamped backup).
- `vscode/export-current.sh` — Bash script to export current local settings into the repo.
- `vscode/export-current.ps1` — PowerShell script to export current local settings into the repo (Windows).

## Check for secrets

Inspect `vscode/settings.json` and the files under `vscode/snippets` for any tokens, credentials, or other secrets before sharing the repository or applying the settings in a different environment.

## Back up current settings

Backup commands for Linux/macOS:

```bash
mkdir -p ~/vscode-backup
cp ~/.config/Code/User/settings.json ~/vscode-backup/settings.json || true
cp ~/.config/Code/User/keybindings.json ~/vscode-backup/keybindings.json || true
cp -r ~/.config/Code/User/snippets ~/vscode-backup/snippets || true
```

Backup command for Windows PowerShell:

```powershell
New-Item -ItemType Directory -Path "$env:USERPROFILE\vscode-backup" -Force
Copy-Item -Path "$env:APPDATA\Code\User\settings.json" -Destination "$env:USERPROFILE\vscode-backup\settings.json" -ErrorAction SilentlyContinue
Copy-Item -Path "$env:APPDATA\Code\User\keybindings.json" -Destination "$env:USERPROFILE\vscode-backup\keybindings.json" -ErrorAction SilentlyContinue
Copy-Item -Path "$env:APPDATA\Code\User\snippets\*" -Destination "$env:USERPROFILE\vscode-backup\snippets\" -Recurse -ErrorAction SilentlyContinue
```

## Restore settings from this repo

On Linux/macOS:

```bash
bash vscode/restore-settings.sh
```

On Windows PowerShell:

```powershell
powershell -File vscode\restore-settings.ps1
```

Both scripts create a timestamped backup of the current user-level VS Code settings before copying files from the repository. After restoring, reload or restart VS Code.

## Install Extensions

On Linux/macOS:

```bash
bash vscode/install-extensions.sh
```

On Windows PowerShell:

```powershell
powershell -File vscode\install-extensions.ps1
```

Manual/alternative installation:

```bash
cat vscode/extensions.txt | xargs -L 1 code --install-extension
```

`extensions-with-versions.txt` is a historical reference; shared installation will use the latest extension versions available via the VS Code Marketplace.

## Managing multiple profiles

One approach is to keep multiple setting files (e.g., `settings.work.json`, `settings.personal.json`) in the repo and apply the desired profile by copying or restoring the selected file into place. Another option is to maintain per-account `~/.config/Code/User` directories and symlink the appropriate profile to `~/.config/Code/User`.

## Updating exported files

To update the files in the repository after changing local settings:

- Export current settings to this repo on Linux/macOS: `bash vscode/export-current.sh`.
- Export current settings to this repo on Windows PowerShell: `powershell -File vscode\export-current.ps1`.
- Update `extensions.txt` and `extensions-with-versions.txt` as needed:
  - `code --list-extensions > vscode/extensions.txt`
  - `code --list-extensions --show-versions > vscode/extensions-with-versions.txt`

---
