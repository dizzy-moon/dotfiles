vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Temporary highlight when yanking text",
  group = vim.api.nvim_create_augroup("dzm-highlight-yank", { clear = true }),
  callback = function()
    vim.hl.hl_op({ higroup = "IncSearch", timeout = 250 })
  end,
})

vim.api.nvim_create_autocmd("TextPutPost", {
  desc = "Temporary highlight when putting text",
  group = vim.api.nvim_create_augroup("dzm-highlight-put", { clear = true }),
  callback = function()
    vim.hl.hl_op({ higroup = "IncSearch", timeout = 250 })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "change comment character for asm files to #",
  pattern = "asm",
  group = vim.api.nvim_create_augroup("dzm-asm-config", { clear = true }),
  callback = function()
    vim.bo.commentstring = "# %s"
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "enable spell checking for markdown files",
  group = vim.api.nvim_create_augroup("dzm-spell-buffer", { clear = true }),
  pattern = { "markdown" },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = "en"
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "man",
  callback = function()
    vim.keymap.set("n", "q", "<cmd>q<cr>", { buffer = true, silent = true })
  end,
})
