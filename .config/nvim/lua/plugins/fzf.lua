return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {},
  config = function()
    local fzflua = require("fzf-lua")
    fzflua.setup({
      files = {
        cmd = "rg --files",
        rg_opts = [[--color=never --hidden --follow]],
        toggle_ignore_flag = "--no-ignore", -- flag toggled in `actions.toggle_ignore`
        toggle_hidden_flag = "--hidden", -- flag toggled in `actions.toggle_hidden`
        toggle_follow_flag = "-L", -- flag toggled in `actions.toggle_follow`
        hidden = true, -- Alt-h to toggle
        follow = true, -- Alt-f to toggle
        no_ignore = false, -- Alt-i to toggle
      },
      grep = {
        RIPGREP_CONFIG_PATH = vim.env.RIPGREP_CONFIG_PATH,
      },
    })
    fzflua.register_ui_select()
  end,
  -- stylua: ignore start
  keys = {
    -- grX keybindings in lsp.lua
    { "<leader>ff",       function() require("fzf-lua").files() end, "n", desc = "Files", },
    { "<leader>fg",       function() require("fzf-lua").live_grep() end, "n", desc = "Grep", },
    { "<leader>fc",       function() require("fzf-lua").files({ cwd = vim.fn.stdpath("config") }) end, "n", desc = "Config", },
    { "<leader><leader>", function() require("fzf-lua").buffers() end, "n", desc = "Buffers", },
    { "<leader>fb",       function() require("fzf-lua").builtin() end, "n", desc = "Builtin Commands", },
    { "<leader>fh",       function() require("fzf-lua").helptags() end, "n", desc = "Help", },
    { "<leader>fm",       function() require("fzf-lua").manpages() end, "n", desc = "Manpages", },
    { "<leader>fn",       function() require("fzf-lua").files({ cwd = vim.fn.stdpath("config") .. "/notes" }) end, "n", desc = "Notes", },
    { "<leader>fw",       function() require("fzf-lua").grep_cword() end, "n", desc = "Current Word", },
    { "<leader>fW",       function() require("fzf-lua").grep_cWORD() end, "n", desc = "Current WORD", },
    { "<leader>fr",       function() require("fzf-lua").resume() end, "n", desc = "Resume Find", },
    { "<leader>fo",       function() require("fzf-lua").oldfiles() end, "n", desc = "Previous files", },
    { "<leader>f/",       function() require("fzf-lua").lgrep_curbuf() end, "n", desc = "Live grep buffer", },
    { "<leader>up",       function() require("fzf-lua").spellcheck() end, "n", desc = "Spell check", },
    { "<leader>uu",       function() require("fzf-lua").undotree() end, "n", desc = "Undo tree", },
    { "<leader>uq",       function() require("fzf-lua").quickfix() end, "n", desc = "Quickfix", },
    { "<leader>ul",       function() require("fzf-lua").lines() end, "n", desc = "Buffers lines", },
    { "<leader>gf",       function() require("fzf-lua").git_files() end, "n", desc = "Git ls-files", },
    { "<leader>gd",       function() require("fzf-lua").git_diff() end, "n", desc = "Git diff", },
    { "<leader>gh",       function() require("fzf-lua").git_hunks() end, "n", desc = "Git hunks", },
    { "<leader>gr",       function() require("fzf-lua").git_reflog() end, "n", desc = "Git reflog", },
    { "<leader>gc",       function() require("fzf-lua").git_commits() end, "n", desc = "Git commits", },
    { "<leader>gs",       function() require("fzf-lua").git_stash() end, "n", desc = "Git stash", },
  },
  -- stylua: ignore end
}
