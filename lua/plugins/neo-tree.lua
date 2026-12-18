return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  lazy = false, -- must load before a directory buffer opens so it can take it over
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  keys = {
    { "<leader>e", "<cmd>Neotree toggle left<cr>", desc = "Toggle file tree" },
    { "<leader>E", "<cmd>Neotree reveal left<cr>", desc = "Reveal current file in tree" },
  },
  opts = {
    close_if_last_window = true,
    popup_border_style = "rounded",
    window = {
      width = 32,
      mappings = {
        ["<space>"] = "none", -- keep <leader> working inside the tree
      },
    },
    filesystem = {
      use_libuv_file_watcher = true,
      follow_current_file = { enabled = true },
      hijack_netrw_behavior = "open_default",
      filtered_items = {
        hide_dotfiles = false,
        never_show = {
          ".git",
          -- macOS metadata
          ".DS_Store",
          ".AppleDouble",
          ".LSOverride",
          ".Spotlight-V100",
          ".Trashes",
          ".fseventsd",
          ".TemporaryItems",
          ".DocumentRevisions-V100",
          ".VolumeIcon.icns",
          -- Windows metadata
          "Thumbs.db",
          "desktop.ini",
        },
        never_show_by_pattern = {
          "._*", -- macOS resource forks on non-HFS volumes
        },
      },
    },
  },
  init = function()
    -- `nvim` or `nvim <dir>`: show the tree beside an empty editor window.
    vim.api.nvim_create_autocmd("VimEnter", {
      group = vim.api.nvim_create_augroup("NeoTreeStartup", { clear = true }),
      callback = function()
        local arg = vim.fn.argv(0)
        if vim.fn.argc() > 1 or (arg ~= "" and vim.fn.isdirectory(arg) == 0) then
          return
        end
        if arg ~= "" then
          vim.cmd.cd(arg)
          vim.cmd.enew()
          vim.cmd("silent! bwipeout #")
        end
        vim.cmd("Neotree show left")
      end,
    })
  end,
}
