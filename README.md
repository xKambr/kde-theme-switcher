# KDE Plasma 6 Theme Switcher, Animated Wallpapers & Screensaver

An Omarchy-inspired, full-system theme switcher for KDE Plasma 6 (Wayland), featuring a fullscreen translucent preview switcher, per-theme animated desktop wallpapers, per-theme lock screens, and a 60fps Omarchy-style screensaver.

## Included Themes (20)

- **Tokyo Night** (`tokyo-night`)
- **Catppuccin Mocha** (`catppuccin-mocha`)
- **Nord** (`nord`)
- **Gruvbox Dark** (`gruvbox-dark`)
- **Rosé Pine** (`rose-pine`)
- **Kanagawa** (`kanagawa`)
- **CachyOS Default** (`cachyos`)
- **Everforest Dark** (`everforest`)
- **Dracula** (`dracula`)
- **One Dark** (`one-dark`)
- **Solarized Dark** (`solarized-dark`)
- **Catppuccin Latte** (`catppuccin-latte`)
- **Ayu Mirage** (`ayu-mirage`)
- **Monokai Pro** (`monokai-pro`)
- **Oxocarbon** (`oxocarbon`)
- **Cyberpunk** (`cyberpunk`)
- **Moonfly** (`moonfly`)
- **Synthwave: Sunset Ocean** (`synthwave-ocean`)
- **Material Ocean** (`material-ocean`)
- **Gruvbox Light** (`gruvbox-light`)

## What Gets Themed

- **KDE Plasma 6**: Color scheme (`plasma-apply-colorscheme`), animated desktop wallpaper (`com.xkamber.themedwallpaper` via `qdbus6`), and lock screen (`kscreenlockerrc` via `kwriteconfig6`)
- **Konsole**: `ActiveTheme` colorscheme & profile
- **Ghostty**: `~/.config/ghostty/config`
- **Alacritty**: `~/.config/alacritty/alacritty.toml`
- **Fish**: `~/.config/fish/conf.d/active_theme.fish`
- **btop**: `~/.config/btop/themes/active.theme`

## Dependencies

- `python3`, `qml6` (Qt 6 QML runtime)
- `plasma-apply-colorscheme`, `qdbus6`, `kwriteconfig6`, `notify-send`

## Installation

```bash
./install.sh
```

## Usage

```bash
# Launch the fullscreen translucent theme picker
theme-switch

# Apply a theme directly
theme-switch synthwave-ocean

# List available themes
theme-switch --list

# Launch the active theme's screensaver (or preview any theme)
theme-screensaver
theme-screensaver nord
```
