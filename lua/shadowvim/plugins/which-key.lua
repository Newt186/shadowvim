-- Live keybinding popup cheat-sheet (which-key.nvim)
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "helix",
    delay = 300, -- Show popup 300ms after pressing a prefix key like <Space>
    icons = {
      mappings = false, -- Keep clean text labels without requiring Nerd Fonts
    },
    spec = {
      { "<leader>c", group = "Code / Compile / Format" },
      { "<leader>d", group = "Debug (DAP)" },
      { "<leader>f", group = "Find (Telescope)" },
      { "<leader>h", group = "Git Hunks" },
      { "<leader>s", group = "Splits" },
      { "<leader>t", group = "Terminal" },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Show buffer-local keymaps",
    },
  },
}
