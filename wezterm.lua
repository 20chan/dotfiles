local wezterm = require 'wezterm'

local config = wezterm.config_builder()

config.initial_cols = 120
config.initial_rows = 28

config.font_size = 12
config.font = wezterm.font 'Maple Mono NR KR'

config.enable_wayland = false

config.audible_bell = "Disabled"

local dark = {
  foreground = "#d9d0c7",
  background = "#272420",
  cursor_bg = "#9f9891",
  cursor_fg = "#d9d0c7",
  cursor_border = "#d9d0c7",

  selection_fg = "#9f9891",
  selection_bg = "#48443d",

  scrollbar_thumb = "#3e4451",
  split = "#3e4451",

  ansi = {
    "#272420",
    "#ef9fa1",
    "#85ce85",
    "#c2bd62",
    "#adbddf",
    "#b6a5d1",
    "#82c8c7",
    "#d9d0c7",
  },
  brights = {
    '#48443d',
    '#a93e41',
    '#247424',
    '#6F6C1B',
    '#3B6399',
    '#654988',
    '#306A69',
    '#9f9891',
  },
}

-- pimux's light theme (~/repo/pimux/packages/design/src/styles.css). As in the dark one, black is the
-- background and white the text, so programs made for dark terminals stay readable
local light = {
  foreground = "#232320",
  background = "#e7e2db",
  cursor_bg = "#837d73",
  cursor_fg = "#e7e2db",
  cursor_border = "#837d73",

  selection_fg = "#232320",
  selection_bg = "#cec6ba",

  scrollbar_thumb = "#cec6ba",
  split = "#cec6ba",

  ansi = {
    "#e7e2db",
    "#ab413e",
    "#1b7427",
    "#7f6109",
    "#2d64b5",
    "#895284",
    "#0b7071",
    "#232320",
  },
  -- pimux's bright colors are too pale to read here, and WezTerm uses these for bold text
  brights = {
    "#837d73",
    "#ab413e",
    "#1b7427",
    "#7f6109",
    "#2d64b5",
    "#895284",
    "#0b7071",
    "#837d73",
  },

  tab_bar = {
    active_tab = { bg_color = "#e7e2db", fg_color = "#232320" },
    inactive_tab = { bg_color = "#cec6ba", fg_color = "#837d73" },
    inactive_tab_hover = { bg_color = "#dbd7d0", fg_color = "#232320" },
    new_tab = { bg_color = "#cec6ba", fg_color = "#837d73" },
    new_tab_hover = { bg_color = "#dbd7d0", fg_color = "#232320" },
  },
}

-- Follows the system (~/.config/theme/toggle); WezTerm reloads this file when that changes
if wezterm.gui and wezterm.gui.get_appearance():find "Light" then
  config.colors = light
  config.window_frame = { active_titlebar_bg = "#cec6ba", inactive_titlebar_bg = "#cec6ba" }
else
  config.colors = dark
end

return config
