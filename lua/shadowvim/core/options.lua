-- Core editor options for ShadowVim
local opt = vim.opt

-- Line numbers (hybrid: exact number on current line, relative distance elsewhere)
opt.number = true
opt.relativenumber = true

-- Indentation (4 spaces default; standard for C and Rust)
opt.tabstop = 4        -- Visual width of a <Tab> character
opt.shiftwidth = 4     -- Spaces used for auto-indent and >> / <<
opt.softtabstop = 4    -- Spaces inserted when pressing <Tab>
opt.expandtab = true   -- Convert <Tab> presses into spaces
opt.smartindent = true -- Auto-indent new lines based on syntax/braces

-- Search behavior
opt.ignorecase = true  -- Case-insensitive search by default...
opt.smartcase = true   -- ...unless the query contains an uppercase letter
opt.hlsearch = true    -- Highlight search matches
opt.incsearch = true   -- Show matches incrementally while typing

-- Appearance & UI
opt.termguicolors = true -- Enable 24-bit RGB colors in terminal
opt.signcolumn = "yes"   -- Always reserve left gutter for diagnostics/git signs (prevents text jitter)
opt.cursorline = true    -- Subtle highlight on the active line
opt.colorcolumn = "100"  -- Visual ruler at 100 chars (Rust rustfmt default)
opt.wrap = false         -- Do not soft-wrap long code lines
opt.scrolloff = 8        -- Keep at least 8 lines visible above/below cursor when scrolling
opt.sidescrolloff = 8    -- Keep at least 8 columns visible left/right

-- Window splitting (natural reading direction)
opt.splitright = true -- Vertical splits open to the right
opt.splitbelow = true -- Horizontal splits open below

-- Persistence & responsiveness
opt.undofile = true      -- Save undo history across sessions
opt.swapfile = false     -- Disable legacy .swp files (undofile + git handle recovery better)
opt.updatetime = 250     -- Faster CursorHold events (used later for LSP hover & git signs)
opt.timeoutlen = 400     -- Milliseconds to wait for mapped key sequences (e.g., <Space>ff)

-- System clipboard integration (uses wl-copy/wl-paste on Fedora GNOME Wayland)
opt.clipboard = "unnamedplus"

-- Completion menu behavior (prepares native completion & nvim-cmp)
opt.completeopt = { "menu", "menuone", "noselect" }

-- Portable system clipboard (Wayland, X11, macOS, or built-in OSC52 fallback)
opt.clipboard = "unnamedplus"
if vim.fn.has("wsl") == 0 and vim.fn.has("mac") == 0 then
  if os.getenv("WAYLAND_DISPLAY") and vim.fn.executable("wl-copy") == 1 then
    vim.g.clipboard = {
      name = "wl-clipboard",
      copy = { ["+"] = "wl-copy", ["*"] = "wl-copy" },
      paste = { ["+"] = "wl-paste --no-newline", ["*"] = "wl-paste --no-newline" },
      cache_enabled = 0,
    }
  end
end
