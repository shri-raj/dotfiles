local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- 1. Performance & Decorations
config.enable_wayland = false
config.window_decorations = "TITLE | RESIZE"
config.integrated_title_button_style = "Gnome"
config.integrated_title_button_alignment = "Right"
config.enable_tab_bar = true 
config.hide_tab_bar_if_only_one_tab = false
config.window_background_opacity = 0.97

-- 2. Theme (Kanagawa Waves)
config.color_scheme = 'Kanagawa (Gogh)'

-- 3. Font (JetBrains Mono Nerd Font)
config.font = wezterm.font('JetBrains Mono Nerd Font Mono')
config.font_size = 13.0

-- 4. Keybindings (Ghostty-style splits + Ctrl-D to close)
config.keys = {
  -- Split horizontal (Side by side)
  { 
    key = 'o',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },
  -- Split vertical (Top and bottom)
  {
    key = 'e',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
  },
  -- Close current pane (divide)
  {
    key = 'd',
    mods = 'CTRL',
    action = wezterm.action.CloseCurrentPane { confirm = false },
  },
}

return config
