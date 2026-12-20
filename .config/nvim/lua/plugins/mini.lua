return {
  "nvim-mini/mini.nvim",
  version = false,
  config = function()
    require("mini.move").setup({
      mappings = {
        left = "<C-S-Left>",
        right = "<C-S-Right>",
        down = "<C-S-Down>",
        up = "<C-S-Up>",
        line_left = "<C-S-Left>",
        line_right = "<C-S-Right>",
        line_down = "<C-S-Down>",
        line_up = "<C-S-Up>",
      },
    })
    require("mini.pairs").setup({
      modes = { insert = true, command = true, terminal = false },
      skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
      skip_ts = { "string" },
      skip_unbalanced = true,
      markdown = true,
    })
    require("mini.surround").setup({
      mappings = {
        add = "<leader>sa",
        delete = "<leader>sd",
        find = "<leader>sf",
        find_left = "<leader>sF",
        highlight = "<leader>sh",
        replace = "<leader>sr",

        suffix_last = "l",
        suffix_next = "n",
      },
      n_lines = 20,
    })
  end,
}
