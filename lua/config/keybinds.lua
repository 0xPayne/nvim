vim.g.mapleader = " "

local map = vim.keymap.set

-- Clipboard: y/p use the system clipboard (options.lua); x/X shouldn't overwrite it
map("n", "x", '"_x', { desc = "Delete char (keep clipboard)" })
map("n", "X", '"_X', { desc = "Delete char before (keep clipboard)" })

-- Windows: move between tree | code | Claude (Claude's terminal maps live in claudecode.lua)
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Oil
map("n", "<leader>cd", function()
  require("oil").open_float()
end, { desc = "Open Oil (floating)" })

-- Floating terminal
map("t", "<esc><esc>", "<c-\\><c-n>", { desc = "Exit terminal mode" })
map("n", "<leader>tt", vim.cmd.ZshFloat, { desc = "Toggle floating terminal" })

-- VimTeX
map("n", "<leader>lat", "<cmd>VimtexCompile<cr>", { silent = true, desc = "VimTeX compile & view" })

-- Spell check
map("n", "<leader>ss", "<cmd>set spell!<cr>", { desc = "Toggle spell check" })
