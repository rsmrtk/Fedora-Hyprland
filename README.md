# Fedora-Hyprland

Catppuccin Mocha rice for Hyprland on Fedora Linux.

## Screenshots

<!-- Add screenshots here -->
<!-- ![Desktop](screenshots/desktop.png) -->
<!-- ![Lock Screen](screenshots/lockscreen.png) -->

## Overview

| Component | Tool |
|---|---|
| **OS** | Fedora 42 |
| **WM** | Hyprland 0.51+ |
| **Bar** | Waybar |
| **Launcher** | Rofi (primary), Wofi, Fuzzel |
| **Terminal** | Kitty (primary), Alacritty, Foot |
| **Notifications** | SwayNC |
| **OSD** | SwayOSD |
| **Lock Screen** | Hyprlock |
| **Logout** | Wlogout |
| **Wallpaper** | swww |
| **Blue Light** | Hyprsunset |
| **Editor** | Neovim (LazyVim) |
| **Shell** | Zsh (Oh-My-Zsh + Powerlevel10k) |
| **File Manager** | Thunar |
| **Browser** | Zen |
| **Color Theme** | Catppuccin Mocha |
| **GTK Theme** | adw-gtk3-dark |
| **Icons** | Papirus-dark / breeze-dark |
| **Cursor** | catppuccin-mocha-dark-cursors |
| **Font** | Liga Comic Mono, JetBrains Mono Nerd |

## Features

- **Catppuccin Mocha** palette across all components
- **Dual monitor** setup (2560x1440 + 1920x1080@144Hz)
- **10 persistent workspaces** + 4 named special workspaces (scratchpad, spotify, code, obsidian)
- **Sway-inspired keybindings** for easy migration
- **Dual language** input (US/Ukrainian, Alt+Shift toggle)
- **Bouncy animations** with custom overshot/cartoonbounce bezier curves
- **Semi-transparent** kitty terminal (80% opacity with blur)
- **Hyprlock** with blurred screenshot, split clock, live song info
- **Hyprsunset** blue light filter with time-based profiles
- **Waybar** with world clock, CPU/RAM/temp monitoring, language indicator

## Installation

### 1. Install packages

```bash
git clone https://github.com/YOUR_USERNAME/Fedora-Hyprland.git
cd Fedora-Hyprland
./install.sh
```

This installs all required packages from `packages.txt` and custom fonts.

### 2. Deploy configs

```bash
./deploy.sh
```

This backs up your existing configs and symlinks the project configs to `~/.config/`.

### 3. Post-install

1. Edit `hypr/hyprland.conf` lines 28-31 to match your monitor setup
2. Log out and select **Hyprland** from your display manager
3. The following fonts must be installed manually for hyprlock:
   - StretchPro
   - SF Pro Display
   - Suisse Int'l Mono

## Key Bindings

| Shortcut | Action |
|---|---|
| `SUPER + Return` | Terminal (Kitty) |
| `SUPER + D` | Rofi launcher |
| `SUPER + M` | Wofi launcher |
| `SUPER + C` | Kill window |
| `SUPER + E` | File manager (Thunar) |
| `SUPER + F` | Fullscreen |
| `SUPER + Space` | Toggle floating |
| `SUPER + S` | Screenshot (select area) |
| `SUPER + Print` | Screenshot (full screen) |
| `SUPER + V` | Screen record |
| `SUPER + BackSpace` | Stop recording |
| `SUPER + R` | Resize mode (j/k/l/; or arrows) |
| `SUPER + N` | Toggle waybar |
| `SUPER + P` | Color picker |
| `SUPER + T` | Time notification |
| `SUPER + SHIFT + X` | Wlogout |
| `SUPER + SHIFT + C` | Reload config |
| `SUPER + [1-0]` | Switch workspace |
| `SUPER + SHIFT + [1-0]` | Move window to workspace |
| `SUPER + Tab` | Previous workspace |
| `SUPER + -` | Scratchpad |
| `SUPER + j/k/l/;` | Move focus |
| `SUPER + SHIFT + j/k/l/;` | Move window |
| `SUPER + CTRL + arrows` | Resize window |
| `SUPER + SHIFT + End` | Power off |
| `SUPER + SHIFT + Home` | Reboot |
| `ALT + Shift` | Switch EN/UA layout |
| `F11 / F12` | Volume down/up |

## Project Structure

```
Fedora-Hyprland/
├── hypr/                  # Hyprland compositor
│   ├── hyprland.conf      # Main config
│   ├── hyprlock.conf      # Lock screen
│   ├── hyprsunset.conf    # Blue light filter
│   ├── mocha.conf         # Catppuccin Mocha palette
│   └── Scripts/           # Helper scripts
├── waybar/                # Status bar
│   ├── config             # Bar layout
│   ├── style.css          # Active stylesheet
│   ├── scripts/           # Waybar scripts
│   └── configs/           # Custom modules
├── rofi/                  # App launcher
│   ├── config.rasi
│   └── catppuccin.rasi
├── wofi/                  # Alternative launcher
├── kitty/                 # Primary terminal
├── swaync/                # Notifications
├── dunst/                 # Notifications (backup)
├── swaylock/              # Lock screen (legacy)
├── foot/                  # Terminal (secondary)
├── alacritty/             # Terminal (secondary)
├── fuzzel/                # Launcher (secondary)
├── MangoHud/              # Gaming overlay
├── gtk-3.0/               # GTK3 theme
├── gtk-4.0/               # GTK4 theme
├── nvim/                  # Neovim (LazyVim)
├── fastfetch/             # System info
├── neofetch/              # System info (legacy)
├── fish/                  # Fish shell
├── walls/                 # Wallpapers
├── fonts/                 # Custom fonts
├── packages.txt           # Fedora packages list
├── install.sh             # Package installer
├── deploy.sh              # Config deployer
└── README.md
```

## Color Palette (Catppuccin Mocha)

| Color | Hex | Usage |
|---|---|---|
| Base | `#1e1e2e` | Background |
| Crust | `#11111b` | Darkest background |
| Mantle | `#181825` | Secondary background |
| Surface0 | `#313244` | Input fields |
| Text | `#cdd6f4` | Primary text |
| Mauve | `#cba6f7` | Primary accent |
| Blue | `#89b4fa` | Secondary accent |
| Sapphire | `#74c7ec` | Links |
| Green | `#a6e3a1` | Success |
| Peach | `#fab387` | Warnings |
| Red | `#f38ba8` | Errors |
| Pink | `#f5c2e7` | Empty workspaces |
| Lavender | `#b4befe` | Borders |
| Active border | `#00d4ff` | Window border gradient |

## Autostart Stack

```
nm-applet -> swww-daemon -> wallpaper -> hyprsunset -> waybar ->
blueman-applet -> syncthing -> swaync -> swayosd-server
```

## Credits

- [Hyprland](https://hyprland.org/)
- [Catppuccin](https://github.com/catppuccin/catppuccin)
- [Liga Comic Mono](https://github.com/shannpersand/comic-mono-font)
