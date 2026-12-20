return {
  "saghen/blink.cmp",
  dependencies = {
    "rafamadriz/friendly-snippets",
    "moyiz/blink-emoji.nvim",
  },
  version = "1.*",
  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = {
      preset = "enter",
      ["<C-Up>"] = { "scroll_documentation_up", "fallback" },
      ["<C-Down>"] = { "scroll_documentation_down", "fallback" },
      ["<Esc>"] = { "hide", "fallback" },
    },
    appearance = {
      nerd_font_variant = "mono",
    },
    cmdline = {
      keymap = { preset = "inherit" },
      completion = { menu = { auto_show = false } },
    },
    completion = {
      list = {
        selection = { preselect = true, auto_insert = false },
      },
      menu = {
        auto_show = true,
        border = "rounded",
      },
      documentation = {
        auto_show = true,
      },
      ghost_text = {
        enabled = false,
      },
    },
    sources = {
      default = { "lazydev", "lsp", "path", "snippets", "omni", "buffer", "emoji" },
      providers = {
        emoji = {
          module = "blink-emoji",
          name = "Emoji",
          score_offset = 15, -- Tune by preference
          opts = {
            insert = true, -- Insert emoji (default) or complete its name
            ---@type string|table|fun():table
            trigger = function()
              return { ":" }
            end,
          },
          should_show_items = function()
            return vim.tbl_contains({ "gitcommit", "markdown" }, vim.o.filetype)
          end,
        },
        lazydev = {
          name = "LazyDev",
          module = "lazydev.integrations.blink",
          -- make lazydev completions top priority (see `:h blink.cmp`)
          score_offset = 100,
        },
      },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },
    signature = { enabled = true },
  },
  opts_extend = { "sources.default" },
}
