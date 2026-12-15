-- Core keybindings for ShadowVim
local map = vim.keymap.set

-- Set <Space> as the leader key (must happen before plugins load)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Prevent <Space> from moving cursor forward in Normal/Visual mode
map({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- Clear search highlights with <Esc> in Normal mode
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

-- Quick save and quit
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save current file" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit current window" })

-- Window navigation (jump between splits with Ctrl + h/j/k/l)
map("n", "<C-h>", "<C-w>h", { desc = "Move focus to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move focus to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move focus to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move focus to right window" })

-- Window splitting and resizing
map("n", "<leader>sv", "<cmd>vsplit<CR>", { desc = "Split window vertically" })
map("n", "<leader>sh", "<cmd>split<CR>", { desc = "Split window horizontally" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })

-- Buffer navigation (cycle open files in memory)
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete current buffer" })

-- Better visual indenting (keep selection active after < or >)
map("v", "<", "<gv", { desc = "Indent left and reselect" })
map("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Move selected lines up/down in Visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down", silent = true })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up", silent = true })

-- Keep cursor centered during half-page jumps and search navigation
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })
map("n", "n", "nzzzv", { desc = "Next search result centered" })
map("n", "N", "Nzzzv", { desc = "Previous search result centered" })

-- Integrated terminal workflow (native Neovim terminal)
map("n", "<leader>th", "<cmd>belowright 12split | terminal<CR>", { desc = "Open horizontal terminal" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode to Normal mode" })
map("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Move from terminal to left window" })
map("t", "<C-j>", "<C-\\><C-n><C-w>j", { desc = "Move from terminal to lower window" })
map("t", "<C-k>", "<C-\\><C-n><C-w>k", { desc = "Move from terminal to upper window" })
map("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Move from terminal to right window" })
