return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {
    anti_conceal = { enabled = false },
    completions = {
      blink = { enabled = true },
      lsp = { enabled = true },
    },
    pipe_table = { preset = "heavy", alignment_indicator = "┅" },
  },
  ft = { "markdown" },
  -- stylua: ignore start
  keys = {
    { "<leader>um", function() require("render-markdown").buf_toggle() end, "n", desc = "Toggle render-markdown", },
  },
  -- stylua: ignore end
}
