local wezterm = require("wezterm")
local act = wezterm.action

local M = {}

M.apply_to_config = function(config)
  config.key_tables = {
    resize_pane = {
      { key = "h", action = act.AdjustPaneSize({ "Left", 1 }) },
      { key = "j", action = act.AdjustPaneSize({ "Down", 1 }) },
      { key = "k", action = act.AdjustPaneSize({ "Up", 1 }) },
      { key = "l", action = act.AdjustPaneSize({ "Right", 1 }) },
      { key = "LeftArrow", action = act.AdjustPaneSize({ "Left", 1 }) },
      { key = "DownArrow", action = act.AdjustPaneSize({ "Down", 1 }) },
      { key = "UpArrow", action = act.AdjustPaneSize({ "Up", 1 }) },
      { key = "RightArrow", action = act.AdjustPaneSize({ "Right", 1 }) },
      { key = "q", action = "PopKeyTable" },
      { key = "Escape", action = "PopKeyTable" },
    },
    resize_font = {
      { key = "h", action = act.DecreaseFontSize },
      { key = "j", action = act.IncreaseFontSize },
      { key = "k", action = act.ResetFontSize },
      { key = "q", action = "PopKeyTable" },
      { key = "Escape", action = "PopKeyTable" },
    },
  }
end

return M
