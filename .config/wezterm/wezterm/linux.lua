local wezterm = require("wezterm")

local M = {}

M.apply_to_config = function(config)
  if not wezterm.target_triple:find("linux") then
    return
  end

  local shell = os.getenv("SHELL") or "/usr/bin/zsh"
  config.default_prog = { shell, "-l" }
end

return M
