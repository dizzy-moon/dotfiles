vim.g.have_nerd_font = true
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.autoindent = true
vim.opt.background = "dark"
vim.opt.backspace = { "indent", "eol", "start" }
vim.opt.breakindent = true
vim.opt.clipboard:append({ "unnamed", "unnamedplus" })
vim.opt.confirm = false
vim.opt.cursorline = true
vim.opt.dictionary = { "/usr/share/dict/british-english-insane" }
vim.opt.display = "truncate"
vim.opt.encoding = "utf-8"
vim.opt.expandtab = true
vim.opt.foldlevelstart = 99
vim.opt.foldmethod = "indent"
vim.opt.grepprg = "grep -E -n -H $*"
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.inccommand = "nosplit"
vim.opt.incsearch = true
vim.opt.laststatus = 3
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.opt.list = true
vim.opt.messagesopt:append("maxheight:50")
vim.opt.mousemodel = "popup"
vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.scrolloff = 7
vim.opt.sessionoptions:append({ "winpos", "localoptions" })
vim.opt.shiftwidth = 4
vim.opt.showcmd = true
vim.opt.showmatch = true
vim.opt.showmode = false
vim.opt.showtabline = 2
vim.opt.signcolumn = "yes"
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.smarttab = true
vim.opt.softtabstop = 4
vim.opt.spell = false
vim.opt.spelllang = "en_gb"
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.tabstop = 4
vim.opt.termguicolors = true
vim.opt.timeoutlen = 300
vim.opt.undofile = true
vim.opt.updatetime = 50
vim.opt.wildmenu = true
vim.opt.wildoptions = "pum"
vim.opt.winborder = "rounded"
vim.opt.wrap = false
vim.opt.wrapscan = false

vim.cmd([[ set wildcharm=<C-Z> ]])
vim.cmd([[ cnoremap <expr> <up> wildmenumode() ? "\<left>" : "\<up>" ]])
vim.cmd([[ cnoremap <expr> <down> wildmenumode() ? "\<right>" : "\<down>" ]])
vim.cmd([[ cnoremap <expr> <left> wildmenumode() ? "\<up>" : "\<left>" ]])
vim.cmd([[ cnoremap <expr> <right> wildmenumode() ? " \<bs>\<C-Z>" : "\<right>" ]])

if vim.g.neovide then
  vim.g.neovide_confirm_quit = true
  vim.g.neovide_cursor_animate_command_line = false
  vim.g.neovide_cursor_animate_in_insert_mode = false
  vim.g.neovide_cursor_animation_length = 0
  vim.g.neovide_cursor_antialiasing = false
  vim.g.neovide_cursor_short_animation_length = 0
  vim.g.neovide_cursor_trail_size = 0
  vim.g.neovide_cursor_unfocused_outline_width = 0.125
  vim.g.neovide_detach_on_quit = "always_quit"
  vim.g.neovide_fullscreen = false
  vim.g.neovide_hide_mouse_when_typing = true
  vim.g.neovide_opacity = 0.90
  vim.g.neovide_padding_bottom = 5
  vim.g.neovide_padding_left = 5
  vim.g.neovide_padding_right = 5
  vim.g.neovide_padding_top = 5
  vim.g.neovide_refresh_rate = 60
  vim.g.neovide_refresh_rate_idle = 5
  vim.g.neovide_remember_window_size = true
  vim.g.neovide_theme = "auto"
  vim.opt.guifont = "Hack Nerd Font:h10"
end
