return {
  "catgoose/nvim-colorizer.lua",
  event = "BufReadPre",
  opts = {
    filetypes = {
      "css",
      "javascript",
      "markdown",
      "tmux",
      html = { mode = "foreground" },
    },
  },
  keys = {
    { "<leader>uc", "<cmd>ColorizerToggle<cr>", "n", desc = "Toggle Colorizer" },
  },
}
