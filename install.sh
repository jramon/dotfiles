#!/usr/bin/env bash
# Symlinks dotfiles into $HOME and installs Hammerspoon if missing.
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

case "$(uname -s)" in
  Darwin)
    PLATFORM="macos"

    if ! [ -d /Applications/Hammerspoon.app ] && command -v brew >/dev/null 2>&1; then
      brew install --cask hammerspoon
    fi

    mkdir -p "$HOME/.hammerspoon"
    ln -sfn "$DIR/macos/hammerspoon/init.lua" "$HOME/.hammerspoon/init.lua"
    echo "Linked ~/.hammerspoon/init.lua"
    echo "Launch Hammerspoon and grant Accessibility access (System Settings > Privacy & Security)."
    ;;
  Linux)
    PLATFORM="linux"
    ;;
  *)
    echo "Unsupported operating system: $(uname -s)" >&2
    exit 1
    ;;
esac

mkdir -p "$HOME/.config/alacritty"
ln -sfn "$DIR/shared/alacritty/alacritty.toml" "$HOME/.config/alacritty/alacritty.toml"
echo "Linked Alacritty configuration file"
