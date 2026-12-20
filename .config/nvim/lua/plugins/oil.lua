return {
  "stevearc/oil.nvim",
  ---@module 'oil'
  ---@type oil.SetupOpts
  opts = {
    -- stylua: ignore start
    keymaps = {
      ["<Right>"] = { "actions.select", mode = "n", desc = "Open entry under cursor" },
      ["<Left>"] = { "actions.parent", mode = "n", desc = "Open entry's parent directory" },
      ["<C-v>"] = { "actions.select", opts = { vertical = true }, desc = "Open entry (split vertical)" },
      ["<C-s>"] = { "actions.select", opts = { horizontal = true }, desc = "Open entry (split horizontal)" },
      ["<C-t>"] = { "actions.select", opts = { tab = true }, desc = "Open entry in new tab" },
      ["<C-p>"] = { "actions.preview", desc = "Oil: Show preview" },
      ["<C-c>"] = { "actions.close", mode = "n", desc = "Oil: Close" },
      ["<C-l>"] = { "actions.refresh", desc = "Oil: Refresh view" },
      ["g?"] = { "actions.show_help", mode = "n", desc = "Oil: show help" },
      ["gs"] = { "actions.change_sort", mode = "n", desc = "Oil: Change sort order" },
      ["g."] = { "actions.toggle_hidden", mode = "n", desc = "Oil: Toggle hidden files" },
      ["gx"] = { "actions.open_external", desc = "Oil: Open in external application" },
      ["`"] = { "actions.cd", mode = "n", desc = "Nav: Make current directory the cwd" },
      ["_"] = { "actions.open_cwd", mode = "n", desc = "Nav: Go to cwd" },
      ["~"] = { callback = function() require("oil").open("~") end, mode = "n", desc = "Nav: Go to home directory", },
    },
    -- stylua: ignore end
    use_default_keymaps = false,
    skip_confirm_for_simple_edits = true,
    view_options = {
      show_hidden = true,
    },
    win_options = {
      signcolumn = "yes:2",
    },
  },
  dependencies = {
    { "nvim-tree/nvim-web-devicons", opts = {} },
  },
  lazy = false,
  keys = {
    { "<leader>o", "<CMD>Oil --float<CR>", "n", desc = "Open Oil" },
  },
}
