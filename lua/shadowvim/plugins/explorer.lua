-- Edit the filesystem like a normal Neovim buffer (oil.nvim)
return {
  "stevearc/oil.nvim",
  keys = {
    { "-", "<cmd>Oil<CR>", desc = "Open parent directory (Oil)" },
  },
  opts = {
    default_file_explorer = true,
    columns = {}, -- Clean text-only view without requiring Nerd Fonts
    view_options = {
      show_hidden = true,
    },
    keymaps = {
      ["q"] = "actions.close",
    },
  },
}
