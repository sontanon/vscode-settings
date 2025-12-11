#!/usr/bin/env bash
set -euo pipefail

# Installs extensions listed in extensions.txt using VS Code CLI
ROOT_DIR="$(cd "$(dirname "$0")" && pwd -P)/.."
EXT_FILE="$ROOT_DIR/vscode/extensions.txt"

if ! command -v code &> /dev/null && ! command -v code-insiders &> /dev/null; then
  echo "ERROR: VS Code CLI not found. Ensure 'code' is on your PATH."
  exit 1
fi

CLI="$(command -v code || command -v code-insiders)"

echo "Installing extensions from $EXT_FILE using $CLI" 

while IFS= read -r ext || [ -n "$ext" ]; do
  if [ -z "$ext" ]; then
    continue
  fi
  echo "Installing $ext..."
  "$CLI" --install-extension "$ext" || true
done < "$EXT_FILE"

echo "Done." 
