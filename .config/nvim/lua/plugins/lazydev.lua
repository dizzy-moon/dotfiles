return {
  "folke/lazydev.nvim",
  ft = "lua",
  dependencies = { "DrKJeff16/wezterm-types" },
  opts = {
    library = {
      { "nvim-dap-ui" },
      { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      { path = "wezterm-types", mods = { "wezterm" } },
    },
  },
}
