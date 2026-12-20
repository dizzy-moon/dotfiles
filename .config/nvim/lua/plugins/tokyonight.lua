return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("tokyonight").setup({
      style = "night",
      transparent = not vim.g.neovide,
      styles = {
        sidebars = not vim.g.neovide and "transparent" or "normal",
        floats = not vim.g.neovide and "transparent" or "normal",
      },
    })

    vim.cmd.colorscheme("tokyonight")
    vim.cmd([[ highlight WinSeparator guifg=#394b70 ]])
  end,
}
