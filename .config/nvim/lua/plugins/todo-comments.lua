return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  lazy = false,
  opts = {},
  keys = {
    {
      "]t",
      function()
        require("todo-comments").jump_next()
      end,
      "n",
      desc = "Next todo",
    },
    {
      "[t",
      function()
        require("todo-comments").jump_prev()
      end,
      "n",
      desc = "Prev todo",
    },
    {
      "<leader>ct",
      "<cmd>:TodoQuickFix<cr>",
      "n",
      desc = "Todo QuickFix",
    },
  },
}
