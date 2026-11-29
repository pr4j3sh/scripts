#!/usr/bin/env bash
set -euo pipefail

read -r -p "Empty Trash ($HOME/.local/share/Trash/files and info)? [y/N] " confirm
case "$confirm" in
  [yY]|[yY][eE][sS]) ;;
  *)
    echo "Aborted."
    exit 1
    ;;
esac

shopt -s dotglob nullglob
rm -rf "$HOME/.local/share/Trash/files"/*
rm -rf "$HOME/.local/share/Trash/info"/*
echo "Trash emptied."
