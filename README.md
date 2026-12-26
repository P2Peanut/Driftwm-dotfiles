# <p align="center"> <b> Driftwm-dotfiles </b> </p>
<p align="center"> <i> My dotfiles for my driftwm and noctalia setup, with keybinds and theming. </i> </p>

## Screenshots:
![Placeholder](https://files.catbox.moe/vgs3og.png)
![Placeholder](https://files.catbox.moe/gpovx2.png)
![Placeholder](https://files.catbox.moe/46kloe.png)

## Installer:
```bash
curl -fsSL https://raw.githubusercontent.com/P2Peanut/Driftwm-dotfiles/main/install.sh | bash
```

## File structure
```text
.
├── config/
│   ├── driftwm/
│   │   ├── config.toml
│   │   ├── original.toml
│   │   └── outputs.toml
│   ├── matugen/
|   |   ├── templates/
│   │   └── config.toml
│   ├── cava/
|   |   ├── themes/
│   │   └── config
│   ├── fuzzel/
│   │   └── fuzzel.ini
│   ├── kitty/
|   |   ├── themes/
│   │   └── kitty.conf
├── local/
│   ├── state/
│   │   ├── noctalia/
│   │   │   └── settings.toml
│   ├── share/
|   │   ├── icons/
|   |   │   ├── Moga-Black/
|   |   │   ├── MacOS-Like-Dark/
|   |   │   └── MacOS-Like-Light/
├── wallpapers/
├── install.sh
└── README.md
```

## What the installer does
<details>
<summary>Clone the repository</summary>

```bash
REPO_URL="https://github.com/P2Peanut/Driftwm-dotfiles.git"
mkdir -p ~/Downloads
REPO_DIR="$(mktemp -d "$HOME/Downloads/dotfiles.XXXXXX")"

echo "Cloning the repo..."
git clone --depth 1 "$REPO_URL" "$REPO_DIR"
```

</details>

<details>
<summary>Install wallpapers</summary>

```bash
if [ -d "$REPO_DIR/wallpapers" ]; then
    echo "Installing wallpapers..."

    WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

    mkdir -p "$WALLPAPER_DIR"
    cp -r "$REPO_DIR/wallpapers/." "$WALLPAPER_DIR/"

    echo "Wallpapers installed!"
fi
```

</details>

<details>
<summary>Install .local/state contents</summary>

```bash
if [ -d "$REPO_DIR/local" ]; then
    echo "Installing local state files..."
    mkdir -p "$HOME/.local"
    cp -r "$REPO_DIR/local/." "$HOME/.local/"
fi
```

</details>

<details>
<summary>Restart Noctalia</summary>

```bash
pkill noctalia || true

sleep 1

noctalia --daemon
```

</details>

<details>
<summary>Install main config files</summary>

```bash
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
```

</details>

<details>
<summary>Install driftwm config files</summary>

```bash
DRIFTWM_DIR="$HOME/.config/driftwm"

mkdir -p "$DRIFTWM_DIR"

echo "Installing driftwm..."
for file in "$REPO_DIR/config/driftwm/"*; do
    filename=$(basename "$file")
    if [ "$filename" = "outputs.toml" ] && [ -f "$DRIFTWM_DIR/outputs.toml" ]; then
        continue
    fi

    cp -r "$file" "$DRIFTWM_DIR/"
done
```

</details>

<details>
<summary>Merge driftwm config files for permanent changes</summary>

```bash
echo "Merging driftwm .toml files..."
cat "$HOME/.config/driftwm/original.toml" \
    "$HOME/.config/driftwm/outputs.toml" \
    > "$HOME/.config/driftwm/config.toml"
```
> **Note:** The outputs.toml file is only meant for changes within the outputs category of driftwm configuration, so monitors and other displays.

</details>

<details>
<summary>Refresh matugen theme</summary>

```bash
echo "Applying theme..."
matugen image "$(noctalia msg wallpaper-get)" --source-color-index 0
```

</details>

<details>
<summary>Remove temporary repository</summary>

```bash
echo "Cleaning up..."

trap 'rm -rf "$REPO_DIR"' EXIT
```

</details>


## Keybinds
> **Note:** These are only the keybinds added by the installer, edit the driftwm default keybinds in the config file or by using driftwm-settings.

| Shortcut | Action |
|----------|--------|
| `Mod+Space` | Open noctalia launcher |
| `Mod+R` | Refresh theme with matugen |
| `Print` | Open flameshot |
| `Mod+L` | Trigger noctalia lock |
| `Mod+.` | Open bemoji |

## Necessary prerequisites
- Driftwm
- Noctalia
- Matugen
- Awww

## Optional prerequisites
- Kitty
- Flameshot
- Gtk3
- Gtk4
- Cava
- Bemoji
- Fuzzel

## <p align = "center"><ins>Important notes</ins></p>
The current matugen config assumes there are kitty, gtk3, gtk4, cava, fuzzel, and flameshot config directories. If you do not use one of these, <ins>remove them from matugen's config file</ins>. The matugen theming keybind is set in driftwm's config, it uses noctalia's current wallpaper, and <ins>will not work with the current driftwm wallpaper</ins>. There is no flameshot config directory provided in this repository because it is simple and goes unchanged throughout using the dotfiles. If the install gives an error at the theming step, just <ins>press `Mod+R` to refresh the theme manually if noctalia is running</ins>.
<br>
<br>
<br>
<br>

# <p align = "center"><i>MacOS-Like icons</i></p>

<p align="center"> <a href="https://github.com/Scrimas/MacOS-Like">
  <img src="https://github.com/Scrimas/MacOS-Like/blob/main/screenshots/social-preview.jpg"/>
</a> </p>
<br>

<p align="center"> <a href="https://github.com/Scrimas/MacOS-Like">
  <img src="https://github.com/vinceliuice/WhiteSur-gtk-theme/blob/pictures/pictures/download-button.svg"/>
</a> </p>
<br>

# <p align = "center"><i>Strata file manager (from Monolith)</i></p>

<p align="center"> <a href="https://copii.vercel.app/?ct=curl%20-fsSL%20https://raw.githubusercontent.com/apolloKapa/monolith/main/monolith/native/strata/get.sh%20|%20sh&tm=blk&lg=">
  <img src="https://files.catbox.moe/slizhv.png"/>
</a> </p>

<p align = "center"><small>Pressing on either the download button or the image copies the install script for just strata to your clipboard.</small></p>

<p align="center"> <a href="https://copii.vercel.app/?ct=curl%20-fsSL%20https://raw.githubusercontent.com/apolloKapa/monolith/main/monolith/native/strata/get.sh%20|%20sh&tm=blk&lg=">
  <img src="https://github.com/vinceliuice/WhiteSur-gtk-theme/blob/pictures/pictures/download-button.svg"/>
</a> </p>
