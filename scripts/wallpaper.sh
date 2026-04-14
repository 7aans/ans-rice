#!/bin/bash
# ┌─────────────────────────────────────────┐
# │       ans-rice Wallpaper Changer        │
# └─────────────────────────────────────────┘

WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

# Wallpapers folder exist nahi toh banao
mkdir -p "$WALLPAPER_DIR"

# Rofi se wallpaper choose karo
SELECTED=$(ls "$WALLPAPER_DIR" | rofi -dmenu -p "🖼️ Wallpaper")

# Agar kuch select hua
if [ -n "$SELECTED" ]; then
    hyprctl hyprpaper preload "$WALLPAPER_DIR/$SELECTED"
    hyprctl hyprpaper wallpaper ",$WALLPAPER_DIR/$SELECTED"
    echo "✅ Wallpaper changed: $SELECTED"
fi