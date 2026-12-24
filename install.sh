#!/usr/bin/env bash
set -e

REPO_URL="https://github.com/P2Peanut/Driftwm-dotfiles.git"
mkdir -p ~/Downloads
REPO_DIR="$(mktemp -d "$HOME/Downloads/dotfiles.XXXXXX")"

git clone --depth 1 "$REPO_URL" "$REPO_DIR"

echo ""
echo "================================"
echo "       DRIFTWM DOTFILES"
echo "================================"
echo ""

echo "REPO_DIR: $REPO_DIR"
echo "Contents:"
ls -la "$REPO_DIR"
echo "Config:"
ls -la "$REPO_DIR/config"

#Install wallpapers
if [ -d "$REPO_DIR/wallpapers" ]; then
    echo "Installing wallpapers..."

    WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

    mkdir -p "$WALLPAPER_DIR"
    cp -r "$REPO_DIR/wallpapers/." "$WALLPAPER_DIR/"

    echo "Wallpapers installed!"
fi

#Install .local contents
if [ -d "$REPO_DIR/local" ]; then
    echo "Installing local files..."
    mkdir -p "$HOME/.local"
    cp -r "$REPO_DIR/local/." "$HOME/.local/"
fi

#Wait for local files to install
sleep 1

# Restart Noctalia
echo "Restarting Noctalia..."

pkill -x noctalia || true

sleep 1

noctalia --daemon

echo "Noctalia restarted!"

#Install config files
for config in "$REPO_DIR/config/"*; do
    [ -d "$config" ] || continue

    name="$(basename "$config")"
    destination="$HOME/.config/$name"

    if [ "$name" = "driftwm" ]; then
        continue
    fi

    echo "Installing $name..."

    mkdir -p "$destination"
    cp -r "$config/." "$destination/"
done

DRIFTWM_DIR="$HOME/.config/driftwm"

mkdir -p "$DRIFTWM_DIR"

for file in "$REPO_DIR/config/driftwm"*; do
    filename=$(basename "$file")

    if [ "$filename" = "outputs.toml" ] && [ -f "$DRIFTWM_DIR/outputs.toml" ]; then
        continue
    fi

    cp -r "$file" "$DRIFTWM_DIR/"
done

cat "$HOME/.config/driftwm/config.toml" \
    "$HOME/.config/driftwm/outputs.toml" \
    > "$HOME/.config/driftwm/config.tmp"

mv "$HOME/.config/driftwm/config.tmp" \
   "$HOME/.config/driftwm/config.toml"

echo "Applying theme"
matugen image "$(noctalia msg wallpaper-get)" --source-color-index 0

echo ""
echo "Installation complete!"
echo "Cleaning up.... Enjoy your new rice!"

trap 'rm -rf "$REPO_DIR"' EXIT
