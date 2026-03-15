#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KITTY_CONFIG="$HOME/.config/kitty"

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; NC='\033[0m'
info()    { echo -e "${CYAN}  →${NC} $*"; }
success() { echo -e "${GREEN}  ✓${NC} $*"; }
warn()    { echo -e "${YELLOW}  !${NC} $*"; }
error()   { echo -e "${RED}  ✗${NC} $*"; exit 1; }

OS="$(uname -s)"
case "$OS" in
  Darwin) PLATFORM="macos" ;;
  Linux)  PLATFORM="linux" ;;
  *)      error "Unsupported OS: $OS" ;;
esac

echo ""
echo "  kitty-superbird installer"
echo "  Platform: $OS"
echo ""

has() { command -v "$1" &>/dev/null; }

# ── Install kitty if missing ──────────────────────────────────────────────────
if ! has kitty; then
  info "Installing kitty..."
  if [ "$PLATFORM" = "macos" ]; then
    if has brew; then
      brew install --cask kitty
    else
      curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
    fi
  else
    curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
    # add to PATH if installed to ~/.local
    if [ -f "$HOME/.local/kitty.app/bin/kitty" ]; then
      ln -sf "$HOME/.local/kitty.app/bin/kitty" "$HOME/.local/bin/kitty" 2>/dev/null || true
    fi
  fi
fi

has kitty || error "kitty install failed or not in PATH"
success "kitty $(kitty --version | awk '{print $2}') ready"

# ── Install JetBrains Mono Nerd Font ─────────────────────────────────────────
FONT_DIR="$HOME/.local/share/fonts/JetBrainsMono"
if [ ! -d "$FONT_DIR" ]; then
  info "Installing JetBrainsMono Nerd Font..."
  mkdir -p "$FONT_DIR"
  curl -fLo /tmp/jbm.zip \
    "https://github.com/ryanoasis/nerd-fonts/releases/download/v3.2.1/JetBrainsMono.zip"
  unzip -q /tmp/jbm.zip -d "$FONT_DIR"
  rm /tmp/jbm.zip
  fc-cache -f 2>/dev/null || true
  success "Font installed"
else
  success "JetBrainsMono Nerd Font already installed"
fi

# ── Backup existing kitty config ──────────────────────────────────────────────
if [ -d "$KITTY_CONFIG" ] && [ "$(ls -A "$KITTY_CONFIG" 2>/dev/null)" ]; then
  BACKUP="$HOME/.config/kitty.backup.$(date +%Y%m%d_%H%M%S)"
  warn "Existing kitty config found — backing up to $BACKUP"
  cp -r "$KITTY_CONFIG" "$BACKUP"
fi

# ── Install config ────────────────────────────────────────────────────────────
info "Installing kitty config to $KITTY_CONFIG..."
mkdir -p "$KITTY_CONFIG"
cp "$REPO_DIR/kitty.conf" "$KITTY_CONFIG/kitty.conf"
success "Config installed"

echo ""
echo -e "${GREEN}  All done!${NC}"
echo ""
echo "  Restart kitty or reload config with: ctrl+shift+f5"
echo ""
