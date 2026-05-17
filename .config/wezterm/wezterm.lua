local wezterm = require("wezterm")

local layout = require("./wezterm/layout")
local keys = require("./wezterm/keys")
local hotkey = require("./wezterm/hotkey")
local linux = require("./wezterm/linux")
local colorscheme = require("./wezterm/colorscheme")

local default_theme = require("./wezterm/default_theme")
local alternate_theme = require("./wezterm/user/theme")

local config = wezterm.config_builder()

-- Prefer IBM Plex Mono when available and fall back to shared alternatives.
config.font = wezterm.font_with_fallback({
  { family = "IBM Plex Mono", weight = "Medium" },
  "0xProto Nerd Font",
  "AnonymicePro Nerd Font",
  "Noto Sans CJK JP",
  "Droid Sans Fallback",
  "Noto Color Emoji",
})
config.font_size = 12.0
config.front_end = "OpenGL"
config.enable_wayland = true
config.default_cursor_style = "BlinkingBar"
config.animation_fps = 60
config.enable_scroll_bar = false
config.use_fancy_tab_bar = true
config.window_decorations = "TITLE|RESIZE"
config.window_close_confirmation = "NeverPrompt"
config.audible_bell = "Disabled"
config.scrollback_lines = 10000
config.enable_kitty_keyboard = false
config.use_ime = true
config.xim_im_name = "fcitx"
config.color_scheme = default_theme
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true
config.show_new_tab_button_in_tab_bar = false

if wezterm.gui then
  config.window_padding = {
    left = "0.75cell",
    right = "0.75cell",
    top = "0.25cell",
    bottom = "0.5cell",
  }
  config.window_background_opacity = 0.95
end

layout.apply_to_config(config)
hotkey.apply_to_config(config)
keys.apply_to_config(config)
linux.apply_to_config(config)
colorscheme.apply_to_config(config)

wezterm.on("toggle-opacity", function(window)
  local overrides = window:get_config_overrides() or {}
  if overrides.window_background_opacity == 1.0 then
    overrides.window_background_opacity = 0.95
  else
    overrides.window_background_opacity = 1.0
  end
  window:set_config_overrides(overrides)
end)

wezterm.on("toggle-color-scheme", function(window)
  local current = window:effective_config().color_scheme
  local overrides = window:get_config_overrides() or {}
  if current == default_theme then
    overrides.color_scheme = alternate_theme
  else
    overrides.color_scheme = default_theme
  end
  window:set_config_overrides(overrides)
end)

return config
