# KDE Plasma 6 Theme Switcher & Screensaver

An Omarchy-inspired animated theme switcher and theme-specific screensaver for KDE Plasma 6 (Wayland), built with Python and QML 6.

## Included Themes

- **Tokyo Night** (`tokyo-night`) — Neon matrix rain screensaver
- **Catppuccin Mocha** (`catppuccin-mocha`) — Pastel bokeh orbs screensaver
- **Nord** (`nord`) — Arctic aurora borealis ribbons screensaver
- **Gruvbox Dark** (`gruvbox-dark`) — Retro CRT scanlines & pulsing grid screensaver
- **Rosé Pine** (`rose-pine`) — Drifting twilight fireflies screensaver
- **Kanagawa** (`kanagawa`) — Flowing ukiyo-e waves screensaver
- **CachyOS Default** (`cachyos`) — Emerald/teal starfield warp screensaver
- **Everforest Dark** (`everforest`) — Drifting forest fireflies screensaver
- **Dracula** (`dracula`) — Pulsing synthwave rings screensaver
- **One Dark** (`one-dark`) — Connected constellation nodes screensaver
- **Solarized Dark** (`solarized-dark`) — Orbiting solar corona rings screensaver
- **Catppuccin Latte** (`catppuccin-latte`) — Floating pastel morning orbs screensaver

## What Gets Themed

- **KDE Plasma 6**: Color scheme (`plasma-apply-colorscheme`) and desktop wallpaper (`qdbus6`)
- **Konsole**: `ActiveTheme` colorscheme & profile
- **Ghostty**: `~/.config/ghostty/config`
- **Alacritty**: `~/.config/alacritty/alacritty.toml`
- **Fish**: `~/.config/fish/conf.d/active_theme.fish`
- **btop**: `~/.config/btop/themes/active.theme`

## Dependencies

- `python3`
- `qml6` (Qt 6 QML runtime)
- `plasma-apply-colorscheme`
- `qdbus6`
- `notify-send`

## Installation

```bash
./install.sh
```

## Usage

```bash
# Launch the interactive theme picker
theme-switch

# Apply a theme directly
theme-switch nord

# List available themes
theme-switch --list

# Launch the active theme's screensaver (or preview a specific theme)
theme-screensaver
theme-screensaver kanagawa
```
