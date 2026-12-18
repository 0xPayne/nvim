vim.opt.number = true
vim.opt.cursorline = true
vim.opt.relativenumber = true

vim.opt.shiftwidth = 4

vim.opt.signcolumn = "no"

vim.o.wildignore = vim.o.wildignore .. ",.DS_Store"

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.clipboard = "unnamedplus"

vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("YankFlash", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Reload buffers changed on disk (e.g. by Claude) without leaving Neovim.
vim.opt.autoread = true
vim.uv.new_timer():start(
  1000,
  1000,
  vim.schedule_wrap(function()
    if vim.fn.mode() ~= "c" and vim.fn.getcmdwintype() == "" then
      vim.cmd("silent! checktime")
    end
  end)
)
