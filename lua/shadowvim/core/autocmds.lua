-- Core autocommands and custom user commands for ShadowVim
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- 1. Briefly highlight yanked (copied) text so you see exactly what was copied
autocmd("TextYankPost", {
  group = augroup("ShadowYankHighlight", { clear = true }),
  desc = "Highlight text briefly on yank",
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 })
  end,
})

-- 2. Use 2-space indentation for Lua, JSON, YAML, and Markdown files
autocmd("FileType", {
  group = augroup("ShadowTwoSpaceIndent", { clear = true }),
  pattern = { "lua", "json", "yaml", "markdown" },
  desc = "Set 2-space indent for config/markup languages",
  callback = function()
    vim.bo.tabstop = 2
    vim.bo.shiftwidth = 2
    vim.bo.softtabstop = 2
  end,
})

-- 3. Restore cursor to last known position when reopening a file
autocmd("BufReadPost", {
  group = augroup("ShadowRestoreCursor", { clear = true }),
  desc = "Jump to last known cursor position on file open",
  callback = function(event)
    local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(event.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- 4. Custom user command: :ShadowHealth (quick summary of ShadowVim environment)
vim.api.nvim_create_user_command("ShadowHealth", function()
  local v = vim.version()
  local msg = string.format(
    "ShadowVim active | Neovim %d.%d.%d | Config: %s",
    v.major,
    v.minor,
    v.patch,
    vim.fn.stdpath("config")
  )
  vim.notify(msg, vim.log.levels.INFO)
end, { desc = "Show ShadowVim version and config path" })

-- 5. C / C++ compile and run shortcuts (<leader>cb build, <leader>cr build & run)
autocmd("FileType", {
  group = augroup("ShadowCWorkflow", { clear = true }),
  pattern = { "c", "cpp" },
  callback = function(event)
    local compiler = vim.bo[event.buf].filetype == "cpp" and "g++ -std=c++20" or "gcc -std=c17"
    vim.keymap.set("n", "<leader>cb", function()
      vim.cmd("w")
      local cmd = string.format("%s -Wall -Wextra -g %s -o %s", compiler, vim.fn.expand("%"), vim.fn.expand("%:r"))
      vim.cmd("belowright 12split | terminal " .. cmd)
    end, { buffer = event.buf, desc = "C/C++: Compile with debug symbols" })

    vim.keymap.set("n", "<leader>cr", function()
      vim.cmd("w")
      local cmd = string.format("%s -Wall -Wextra -g %s -o %s && ./%s", compiler, vim.fn.expand("%"), vim.fn.expand("%:r"), vim.fn.expand("%:r"))
      vim.cmd("belowright 12split | terminal " .. cmd)
    end, { buffer = event.buf, desc = "C/C++: Compile and run" })
  end,
})

-- 6. Rust Cargo workflow shortcuts (<leader>cb cargo check, <leader>cr cargo run, <leader>ct cargo test)
autocmd("FileType", {
  group = augroup("ShadowRustWorkflow", { clear = true }),
  pattern = "rust",
  callback = function(event)
    vim.keymap.set("n", "<leader>cb", "<cmd>w | belowright 12split | terminal cargo build<CR>", { buffer = event.buf, desc = "Rust: cargo build" })
    vim.keymap.set("n", "<leader>cr", "<cmd>w | belowright 12split | terminal cargo run<CR>", { buffer = event.buf, desc = "Rust: cargo run" })
    vim.keymap.set("n", "<leader>ct", "<cmd>w | belowright 12split | terminal cargo test<CR>", { buffer = event.buf, desc = "Rust: cargo test" })
  end,
})
