#!/bin/bash

# Font Installation Script
# Installs Nerd Fonts for terminal use via Homebrew casks

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
source "$ROOT_DIR/scripts/common.sh"

print_header "Terminal Fonts Installation"

check_macos
check_homebrew

FONT_CASKS=(
    "font-meslo-for-powerlevel10k"   # MesloLGS NF (Powerlevel10k)
    "font-meslo-lg-nerd-font"        # MesloLGS Nerd Font (Ghostty and Alacritty configs)
    "font-sauce-code-pro-nerd-font"  # SauceCodePro Nerd Font
    "font-hack-nerd-font"            # Hack Nerd Font
    "font-jetbrains-mono-nerd-font"  # JetBrainsMono Nerd Font
    "font-fira-code-nerd-font"       # FiraCode Nerd Font
)

failed=()
for cask in "${FONT_CASKS[@]}"; do
    if brew list --cask "$cask" &> /dev/null; then
        print_success "$cask is already installed"
        continue
    fi

    print_info "Installing $cask..."
    if brew install --cask "$cask"; then
        print_success "$cask installed"
    else
        print_error "Failed to install $cask"
        failed+=("$cask")
    fi
done

if [ ${#failed[@]} -gt 0 ]; then
    print_warning "Some fonts were not installed: ${failed[*]}"
    print_info "If the font files already exist outside Homebrew, replace them with:"
    print_info "  brew install --cask --force ${failed[*]}"
    exit 1
fi

print_footer "Font installation completed!"
print_info "Restart your terminal to pick up newly installed fonts."
