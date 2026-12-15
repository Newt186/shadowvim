-- Colorscheme specification for ShadowVim (Tokyo Night)
return {
  "folke/tokyonight.nvim",
  lazy = false,    -- Load immediately on startup so UI colors never flicker
  priority = 1000, -- Load before all other start plugins
  opts = {
    style = "night", -- Deep dark background matching ShadowVim aesthetic
    transparent = false,
    terminal_colors = true,
    styles = {
      comments = { italic = true },
      keywords = { italic = false },
      functions = {},
      variables = {},
    },
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    vim.cmd.colorscheme("tokyonight-night")
  end,
}
