return {
  "folke/snacks.nvim",
  lazy = false,
  ---@module 'snacks'
  ---@type snacks.Config
  opts = {
    input = {},
    indent = {
      indent = {
        only_current = true,
      },
      animate = {
        enabled = false,
      },
      chunk = {
        enabled = true,
        only_current = true,
      },
    },
    notifier = {
      timeout = 2000,
    },
    dashboard = {
      preset = {
        keys = {
          { icon = " ", key = "f", desc = "Find File", action = "<leader>ff" },
          { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = " ", key = "g", desc = "Find Text", action = "<leader>fg" },
          { icon = " ", key = "r", desc = "Recent Files", action = "<leader>fo" },
          { icon = " ", key = "c", desc = "Config", action = "<leader>fc" },
          { icon = " ", key = "s", desc = "Pick Session", action = "<leader>uss" },
          { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
          { icon = "󰒲 ", key = "m", desc = "Mason", action = ":Mason" },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
      },
    },
    scope = {},
  },
  keys = {
    {
      "<leader>uh",
      function()
        Snacks.notifier.show_history({})
      end,
      "n",
      desc = "Notifier history",
    },
    {
      "<leader>ud",
      function()
        Snacks.dashboard.open()
      end,
      "n",
      desc = "Open Dashboard",
    },
  },
}
