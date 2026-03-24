-- Pull in the wezterm API
local wezterm = require("wezterm")
local wez = wezterm 

-- This will hold the configuration.
local config = wezterm.config_builder()

-- Window Geometry (Increased to a more usable size)
config.initial_cols = 80
config.initial_rows = 20

-- Font and Theme

config.font_size = 15

config.color_scheme = 'Catppuccin Mocha'

config.inactive_pane_hsb = {
  saturation = 0.9,
  brightness = 0.8,
}

config.window_decorations = "NONE | RESIZE"

config.enable_tab_bar = true

config.window_background_opacity = 1.0

-- config.win32_system_backdrop = 'Acrylic'

-- Shell Configuration
config.default_prog = { 'C:\\Program Files\\PowerShell\\7\\pwsh.exe' }

-- Plugins ____________

local bar = wezterm.plugin.require("https://github.com/adriankarlen/bar.wezterm")
bar.apply_to_config(
  config,
  {
    position = "top",
    max_width = 30,
    padding = {
      left = 1,
      right = 1,
      tabs = {
        left = 0,
        right = 1,
      },
    },
    separator = {
      space = 1,
      left_icon = "",
      right_icon = "",
      field_icon = "",
    },
    modules = {
      tabs = {
        active_tab_fg = 4,
        inactive_tab_fg = 6,
        new_tab_fg = 2,
        tab_title = "|"
      },
      workspace = {
        enabled = true,
        icon = wez.nerdfonts.cod_window,
        color = 8,
      },
      leader = {
        enabled = true,
        icon = wez.nerdfonts.oct_rocket,
        color = 2,
      },
      zoom = {
        enabled = false,
        icon = wez.nerdfonts.md_fullscreen,
        color = 4,
      },
      pane = {
        enabled = true,
        icon = wez.nerdfonts.cod_multiple_windows,
        color = 7,
      },
      username = {
        enabled = false,
        icon = wez.nerdfonts.fa_user,
        color = 6,
      },
      hostname = {
        enabled = false,
        icon = wez.nerdfonts.cod_server,
        color = 8,
      },
      clock = {
        enabled = false,
        icon = wez.nerdfonts.md_calendar_clock,
        format = "%H:%M",
        color = 5,
      },
      cwd = {
        enabled = true,
        icon = wez.nerdfonts.oct_file_directory,
        color = 7,
      },
      spotify = {
        enabled = false,
        icon = wez.nerdfonts.fa_spotify,
        color = 3,
        max_width = 64,
        throttle = 15,
      },
    }, 
  }
)

-- Finally, return the configuration to wezterm:
return config