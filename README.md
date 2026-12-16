# dotfiles

## Terminal (Alacritty)

Alacritty is the default terminal. Its config lives in `shared/alacritty/alacritty.toml` (font: **Geist Mono**, size 13) and `./install.sh` links it to `~/.config/alacritty/alacritty.toml`.

Install the **Geist Mono** font on each machine before using this config (macOS: `brew install --cask font-geist-mono`).

## Window management (Hammerspoon)

Run `./install.sh`, then open Hammerspoon and grant Accessibility permission.

Modifier `⌃⌥` (ctrl+alt):

| Keys | Action |
|---|---|
| ←/→/↑/↓ | Left/right/top/bottom half |
| U / I / J / K | Top-left / top-right / bottom-left / bottom-right |
| D / F / G | Left / center / right third |
| E / T | Left / right two-thirds |
| Return | Maximize |
| C | Center |
| ⌃⌥⌘ ←/→ | Move to previous/next display |
| ⌃⌥⌘ R | Reload config |
