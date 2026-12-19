#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.local/bin" \
         "$HOME/.local/share/theme-switcher" \
         "$HOME/.local/share/applications" \
         "$HOME/Pictures" \
         "$HOME/Pictures/lockscreens" \
         "$HOME/.local/share/plasma/wallpapers"

cp "$REPO_DIR/bin/theme-switch" "$HOME/.local/bin/theme-switch"
cp "$REPO_DIR/bin/theme-screensaver" "$HOME/.local/bin/theme-screensaver"
chmod +x "$HOME/.local/bin/theme-switch" "$HOME/.local/bin/theme-screensaver"

cp "$REPO_DIR/qml/switcher.qml" "$HOME/.local/share/theme-switcher/switcher.qml"
cp "$REPO_DIR/qml/screensaver.qml" "$HOME/.local/share/theme-switcher/screensaver.qml"
sed "s|/home/xkamber|$HOME|g" "$REPO_DIR/themes.json" > "$HOME/.local/share/theme-switcher/themes.json"

cp "$REPO_DIR/wallpapers/"* "$HOME/Pictures/"
cp "$REPO_DIR/lockscreens/"* "$HOME/Pictures/lockscreens/"
cp -r "$REPO_DIR/plasma-wallpapers/"* "$HOME/.local/share/plasma/wallpapers/"

for f in "$REPO_DIR/desktop/"*.desktop; do
    sed "s|/home/xkamber|$HOME|g" "$f" > "$HOME/.local/share/applications/$(basename "$f")"
done

echo "Installed kde-theme-switcher to $HOME/.local"
