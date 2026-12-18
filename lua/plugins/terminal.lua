local function nav(dir)
  return function()
    vim.cmd.stopinsert()
    vim.cmd.wincmd(dir)
  end
end

local function toggle()
  Snacks.terminal.toggle(nil, {
    win = {
      position = "bottom",
      height = 0.3,
      keys = {
        nav_h = { "<C-h>", nav("h"), mode = "t", desc = "Window left" },
        nav_j = { "<C-j>", nav("j"), mode = "t", desc = "Window down" },
        nav_k = { "<C-k>", nav("k"), mode = "t", desc = "Window up" },
        nav_l = { "<C-l>", nav("l"), mode = "t", desc = "Window right" },
      },
    },
  })
end

-- Bottom terminal spanning the full width, below the tree, code and Claude.
-- <C-/> toggles it from normal or terminal mode; 2<C-/> opens a second one beside it.
return {
  "folke/snacks.nvim",
  keys = {
    { "<C-/>", toggle, mode = { "n", "t" }, desc = "Toggle bottom terminal" },
    { "<C-_>", toggle, mode = { "n", "t" }, desc = "which_key_ignore" }, -- what <C-/> sends in some terminals
  },
}
