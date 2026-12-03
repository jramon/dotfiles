#!/usr/bin/env bash
# Symlinks dotfiles into $HOME and installs Hammerspoon if missing.
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! [ -d /Applications/Hammerspoon.app ]; then
  brew install --cask hammerspoon
fi

mkdir -p "$HOME/.hammerspoon"
ln -sfn "$DIR/hammerspoon/init.lua" "$HOME/.hammerspoon/init.lua"
echo "Linked ~/.hammerspoon/init.lua"
echo "Launch Hammerspoon and grant Accessibility access (System Settings > Privacy & Security)."
