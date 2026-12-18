
#!/usr/bin/env bash

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo ""
echo "================================"
echo "       DRIFTWM DOTFILES"
echo "================================"
echo ""

for config in "$REPO_DIR/config/"*; do
    [ -d "$config" ] || continue

    name="$(basename "$config")"
    destination="$HOME/.config/$name"

    echo "Installing $name..."

    mkdir -p "$destination"
    cp -r "$config/." "$destination/"
done

echo ""
echo "Installation complete!"
echo "Enjoy your new rice!"
