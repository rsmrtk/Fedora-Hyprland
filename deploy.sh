#!/bin/bash

# Fedora-Hyprland Config Deployment Script
# Backs up existing configs, then symlinks project configs to ~/.config

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

print_status()  { echo -e "${GREEN}${BOLD}[+]${NC} $1"; }
print_error()   { echo -e "${RED}${BOLD}[-]${NC} $1"; }
print_warning() { echo -e "${YELLOW}${BOLD}[!]${NC} $1"; }
print_info()    { echo -e "${BLUE}${BOLD}[i]${NC} $1"; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/hyprland-backup-$(date +%Y%m%d-%H%M%S)"

# Config directories to deploy (source_dir -> target_dir relative to ~/.config)
declare -A CONFIG_MAP=(
    ["hypr"]="hypr"
    ["waybar"]="waybar"
    ["rofi"]="rofi"
    ["wofi"]="wofi"
    ["kitty"]="kitty"
    ["swaync"]="swaync"
    ["dunst"]="dunst"
    ["swaylock"]="swaylock"
    ["foot"]="foot"
    ["alacritty"]="alacritty"
    ["fuzzel"]="fuzzel"
    ["MangoHud"]="MangoHud"
    ["gtk-3.0"]="gtk-3.0"
    ["gtk-4.0"]="gtk-4.0"
    ["fastfetch"]="fastfetch"
    ["neofetch"]="neofetch"
    ["nvim"]="nvim"
    ["fish"]="fish"
)

backup_existing() {
    local has_existing=false

    for dir in "${!CONFIG_MAP[@]}"; do
        local target="$HOME/.config/${CONFIG_MAP[$dir]}"
        if [ -e "$target" ] && [ ! -L "$target" ]; then
            has_existing=true
            break
        fi
    done

    if [ "$has_existing" = true ]; then
        print_info "Backing up existing configs to $BACKUP_DIR"
        mkdir -p "$BACKUP_DIR"

        for dir in "${!CONFIG_MAP[@]}"; do
            local target="$HOME/.config/${CONFIG_MAP[$dir]}"
            if [ -e "$target" ] && [ ! -L "$target" ]; then
                echo -n -e "  Backing up ${YELLOW}${CONFIG_MAP[$dir]}${NC}..."
                cp -r "$target" "$BACKUP_DIR/" 2>/dev/null || true
                echo -e " ${GREEN}done${NC}"
            fi
        done

        print_status "Backup saved to $BACKUP_DIR"
    else
        print_info "No existing configs to back up (or already symlinked)"
    fi
}

deploy_configs() {
    print_info "Deploying configurations..."

    mkdir -p "$HOME/.config"

    for dir in "${!CONFIG_MAP[@]}"; do
        local source="$SCRIPT_DIR/$dir"
        local target="$HOME/.config/${CONFIG_MAP[$dir]}"

        if [ ! -d "$source" ]; then
            continue
        fi

        echo -n -e "  Linking ${BOLD}${CONFIG_MAP[$dir]}${NC}..."

        # Remove existing (backup already done)
        rm -rf "$target"

        # Create symlink
        ln -sf "$source" "$target"
        echo -e " ${GREEN}done${NC}"
    done
}

deploy_wallpapers() {
    print_info "Deploying wallpapers..."

    local wall_source="$SCRIPT_DIR/walls"
    local wall_target="$HOME/.config/walls"

    if [ -d "$wall_source" ]; then
        rm -rf "$wall_target"
        ln -sf "$wall_source" "$wall_target"
        print_status "Wallpapers linked to ~/.config/walls"
    fi
}

set_permissions() {
    print_info "Setting script permissions..."

    # Make hyprland scripts executable
    chmod +x "$SCRIPT_DIR/hypr/Scripts/"* 2>/dev/null || true

    # Make waybar scripts executable
    chmod +x "$SCRIPT_DIR/waybar/scripts/"* 2>/dev/null || true

    print_status "Permissions set"
}

create_directories() {
    print_info "Creating user directories..."
    mkdir -p "$HOME/Pictures/screenshot"
    mkdir -p "$HOME/Videos/record"
    mkdir -p "$HOME/Audio"
    print_status "Directories created (Pictures/screenshot, Videos/record, Audio)"
}

setup_environment() {
    local shell_rc="$HOME/.zshrc"
    [ ! -f "$shell_rc" ] && shell_rc="$HOME/.bashrc"

    if ! grep -q "# Hyprland Wayland environment" "$shell_rc" 2>/dev/null; then
        print_info "Adding Wayland environment variables to $(basename "$shell_rc")..."

        cat >> "$shell_rc" << 'ENVEOF'

# Hyprland Wayland environment
export MOZ_ENABLE_WAYLAND=1
export QT_QPA_PLATFORM=wayland
export XDG_CURRENT_DESKTOP=Hyprland
export XDG_SESSION_TYPE=wayland
export SDL_VIDEODRIVER=wayland
export _JAVA_AWT_WM_NONREPARENTING=1
ENVEOF

        print_status "Environment variables added"
    else
        print_info "Environment variables already configured"
    fi
}

show_keybindings() {
    echo ""
    echo -e "${CYAN}${BOLD}Key Bindings:${NC}"
    echo -e "  ${BOLD}SUPER + Return${NC}        Terminal (Kitty)"
    echo -e "  ${BOLD}SUPER + D${NC}             Rofi launcher"
    echo -e "  ${BOLD}SUPER + C${NC}             Kill window"
    echo -e "  ${BOLD}SUPER + F${NC}             Fullscreen"
    echo -e "  ${BOLD}SUPER + Space${NC}         Toggle float"
    echo -e "  ${BOLD}SUPER + S${NC}             Screenshot (area)"
    echo -e "  ${BOLD}SUPER + R${NC}             Resize mode"
    echo -e "  ${BOLD}SUPER + N${NC}             Toggle waybar"
    echo -e "  ${BOLD}SUPER + SHIFT + X${NC}     Wlogout"
    echo -e "  ${BOLD}SUPER + [1-0]${NC}         Workspaces"
    echo -e "  ${BOLD}SUPER + -${NC}             Scratchpad"
    echo -e "  ${BOLD}ALT + Shift${NC}           Switch EN/UA"
    echo ""
}

main() {
    echo ""
    echo -e "${CYAN}${BOLD}Fedora-Hyprland Config Deployment${NC}"
    echo -e "${CYAN}==================================${NC}"
    echo ""
    echo -e "${YELLOW}This will symlink configs from this repo to ~/.config${NC}"
    echo -e "${YELLOW}Existing configs will be backed up first.${NC}"
    echo ""
    echo -e "${YELLOW}Press Enter to continue or Ctrl+C to cancel...${NC}"
    read -r

    backup_existing
    echo ""
    deploy_configs
    echo ""
    deploy_wallpapers
    set_permissions
    echo ""
    create_directories
    echo ""
    setup_environment
    show_keybindings

    echo -e "${GREEN}${BOLD}Deployment complete!${NC}"
    echo ""
    echo -e "${CYAN}Next steps:${NC}"
    echo "  1. Edit hypr/hyprland.conf to adjust monitor settings for your setup"
    echo "  2. Log out and select 'Hyprland' from your display manager"
    echo "  3. Reload config anytime with SUPER + SHIFT + C"
    echo ""
}

main "$@"
