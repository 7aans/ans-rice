#!/bin/bash
# ┌─────────────────────────────────────────┐
# │       ans-rice Install Script           │
# │   Run this after fresh Arch + Hyprland  │
# └─────────────────────────────────────────┘

set -uo pipefail

# ── Colors ───────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# ── Banner ───────────────────────────────
echo -e "${BLUE}"
echo "  █████╗ ███╗   ██╗███████╗    ██████╗ ██╗ ██████╗███████╗"
echo " ██╔══██╗████╗  ██║██╔════╝    ██╔══██╗██║██╔════╝██╔════╝"
echo " ███████║██╔██╗ ██║███████╗    ██████╔╝██║██║     █████╗  "
echo " ██╔══██║██║╚██╗██║╚════██║    ██╔══██╗██║██║     ██╔══╝  "
echo " ██║  ██║██║ ╚████║███████║    ██║  ██║██║╚██████╗███████╗"
echo " ╚═╝  ╚═╝╚═╝  ╚═══╝╚══════╝    ╚═╝  ╚═╝╚═╝ ╚═════╝╚══════╝"
echo -e "${NC}"
echo -e "${GREEN}         ans-rice — Minimal Hyprland Setup${NC}"
echo ""

# ── Dotfiles Directory ───────────────────
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ── AUR Helper Check ─────────────────────
if command -v yay &>/dev/null; then
    AUR="yay"
elif command -v paru &>/dev/null; then
    AUR="paru"
else
    echo -e "${YELLOW}Installing yay...${NC}"
    sudo pacman -S --needed git base-devel
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay && makepkg -si --noconfirm
    cd "$DOTFILES_DIR"
    AUR="yay"
fi

echo -e "${GREEN}Using AUR helper: $AUR${NC}"
echo ""

# ── Packages ─────────────────────────────
PACKAGES=(
    # Hyprland Core
    hyprland
    hyprpaper
    xdg-desktop-portal-hyprland

    # Terminal
    kitty

    # Status Bar
    waybar

    # Launcher
    rofi-wayland

    # Notifications
    dunst
    libnotify

    # File Manager
    thunar
    thunar-archive-plugin

    # Fonts
    ttf-jetbrains-mono-nerd
    noto-fonts
    noto-fonts-emoji

    # Icons
    papirus-icon-theme

    # Screenshot
    grimblast-git

    # Audio
    pipewire
    pipewire-pulse
    wireplumber
    pavucontrol

    # Brightness
    brightnessctl

    # Polkit
    polkit-gnome

    # Network
    networkmanager
    network-manager-applet

    # Clipboard
    cliphist
    wl-clipboard

    # ZSH
    zsh
    zsh-autosuggestions
    zsh-syntax-highlighting

    # Utilities
    btop
    neofetch
    git
    curl
    wget
    unzip
    zip
)

echo -e "${YELLOW}Installing packages...${NC}"
$AUR -S --needed --noconfirm "${PACKAGES[@]}"
echo -e "${GREEN}✅ Packages installed!${NC}"
echo ""

# ── Symlink Function ─────────────────────
link() {
    local src="$DOTFILES_DIR/$1"
    local dst="$HOME/.config/$2"
    mkdir -p "$(dirname "$dst")"
    if [ -d "$dst" ] || [ -f "$dst" ]; then
        echo -e "${YELLOW}  Backing up: $dst → $dst.bak${NC}"
        mv "$dst" "$dst.bak"
    fi
    ln -sf "$src" "$dst"
    echo -e "${GREEN}  ✅ $1 → $dst${NC}"
}

# ── Config Symlinks ──────────────────────
echo -e "${YELLOW}Setting up config symlinks...${NC}"
link "hypr"       "hypr"
link "waybar"     "waybar"
link "kitty"      "kitty"
link "rofi"       "rofi"
link "hyprpaper"  "hyprpaper"
echo ""

# ── Wallpapers Setup ─────────────────────
echo -e "${YELLOW}Setting up Wallpapers...${NC}"
mkdir -p "$HOME/Pictures/Wallpapers"

if [ ! -f "$HOME/Pictures/Wallpapers/my.jpg" ]; then
    cp "$DOTFILES_DIR/wallpapers/my.jpg" "$HOME/Pictures/Wallpapers/my.jpg"
    echo -e "${GREEN}  ✅ Default wallpaper copied!${NC}"
else
    echo -e "${GREEN}  ✅ Wallpaper already exists!${NC}"
fi
echo ""

# ── Wallpaper Changer Script ─────────────
echo -e "${YELLOW}Setting up wallpaper changer...${NC}"
mkdir -p "$HOME/.local/bin"
chmod +x "$DOTFILES_DIR/scripts/wallpaper.sh"
ln -sf "$DOTFILES_DIR/scripts/wallpaper.sh" "$HOME/.local/bin/wallpaper"
echo -e "${GREEN}  ✅ Wallpaper changer ready! (SUPER + W)${NC}"
echo ""

# ── ZSH Setup ────────────────────────────
echo -e "${YELLOW}Setting up ZSH...${NC}"
if [ "$SHELL" != "$(which zsh)" ]; then
    chsh -s "$(which zsh)"
    echo -e "${GREEN}  ✅ ZSH set as default shell!${NC}"
else
    echo -e "${GREEN}  ✅ ZSH already default!${NC}"
fi

# ── Powerlevel10k ────────────────────────
if [ ! -d "$HOME/.powerlevel10k" ]; then
    echo -e "${YELLOW}Installing Powerlevel10k...${NC}"
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/.powerlevel10k
    echo 'source ~/.powerlevel10k/powerlevel10k.zsh-theme' >>~/.zshrc
    echo -e "${GREEN}  ✅ Powerlevel10k installed!${NC}"
else
    echo -e "${GREEN}  ✅ Powerlevel10k already installed!${NC}"
fi
echo ""

# ── Done ─────────────────────────────────
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  🎉 ans-rice setup complete!${NC}"
echo -e "${GREEN}  Reboot karo aur Hyprland login karo!${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"