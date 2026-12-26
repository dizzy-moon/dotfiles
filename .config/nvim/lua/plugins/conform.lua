return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true })
      end,
      mode = "n",
      desc = "Format buffer",
    },
  },
  ---@module "conform"
  ---@type conform.setupOpts
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      c = { "clang-format" },
      cpp = { "clang-format" },
      python = { "ruff_format" },
      go = { "gofmt" },
      kotlin = { "ktlint" },
    },
    default_format_opts = {
      lsp_format = "fallback",
      timeout_ms = 5000,
    },
    format_on_save = {
      lsp_format = "fallback",
      timeout_ms = 5000,
    },
    formatters = {
      ktlint = {
        timeout_ms = 5000,
      },
    },
  },
}
