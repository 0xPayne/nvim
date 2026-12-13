vim.g.mapleader = " "

local map = vim.keymap.set

-- Clipboard
map("v", "<C-c>", '"+y', { silent = true, desc = "Copy to system clipboard" })

-- Oil
map("n", "<leader>cd", vim.cmd.Oil, { desc = "Open Oil file explorer" })

-- Floating terminal
map("t", "<esc><esc>", "<c-\\><c-n>", { desc = "Exit terminal mode" })
map("n", "<leader>tt", vim.cmd.ZshFloat, { desc = "Toggle floating terminal" })

-- VimTeX
map("n", "<leader>lat", "<cmd>VimtexCompile<cr>", { silent = true, desc = "VimTeX compile & view" })

-- Spell check
map("n", "<leader>ss", "<cmd>set spell!<cr>", { desc = "Toggle spell check" })
