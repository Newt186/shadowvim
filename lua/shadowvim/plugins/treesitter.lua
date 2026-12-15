-- Syntax tree parsing and highlighting via nvim-treesitter
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    local ts = require("nvim-treesitter")

    -- Core parsers for ShadowVim (C, Rust, Lua, and config/doc formats)
    local languages = {
      "c",
      "cpp",
      "rust",
      "lua",
      "vim",
      "vimdoc",
      "query",
      "markdown",
      "markdown_inline",
      "toml",
      "json",
      "bash",
    }

    ts.setup({})

    -- Install missing parsers automatically in the background
    ts.install(languages)

    -- Enable native Treesitter highlighting and indentation for supported buffers
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("ShadowTreesitterStart", { clear = true }),
      callback = function(args)
        local ok = pcall(vim.treesitter.start, args.buf)
        if ok then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
