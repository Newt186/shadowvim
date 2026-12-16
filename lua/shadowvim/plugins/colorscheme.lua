return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  keys = {
    {
      "<leader>ut",
      function()
        vim.g.shadowvim_transparent = not vim.g.shadowvim_transparent
        require("tokyonight").setup({
          style = "night",
          transparent = vim.g.shadowvim_transparent,
          styles = {
            sidebars = vim.g.shadowvim_transparent and "transparent" or "dark",
            floats = vim.g.shadowvim_transparent and "transparent" or "dark",
          },
          on_highlights = function(hl, c)
            hl["@keyword.directive"] = { fg = c.magenta, bold = true }
            hl["@type.builtin"] = { fg = c.cyan, italic = true }
          end,
        })
        vim.cmd.colorscheme("tokyonight-night")
      end,
      desc = "Toggle transparent background",
    },
  },
  config = function()
    vim.g.shadowvim_transparent = false
    require("tokyonight").setup({
      style = "night",
      transparent = false,
      on_highlights = function(hl, c)
        hl["@keyword.directive"] = { fg = c.magenta, bold = true }
        hl["@type.builtin"] = { fg = c.cyan, italic = true }
      end,
    })
    vim.cmd.colorscheme("tokyonight-night")
  end,
}
