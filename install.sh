#!/usr/bin/env bash
set -euo pipefail

echo "==> Checking Neovim version..."
if ! command -v nvim >/dev/null 2>&1; then
  echo "Error: Neovim is not installed. Please install Neovim >= 0.11 first."
  exit 1
fi

NVIM_MINOR=$(nvim --version | head -n1 | sed -E 's/^NVIM v[0-9]+\.([0-9]+).*/\1/')
if [ "${NVIM_MINOR:-0}" -lt 11 ]; then
  echo "Error: ShadowVim requires Neovim >= 0.11 (found $(nvim --version | head -n1))."
  exit 1
fi

echo "==> Installing system dependencies..."
if command -v dnf >/dev/null 2>&1; then
  sudo dnf install -y neovim git ripgrep fd-find gcc make clang-tools-extra rust cargo rustfmt clippy bear lldb wl-clipboard
elif command -v apt-get >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y neovim git ripgrep fd-find gcc make clangd clang-format rustc cargo rustfmt clippy bear lldb xclip wl-clipboard
elif command -v pacman >/dev/null 2>&1; then
  sudo pacman -S --needed --noconfirm neovim git ripgrep fd gcc make clang rust rust-analyzer bear lldb wl-clipboard xclip
elif command -v brew >/dev/null 2>&1; then
  brew install neovim git ripgrep fd llvm rust rust-analyzer bear lua-language-server
else
  echo "Warning: Unsupported package manager. Install git, ripgrep, gcc, make, clangd, rust-analyzer, and lldb manually."
fi

# Install lua-language-server locally on Linux if not already provided by package manager
if ! command -v lua-language-server >/dev/null 2>&1 && [ "$(uname -s)" = "Linux" ] && [ "$(uname -m)" = "x86_64" ]; then
  echo "==> Installing lua-language-server into ~/.local/..."
  mkdir -p ~/.local/share/lua-language-server ~/.local/bin
  LUA_LS_URL=$(curl -fsSL https://api.github.com/repos/LuaLS/lua-language-server/releases/latest | grep -o 'https://.*linux-x64.tar.gz' | head -n 1)
  curl -fsSL "$LUA_LS_URL" | tar -xz -C ~/.local/share/lua-language-server
  ln -sf ~/.local/share/lua-language-server/bin/lua-language-server ~/.local/bin/lua-language-server
fi

echo "==> Syncing ShadowVim plugins headlessly..."
nvim --headless "+Lazy! sync" +qa

echo "==> Done! Launch ShadowVim inside any project with: nvim"
