return {
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics (Project)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Diagnostics (Buffer)" },
      { "<leader>xt", "<cmd>Trouble todo toggle<CR>", desc = "TODOs (Project)" },
    },
    opts = {
      icons = {
        indent = {
          fold_open = "v ",
          fold_closed = "> ",
        },
        folder_closed = "[+] ",
        folder_open = "[-] ",
        kinds = {},
      },
    },
  },
  {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      signs = false,
    },
  },
}
