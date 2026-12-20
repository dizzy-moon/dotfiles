return {
  "rmagatti/auto-session",
  dependencies = { "ibhagwan/fzf-lua" },
  ---@module "auto-session"
  ---@type AutoSession.Config
  opts = {
    enabled = false,
    auto_save = false,
    auto_restore = false,
    auto_create = false,
    session_lens = {
      picker = "fzf",
      mappings = {
        delete_session = { "i", "<c-x>" },
        alternate_session = { "i", "<c-s>" },
        copy_session = { "i", "<c-y>" },
      },
    },
  },
  keys = {
    {
      "<leader>usw",
      "<cmd>AutoSession save<cr>",
      "n",
      desc = "[W]rite session",
    },
    {
      "<leader>uss",
      "<cmd>AutoSession search<cr>",
      "n",
      desc = "[S]elect session",
    },
  },
}
