#!/usr/bin/env bash
set -euo pipefail

# Copies current user VS Code settings into the repo so you can update them easily.
REPO_DIR="$(cd "$(dirname "$0")" && pwd -P)/.."
USER_DIR="$HOME/.config/Code/User"

echo "Exporting settings from $USER_DIR to $REPO_DIR/vscode"

mkdir -p "$REPO_DIR/vscode/snippets"

cp -v "$USER_DIR/settings.json" "$REPO_DIR/vscode/settings.json" || true
cp -v "$USER_DIR/keybindings.json" "$REPO_DIR/vscode/keybindings.json" || true
cp -rv "$USER_DIR/snippets/"* "$REPO_DIR/vscode/snippets/" 2>/dev/null || true

# Export extensions lists
if command -v code &>/dev/null; then
  code --list-extensions > "$REPO_DIR/vscode/extensions.txt"
  code --list-extensions --show-versions > "$REPO_DIR/vscode/extensions-with-versions.txt"
fi

echo "Export complete. Commit the changes to your repo if desired."