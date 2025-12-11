#!/usr/bin/env bash
set -euo pipefail

# Restores settings & keybindings from repository to the user's VS Code user folder.
# Backups are created in ~/vscode-settings-backup-<timestamp>

TIMESTAMP=$(date +"%Y%m%dT%H%M%S")
BACKUP_DIR="$HOME/vscode-settings-backup-$TIMESTAMP"
USER_VSCODE_DIR="$HOME/.config/Code/User"
REPO_DIR="$(cd "$(dirname "$0")" && pwd -P)"

echo "Backing up existing settings to $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"
mkdir -p "$USER_VSCODE_DIR"

for f in settings.json keybindings.json snippets; do
  if [ -e "$USER_VSCODE_DIR/$f" ]; then
    cp -r "$USER_VSCODE_DIR/$f" "$BACKUP_DIR/"
  fi
done

# Copy new files
cp -v "$REPO_DIR/settings.json" "$USER_VSCODE_DIR/settings.json"
cp -v "$REPO_DIR/keybindings.json" "$USER_VSCODE_DIR/keybindings.json"

# Snippets
mkdir -p "$USER_VSCODE_DIR/snippets"
cp -rv "$REPO_DIR/snippets/"* "$USER_VSCODE_DIR/snippets/" || true

echo "Settings restored. You may need to restart VS Code or reload window."
