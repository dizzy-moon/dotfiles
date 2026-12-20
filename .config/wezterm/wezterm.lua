local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.color_scheme = "tokyonight"
config.font = wezterm.font("FiraCode Nerd Font")
config.font_size = 10
config.enable_tab_bar = false
config.window_padding = { left = 3, right = 3, top = 3, bottom = 3 }
config.window_background_opacity = 0.9

-- config.disable_default_key_bindings = true
local kb = require("keybindings")
config.keys = kb.keys
config.key_tables = kb.key_tables

return config
