return {
  "nanozuki/tabby.nvim",
  dependencies = "nvim-tree/nvim-web-devicons",
  lazy = false,
  config = function()
    local theme = {
      fill = "TabLineFill",
      head = "TabLine",
      current_tab = "TabLineSel",
      tab = "TabLine",
      win = "TabLine",
      tail = "TabLine",
    }
    require("tabby").setup({
      line = function(line)
        return {
          {
            { "  ", hl = { fg = "#7aa2f7", bg = "#1a1b26" } },
            line.sep("", theme.head, theme.fill),
          },
          line.tabs().foreach(function(tab)
            local hl = tab.is_current() and theme.current_tab or theme.tab

            local name = tab.name()
            local index = string.find(name, "%[%d")
            local tab_name = index and string.sub(name, 1, index - 1) or name

            local modified = false
            local win_ids = require("tabby.module.api").get_tab_wins(tab.id)
            for _, win_id in ipairs(win_ids) do
              if pcall(vim.api.nvim_win_get_buf, win_id) then
                local bufid = vim.api.nvim_win_get_buf(win_id)
                if vim.api.nvim_get_option_value("modified", { buf = bufid }) then
                  modified = true
                  break
                end
              end
            end

            return {
              line.sep("", hl, theme.fill),
              tab.number(),
              tab_name,
              modified and "",
              tab.close_btn("󱎘"),
              line.sep("", hl, theme.fill),
              hl = hl,
              margin = " ",
            }
          end),
          line.spacer(),
          {
            line.sep("", theme.tail, theme.fill),
            { "  ", hl = theme.tail },
          },
          hl = theme.fill,
        }
      end,
    })
  end,
  keys = {
    { "<leader><tab><tab>", "<cmd>:tabnew<cr>", "n", desc = "New tab" },
    { "<leader><tab>c", "<cmd>:tabclose<cr>", "n", desc = "Close tab" },
    { "<leader><tab>o", "<cmd>:tabonly<cr>", "n", desc = "Tab only" },
    { "<leader><tab>n", "<cmd>:tabn<cr>", "n", desc = "Next tab" },
    { "<leader><tab>p", "<cmd>:tabp<cr>", "n", desc = "Prev tab" },
    { "<leader><tab>h", "<cmd>:-tabmove<cr>", "n", desc = "Tab left" },
    { "<leader><tab>l", "<cmd>:+tabmove<cr>", "n", desc = "Tab Right" },
  },
}
