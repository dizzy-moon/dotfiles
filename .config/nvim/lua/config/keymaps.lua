
--stylua: ignore start

vim.keymap.set("n", "<esc>",      "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })
vim.keymap.set("n", "<leader>ew", "<cmd>edit ~/.config/wezterm/wezterm.lua<cr>", { desc = "Edit wezterm" })
vim.keymap.set("n", "<leader>ev", "<cmd>edit ~/.config/neovide/config.toml<cr>", { desc = "Edit neovide" })
vim.keymap.set("n", "<leader>et", "<cmd>edit ~/.config/tmux/tmux.conf<cr>", { desc = "Edit tmux" })
vim.keymap.set("n", "<leader>eg", "<cmd>edit ~/.config/git/config<cr>", { desc = "Edit git" })
vim.keymap.set("n", "<leader>eh", "<cmd>edit + $ZDOTDIR/zsh_history<cr>", { desc = "Edit zsh history" })
vim.keymap.set("n", "<leader>ez", "<cmd>edit $ZDOTDIR/.zshrc<cr>", { desc = "Edit .zshrc" })
vim.keymap.set("n", "<leader>ee", "<cmd>edit $ZDOTDIR/.zshenv<cr>", { desc = "Edit .zshenv" })
vim.keymap.set("n", "<leader>ep", "<cmd>edit + ~/.config/nvim/notes/os-install/packages-pacman.txt<cr>", { desc = "Edit packages" })
vim.keymap.set("n", "<leader>en", "<cmd>edit ~/.config/nvim/notes/notes.md<cr>", { desc = "Edit notes" })
vim.keymap.set("n", "<leader>ei", "<cmd>edit ~/.config/niri/config.kdl<cr>", { desc = "Edit niri" })

vim.keymap.set("n", "<leader>cx", "<cmd>luafile %<cr>", { desc = "E[x]ecute lua" })
vim.keymap.set("v", "<leader>cx", ":lua<cr>", { desc = "E[x]ecute lua" })
vim.keymap.set("n", "<leader>cb", "<cmd>make<cr>", { desc = "Run make in cwd" })

vim.keymap.set("t", "<esc><esc>", "<C-\\><C-n>", { desc = "Terminal to Normal mode" })

vim.keymap.set("n", "<C-A-Up>", "van", { remap = true, desc = "Select a Node" })
vim.keymap.set("x", "<C-A-Up>", "an", { remap = true, desc = "Incremental selection" })
vim.keymap.set("x", "<C-A-Down>", "in", { remap = true, desc = "Decremental selection" })

vim.keymap.set("n", "n", "nzzzv", {desc = "Find next"})
vim.keymap.set("n", "N", "Nzzzv", {desc = "Find previous"})

vim.keymap.set("v", "<", "<gv", {desc = "Indent left"})
vim.keymap.set("v", ">", ">gv", {desc = "Indent Right"})

vim.keymap.set("n", "<leader>cl", function()
  vim.cmd("write")
  local root = vim.fs.root(0, "main.lua") or vim.fn.getcwd()
  vim.system({ "love", root }, { detach = true })
end, { desc = "Run LÖVE project" })

--stylua: ignore end
