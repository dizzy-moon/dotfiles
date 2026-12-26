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

vim.api.nvim_create_autocmd("BufReadCmd", {
  pattern = "jar://*",
  callback = function(args)
    local uri = args.match
    local jar_path, entry = uri:match("^jar://(.-)!/(.+)$")
    if not jar_path or not entry then
      return
    end

    local lines, ft
    if entry:match("%.class$") then
      local class_name = entry:gsub("%.class$", ""):gsub("/", ".")
      lines = vim.fn.systemlist({ "javap", "-p", "-cp", jar_path, class_name })
      ft = "java"
    else
      lines = vim.fn.systemlist({ "unzip", "-p", jar_path, entry })
      ft = entry:match("%.kt$") and "kotlin" or (entry:match("%.java$") and "java" or "text")
    end

    vim.bo[args.buf].buftype = "nofile"
    vim.bo[args.buf].swapfile = false
    vim.bo[args.buf].modifiable = true
    vim.api.nvim_buf_set_lines(args.buf, 0, -1, false, lines)
    vim.bo[args.buf].modifiable = false
    vim.bo[args.buf].filetype = ft
  end,
})
