# ShadowVim

A bespoke, minimalist, keyboard-driven Neovim distribution built from scratch for C and Rust systems development.

## Requirements
- Neovim >= 0.11 (tested on Neovim 0.13.0)
- git, gcc, make, ripgrep, clangd, rust-analyzer, lldb-dap

## Quick Install (Fedora, Ubuntu/Debian, Arch, macOS)
1. git clone [https://github.com/YOUR_USERNAME/shadowvim.git](https://github.com/YOUR_USERNAME/shadowvim.git) ~/.config/nvim
2. cd ~/.config/nvim && ./install.sh

## Architecture
- init.lua: Entry point (loads core, then lazy.nvim)
- install.sh: Cross-platform dependency and plugin bootstrapper
- lazy-lock.json: Reproducible plugin commit lockfile
- lua/shadowvim/core/init.lua: Core module loader
- lua/shadowvim/core/options.lua: Editor behavior, portable clipboard, hybrid numbers
- lua/shadowvim/core/keymaps.lua: Leader (Space), splits, buffers, terminal
- lua/shadowvim/core/autocmds.lua: Yank highlight, filetype indent, C/Rust build and run
- lua/shadowvim/core/lazy.lua: lazy.nvim bootstrapper
- lua/shadowvim/plugins/colorscheme.lua: tokyonight.nvim (night)
- lua/shadowvim/plugins/treesitter.lua: nvim-treesitter (C, C++, Rust, Lua, TOML, Bash)
- lua/shadowvim/plugins/telescope.lua: telescope.nvim + telescope-fzf-native.nvim
- lua/shadowvim/plugins/explorer.lua: oil.nvim buffer file manager
- lua/shadowvim/plugins/lsp.lua: Native vim.lsp.config (clangd, rust_analyzer, lua_ls)
- lua/shadowvim/plugins/completion.lua: nvim-cmp + LuaSnip
- lua/shadowvim/plugins/formatting.lua: conform.nvim (clang-format, rustfmt, LSP fallback)
- lua/shadowvim/plugins/debug.lua: nvim-dap + nvim-dap-ui (lldb-dap)
- lua/shadowvim/plugins/git.lua: gitsigns.nvim
- lua/shadowvim/plugins/statusline.lua: lualine.nvim
- lua/shadowvim/plugins/which-key.lua: Live keybinding popup

## Core Keybindings (Leader = Space)

### General, Files, and Navigation
- `-`: Open parent directory buffer (Oil file manager; `q` to close)
- `<Space>` (pause 0.3s): Live keybinding cheat-sheet (which-key)
- `<leader>w` / `<leader>q`: Save file / Quit window
- `<C-h/j/k/l>`: Move across window splits
- `<leader>sv` / `<leader>sh`: Vertical / Horizontal split
- `<S-h>` / `<S-l>`: Previous / Next buffer
- `<leader>th`: Open horizontal terminal (`<Esc><Esc>` exits terminal mode)

### Search (Telescope)
- `<leader>ff`: Find files in project
- `<leader>fg`: Live grep across project (ripgrep)
- `<leader>fb`: Switch open buffers
- `<leader>fk`: Search all active keymaps

### LSP, C, and Rust Workflows
- `gd` / `gr` / `gi`: Go to definition / references / implementation
- `K`: Hover type and documentation
- `<leader>rn` / `<leader>ca`: Rename symbol / Code action
- `<leader>cf`: Format buffer or selection
- `<leader>cb`: C/C++ compile with `-g` / Rust cargo build
- `<leader>cr`: C/C++ compile and run / Rust cargo run
- `<leader>ct`: Rust cargo test

### Debugging (nvim-dap + lldb-dap)
- `<leader>db`: Toggle breakpoint
- `<leader>dc`: Start / Continue debugging
- `<leader>di` / `<leader>do` / `<leader>dO`: Step into / Step over / Step out
- `<leader>du` / `<leader>dt`: Toggle debug UI / Terminate session

### Git (gitsigns.nvim)
- `]h` / `[h`: Next / Previous Git hunk
- `<leader>hp`: Preview hunk diff
- `<leader>hs` / `<leader>hr`: Stage / Reset hunk
- `<leader>hb`: Blame current line
