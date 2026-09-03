-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices.

-- For example, changing the initial geometry for new windows:
config.initial_cols = 120
config.initial_rows = 28

config.use_fancy_tab_bar = false

-- or, changing the font size and color scheme.
config.font_size = 12
config.color_scheme = "Dracula (Official)"
config.font = wezterm.font("JetBrainsMono Nerd Font Mono", { weight = "Regular", stretch = "Normal", style = "Normal" })
config.show_tab_index_in_tab_bar = false

-- Finally, return the configuration to wezterm:
return config
