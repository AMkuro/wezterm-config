local wezterm = require("wezterm")
local act = wezterm.action

local M = {}

M.apply_to_config = function(config)
  config.leader = {
    key = "g",
    mods = "ALT",
    timeout_milliseconds = 2000,
  }

  config.keys = {
    { key = "p", mods = "CTRL|SHIFT", action = act.ActivateCommandPalette },
    { key = "Enter", mods = "LEADER", action = act.TogglePaneZoomState },
    { key = "-", mods = "LEADER", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
    { key = "\\", mods = "LEADER", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
    { key = "z", mods = "LEADER", action = act.TogglePaneZoomState },
    { key = "c", mods = "LEADER", action = act.SpawnTab("CurrentPaneDomain") },
    { key = "t", mods = "LEADER", action = act.SpawnTab("CurrentPaneDomain") },
    { key = "h", mods = "LEADER", action = act.ActivatePaneDirection("Left") },
    { key = "j", mods = "LEADER", action = act.ActivatePaneDirection("Down") },
    { key = "k", mods = "LEADER", action = act.ActivatePaneDirection("Up") },
    { key = "l", mods = "LEADER", action = act.ActivatePaneDirection("Right") },
    { key = "LeftArrow", mods = "LEADER|SHIFT", action = act.AdjustPaneSize({ "Left", 5 }) },
    { key = "DownArrow", mods = "LEADER|SHIFT", action = act.AdjustPaneSize({ "Down", 5 }) },
    { key = "UpArrow", mods = "LEADER|SHIFT", action = act.AdjustPaneSize({ "Up", 5 }) },
    { key = "RightArrow", mods = "LEADER|SHIFT", action = act.AdjustPaneSize({ "Right", 5 }) },
    { key = "s", mods = "LEADER", action = act.PaneSelect },
    { key = "p", mods = "LEADER", action = act.ActivateTabRelative(-1) },
    { key = "n", mods = "LEADER", action = act.ActivateTabRelative(1) },
    { key = "1", mods = "LEADER", action = act.ActivateTab(0) },
    { key = "2", mods = "LEADER", action = act.ActivateTab(1) },
    { key = "3", mods = "LEADER", action = act.ActivateTab(2) },
    { key = "4", mods = "LEADER", action = act.ActivateTab(3) },
    { key = "5", mods = "LEADER", action = act.ActivateTab(4) },
    { key = "6", mods = "LEADER", action = act.ActivateTab(5) },
    { key = "7", mods = "LEADER", action = act.ActivateTab(6) },
    { key = "8", mods = "LEADER", action = act.ActivateTab(7) },
    { key = "9", mods = "LEADER", action = act.ActivateTab(8) },
    { key = "0", mods = "LEADER", action = act.ActivateTab(9) },
    { key = "&", mods = "LEADER|SHIFT", action = act.CloseCurrentTab({ confirm = true }) },
    { key = "d", mods = "LEADER", action = act.CloseCurrentPane({ confirm = true }) },
    { key = "f", mods = "CTRL|SHIFT", action = act.Search({ CaseInSensitiveString = "" }) },
    { key = "m", mods = "LEADER", action = act.TogglePaneZoomState },
    {
      key = ",",
      mods = "LEADER",
      action = act.PromptInputLine({
        description = wezterm.format({
          { Attribute = { Intensity = "Bold" } },
          { Foreground = { AnsiColor = "Fuchsia" } },
          { Text = "Enter new name for tab" },
        }),
        action = wezterm.action_callback(function(window, _, line)
          if line then
            window:active_tab():set_title(line)
          end
        end),
      }),
    },
    { key = "Space", mods = "LEADER", action = act.ShowLauncher },
    { key = "r", mods = "LEADER", action = act.ActivateKeyTable({ name = "resize_pane", one_shot = false }) },
    { key = "r", mods = "LEADER|SHIFT", action = act.ReloadConfiguration },
    { key = "o", mods = "CTRL|SHIFT", action = act.QuickSelect },
    { key = "t", mods = "CTRL|SHIFT", action = act.SpawnTab("CurrentPaneDomain") },
    { key = "[", mods = "CTRL|SHIFT", action = act.ActivateTabRelative(-1) },
    { key = "]", mods = "CTRL|SHIFT", action = act.ActivateTabRelative(1) },
    { key = "H", mods = "ALT|SHIFT", action = act.MoveTabRelative(-1) },
    { key = "L", mods = "ALT|SHIFT", action = act.MoveTabRelative(1) },
    { key = "Tab", mods = "CTRL", action = act.ActivateTabRelative(1) },
    { key = "Tab", mods = "CTRL|SHIFT", action = act.ActivateTabRelative(-1) },
    { key = "p", mods = "CTRL", action = act.SendKey({ key = "UpArrow" }) },
    { key = "n", mods = "CTRL", action = act.SendKey({ key = "DownArrow" }) },
    { key = "R", mods = "CTRL", action = act.ActivateKeyTable({ name = "resize_font", one_shot = false }) },
    { key = "j", mods = "CTRL|SHIFT", action = act.EmitEvent("toggle-opacity") },
    { key = "T", mods = "CTRL|SHIFT|ALT", action = act.EmitEvent("toggle-color-scheme") },
    {
      key = "N",
      mods = "CTRL|SHIFT|ALT",
      action = wezterm.action_callback(function(_, pane)
        pane:move_to_new_window()
      end),
    },
    { key = "9", mods = "CTRL", action = act.ActivateTabRelative(-1) },
    { key = "0", mods = "CTRL", action = act.ActivateTabRelative(1) },
  }
end

return M
