-- Fuzzy finder for files, ripgrep text search, buffers, and help tags
return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
      cond = function()
        return vim.fn.executable("make") == 1
      end,
    },
  },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files in project" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Live grep across project" },
    { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Find open buffers" },
    { "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Search Neovim help tags" },
    { "<leader>fr", "<cmd>Telescope oldfiles<CR>", desc = "Find recently opened files" },
    { "<leader>fk", "<cmd>Telescope keymaps<CR>", desc = "Search all active keymaps" },
  },
  opts = {
    defaults = {
      prompt_prefix = " > ",
      selection_caret = " > ",
      path_display = { "smart" },
      sorting_strategy = "ascending",
      layout_config = {
        horizontal = {
          prompt_position = "top",
          preview_width = 0.55,
        },
      },
      mappings = {
        i = {
          -- Allow Ctrl+j / Ctrl+k to move through results without leaving Insert mode
          ["<C-j>"] = "move_selection_next",
          ["<C-k>"] = "move_selection_previous",
        },
      },
    },
  },
  config = function(_, opts)
    local telescope = require("telescope")
    telescope.setup(opts)
    pcall(telescope.load_extension, "fzf")
  end,
}
