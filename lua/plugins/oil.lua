return {
  {
    "stevearc/oil.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("oil").setup({
        default_file_explorer = false, -- neo-tree owns directory buffers
        view_options = {
          show_hidden = false,
          is_hidden_file = function(name, bufnr)
            return name == ".DS_Store"
          end,
        },
      })
    end,
  },
}
