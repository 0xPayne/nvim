local function nav(dir)
  return function()
    vim.cmd.stopinsert()
    vim.cmd.wincmd(dir)
  end
end

return {
  "coder/claudecode.nvim",
  dependencies = { "folke/snacks.nvim" },
  event = "VeryLazy", -- start the IDE server early so :ClaudeCode* and external `claude /ide` work
  opts = {
    focus_after_send = true,
    terminal = {
      split_width_percentage = 0.35,
      snacks_win_opts = {
        keys = {
          nav_h = { "<C-h>", nav("h"), mode = "t", desc = "Window left" },
          nav_j = { "<C-j>", nav("j"), mode = "t", desc = "Window down" },
          nav_k = { "<C-k>", nav("k"), mode = "t", desc = "Window up" },
          nav_l = { "<C-l>", nav("l"), mode = "t", desc = "Window right" },
        },
      },
    },
  },
  keys = {
    { "<leader>a", nil, desc = "AI/Claude Code" },
    {
      "<leader>ai",
      function()
        -- Claude first: `Neotree show` hands focus back to whichever window was current.
        require("claudecode.terminal").open()
        vim.cmd("Neotree show left")
      end,
      desc = "IDE layout (tree + Claude)",
    },
    { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
    { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
    { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
    {
      "<leader>as",
      "<cmd>ClaudeCodeTreeAdd<cr>",
      desc = "Add file",
      ft = { "neo-tree", "oil" },
    },
    { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
    { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
  },
}
