local function has_skim()
  if vim.fn.has("mac") == 0 then
    return false
  end
  for _, dir in ipairs({ "/Applications", vim.fn.expand("~/Applications") }) do
    if vim.fn.isdirectory(dir .. "/Skim.app") == 1 then
      return true
    end
  end
  return false
end

return {
  "lervag/vimtex",
  lazy = false, -- we don't want to lazy load VimTeX
  init = function()
    -- Skim on macOS when installed; otherwise VimTeX's "general" viewer opens the OS default.
    if has_skim() then
      vim.g.vimtex_view_method = "skim"
    end
    vim.g.vimtex_compiler_latexmk = {
      out_dir = "build",
    }
  end,
}
