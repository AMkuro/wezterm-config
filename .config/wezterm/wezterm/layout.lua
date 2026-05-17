local M = {}

M.apply_to_config = function(config)
  config.enable_tab_bar = true
  config.tab_max_width = 300
  config.window_frame = {
    font_size = 13.0,
    active_titlebar_bg = "#090909",
  }

  config.colors = {
    tab_bar = {
      inactive_tab_edge = "#575757",
      background = "#000000",
      active_tab = {
        bg_color = "#C4C4C4",
        fg_color = "#333333",
      },
      inactive_tab = {
        bg_color = "#3A3A3A",
        fg_color = "#808080",
      },
    },
  }
end

return M
