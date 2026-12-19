
#!/usr/bin/env bash

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo ""
echo "================================"
echo "       DRIFTWM DOTFILES"
echo "================================"
echo ""

# Install .local contents
if [ -d "$REPO_DIR/local" ]; then
    echo "Installing local state files..."
    mkdir -p "$HOME/.local"
    cp -r "$REPO_DIR/local/." "$HOME/.local/"
fi

for config in "$REPO_DIR/config/"*; do
    [ -d "$config" ] || continue

    name="$(basename "$config")"
    destination="$HOME/.config/$name"

    echo "Installing $name..."

    mkdir -p "$destination"
    cp -r "$config/." "$destination/"
done

#Install wallpapers
if [ -d "$REPO_DIR/wallpapers" ]; then
    echo "Installing wallpapers..."

    WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

    mkdir -p "$WALLPAPER_DIR"
    cp -r "$REPO_DIR/wallpapers/." "$WALLPAPER_DIR/"

    echo "Wallpapers installed!"
fi

echo ""
echo "Installation complete!"
echo "Enjoy your new rice!"
