local filetypes = {
  "bash",
  "lua",
  "vim",
  "vimdoc",
  "desktop",
  "diff",
  "make",
  "c",
  "cpp",
  "cmake",
  "go",
  "rust",
  "python",
  "asm",
  "markdown",
  "kotlin",
}

return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  lazy = false,
  config = function()
    local ts = require("nvim-treesitter")
    ts.install(filetypes)

    vim.api.nvim_create_autocmd("FileType", {
      pattern = filetypes,
      group = vim.api.nvim_create_augroup("dzm-treesitter-config", { clear = true }),
      callback = function()
        vim.treesitter.start()
        vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.wo[0][0].foldmethod = "expr"
        -- vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
