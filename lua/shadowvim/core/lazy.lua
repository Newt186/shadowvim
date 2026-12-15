-- Plugin manager bootstrap and configuration (lazy.nvim)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Automatically clone lazy.nvim if not already installed
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    lazyrepo,
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

-- Add lazy.nvim to the front of Neovim's runtimepath
vim.opt.rtp:prepend(lazypath)

-- Initialize lazy.nvim and auto-import all modules inside lua/shadowvim/plugins/
require("lazy").setup({
  spec = {
    { import = "shadowvim.plugins" },
  },
  install = {
    -- Do not auto-install missing plugins silently without showing progress
    missing = true,
  },
  checker = {
    -- Check for plugin updates quietly in the background without annoying popups
    enabled = true,
    notify = false,
  },
  change_detection = {
    -- Automatically reload config when you edit files in lua/shadowvim/plugins/
    notify = false,
  },
})
