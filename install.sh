#!/bin/bash

# Fedora-Hyprland Installation Script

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

show_banner() {
    echo -e "${CYAN}"
    cat << "EOF"
    ╔══════════════════════════════════════════════════════════════╗
    ║                                                              ║
    ║   ██╗  ██╗██╗   ██╗██████╗ ██████╗ ██╗      █████╗ ███╗  ██╗║
    ║   ██║  ██║╚██╗ ██╔╝██╔══██╗██╔══██╗██║     ██╔══██╗████╗ ██║║
    ║   ███████║ ╚████╔╝ ██████╔╝██████╔╝██║     ███████║██╔██╗██║║
    ║   ██╔══██║  ╚██╔╝  ██╔═══╝ ██╔══██╗██║     ██╔══██║██║╚████║║
    ║   ██║  ██║   ██║   ██║     ██║  ██║███████╗██║  ██║██║ ╚███║║
    ║   ╚═╝  ╚═╝   ╚═╝   ╚═╝     ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═║
    ║                                                              ║
    ║          Catppuccin Mocha Rice for Fedora Linux              ║
    ║                                                              ║
    ╚══════════════════════════════════════════════════════════════╝
EOF
    echo -e "${NC}"
}

check_system() {
    echo ""
    print_info "Checking system..."

    if ! grep -q "Fedora" /etc/os-release 2>/dev/null; then
        print_warning "This script is designed for Fedora Linux"
        echo -e "${YELLOW}Continue anyway? (y/N)${NC}"
        read -r response
        if [[ ! "$response" =~ ^[yY]$ ]]; then
            exit 1
        fi
    else
        local version
        version=$(grep VERSION_ID /etc/os-release | cut -d= -f2)
        print_status "Fedora $version detected"
    fi

    if ! ping -c 1 -W 3 google.com &>/dev/null; then
        print_error "No internet connection"
        exit 1
    fi
    print_status "Internet connection OK"
}

install_packages() {
    echo ""
    print_info "Installing packages from packages.txt..."

    local packages
    packages=$(grep -v '^#' "$SCRIPT_DIR/packages.txt" | grep -v '^$' | tr '\n' ' ')

    local failed=()
    local count=0

    for pkg in $packages; do
        echo -n -e "  ${BLUE}Installing${NC} ${BOLD}$pkg${NC}..."
        if sudo dnf install -y "$pkg" &>/dev/null; then
            echo -e " ${GREEN}done${NC}"
            ((count++))
        else
            echo -e " ${RED}failed${NC}"
            failed+=("$pkg")
        fi
    done

    echo ""
    print_status "Installed $count packages"

    if [ ${#failed[@]} -gt 0 ]; then
        print_warning "Failed: ${failed[*]}"
    fi
}

install_fonts() {
    echo ""
    print_info "Installing custom fonts..."

    local font_dir="$HOME/.local/share/fonts"
    mkdir -p "$font_dir"

    if [ -d "$SCRIPT_DIR/fonts" ]; then
        cp -r "$SCRIPT_DIR/fonts"/* "$font_dir/" 2>/dev/null || true
        fc-cache -f &>/dev/null
        print_status "Custom fonts installed (Liga Comic Mono, JetBrains Mono Nerd, etc.)"
    else
        print_warning "No fonts directory found"
    fi

    echo ""
    print_warning "The following fonts are used in hyprlock but must be installed manually:"
    echo "  - StretchPro"
    echo "  - SF Pro Display"
    echo "  - Suisse Int'l Mono"
    echo "  You can find them online or replace them in hypr/hyprlock.conf"
}

main() {
    show_banner

    echo -e "${YELLOW}${BOLD}This will install Hyprland + all dependencies on Fedora.${NC}"
    echo -e "${YELLOW}Press Enter to continue or Ctrl+C to cancel...${NC}"
    read -r

    check_system
    install_packages
    install_fonts

    echo ""
    print_status "Package installation complete!"
    echo ""
    echo -e "${CYAN}Next: run ${BOLD}./deploy.sh${NC}${CYAN} to deploy configuration files.${NC}"
    echo ""
}

main "$@"
