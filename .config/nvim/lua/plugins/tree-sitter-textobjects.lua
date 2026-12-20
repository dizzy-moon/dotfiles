return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
  },
  init = function()
    vim.g.no_plugin_maps = true
  end,
  config = function()
    require("nvim-treesitter-textobjects").setup({
      select = {
        lookahead = true,
        selection_modes = {
          ["@parameter.outer"] = "v",
          ["@function.outer"] = "V",
          ["@class.outer"] = "<c-v>",
        },
        include_surrounding_whitespace = false,
      },
    })
    local ttos = require("nvim-treesitter-textobjects.select")
    vim.keymap.set({ "x", "o" }, "af", function()
      ttos.select_textobject("@function.outer", "textobjects")
    end, { desc = "outer function" })
    vim.keymap.set({ "x", "o" }, "if", function()
      ttos.select_textobject("@function.inner", "textobjects")
    end, { desc = "inner function" })
    vim.keymap.set({ "x", "o" }, "ac", function()
      ttos.select_textobject("@class.outer", "textobjects")
    end, { desc = "outer class" })
    vim.keymap.set({ "x", "o" }, "ic", function()
      ttos.select_textobject("@class.inner", "textobjects")
    end, { desc = "inner class" })
    vim.keymap.set({ "x", "o" }, "as", function()
      ttos.select_textobject("@local.scope", "locals")
    end, { desc = "language scope" })
  end,
}
