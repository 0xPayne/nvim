local function enable_transparency()
  vim.api.nvim_set_hl(0, "Normal", { ctermbg = "none", bg = "none" })
  vim.api.nvim_set_hl(0, "NormalFloat", { ctermbg = "none", bg = "none" })
  vim.api.nvim_set_hl(0, "LineNr", { ctermbg = "none", bg = "none" })
  vim.api.nvim_set_hl(0, "NormalNC", { ctermbg = "none", bg = "none" })
  vim.api.nvim_set_hl(0, "EndOfBuffer", { ctermbg = "none", bg = "none" })
end

return {
  {
    "navarasu/onedark.nvim",
    priority = 1000,
    config = function()
      require("onedark").setup({ style = "darker", code_style = { functions = "italic" } })
      require("onedark").load()
      enable_transparency()
      local syntax = {
        ["@keyword"] = "#F92672", -- pink
        ["@operator"] = "#F92672",
        ["@function"] = { fg = "#A6E22E", italic = true }, -- green
        ["@function.builtin"] = { fg = "#66D9EF", italic = true },
        ["@type"] = "#66D9EF", -- cyan
        ["@variable.parameter"] = "#FD971F", -- orange
        ["@string"] = "#E6DB74", -- yellow
        ["@number"] = "#AE81FF", -- purple
        ["@boolean"] = "#AE81FF",
        ["@constant"] = "#AE81FF",
        ["@comment"] = "#88846F",
      }

      for group, spec in pairs(syntax) do
        vim.api.nvim_set_hl(0, group, type(spec) == "table" and spec or { fg = spec })
      end
    end,
  },
}
