--
--
require("config.lazy")

require("vim._core.ui2").enable({
  enable = true,
  msg = {
    targets = "cmd",
  },
})

vim.cmd([[ packadd nvim.difftool ]])
vim.cmd([[ packadd nvim.tohtml ]])

vim.filetype.add({
  pattern = {
    [".*/zsh/functions/.*"] = "zsh",
  },
})
