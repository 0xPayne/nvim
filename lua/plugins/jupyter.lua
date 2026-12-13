return {
  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    build = ":UpdateRemotePlugins",
    dependencies = { "3rd/image.nvim" },
    init = function()
      vim.g.molten_image_provider = "none"
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_auto_open_output = false
      vim.g.molten_virt_text_output = true
      vim.g.molten_virt_lines_off_by_1 = true
      vim.g.molten_wrap_output = true
    end,
    keys = {
      { "<leader>mi", ":MoltenInit<CR>", desc = "Molten: init kernel" },
      { "<leader>me", ":MoltenEvaluateOperator<CR>", desc = "Molten: eval operator" },
      { "<leader>ml", ":MoltenEvaluateLine<CR>", desc = "Molten: eval line" },
      { "<leader>mr", ":MoltenReevaluateCell<CR>", desc = "Molten: re-eval cell" },
      {
        "<leader>mr",
        ":<C-u>MoltenEvaluateVisual<CR>gv",
        mode = "v",
        desc = "Molten: eval selection",
      },
      { "<leader>mo", ":noautocmd MoltenEnterOutput<CR>", desc = "Molten: enter output" },
      { "<leader>mh", ":MoltenHideOutput<CR>", desc = "Molten: hide output" },
      { "<leader>md", ":MoltenDelete<CR>", desc = "Molten: delete cell" },
    },
  },
  {
    "GCBallesteros/jupytext.nvim",
    lazy = false, -- must load before an .ipynb is opened
    opts = {
      style = "percent", -- # %% cells → plain .py buffer, pylsp just works
      output_extension = "auto",
      force_ft = "python",
    },
  },
}
