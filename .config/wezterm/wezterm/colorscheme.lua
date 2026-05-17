local M = {}

M.apply_to_config = function(config)
  config.color_schemes = {
    ["catppuccin-frappe"] = {
      foreground = "#C6D0F5",
      background = "#303446",
      cursor_bg = "#F2D5CF",
      cursor_border = "#F2D5CF",
      cursor_fg = "#303446",
      selection_bg = "#F2D5CF",
      selection_fg = "#303446",
      ansi = {
        "#51576D",
        "#E78284",
        "#A6D189",
        "#E5C890",
        "#8CAAEE",
        "#F4B8E4",
        "#81C8BE",
        "#B5BFE2",
      },
      brights = {
        "#626880",
        "#E78284",
        "#A6D189",
        "#E5C890",
        "#8CAAEE",
        "#F4B8E4",
        "#81C8BE",
        "#A5ADCE",
      },
      compose_cursor = "#F2D5CF",
      tab_bar = {
        background = "#000000",
        active_tab = {
          bg_color = "#292C3C",
          fg_color = "#C6D0F5",
          intensity = "Bold",
        },
        inactive_tab = {
          bg_color = "#292C3C",
          fg_color = "#C6D0F5",
        },
        inactive_tab_hover = {
          bg_color = "#303446",
          fg_color = "#C6D0F5",
          italic = true,
        },
        new_tab = {
          bg_color = "#303446",
          fg_color = "#C6D0F5",
        },
        new_tab_hover = {
          bg_color = "#292C3C",
          fg_color = "#C6D0F5",
          italic = true,
        },
      },
    },
    ["AyuDark (Gogh)"] = {
      foreground = "#5C6773",
      background = "#F8F9FA",
      cursor_bg = "#F29718",
      cursor_border = "#F29718",
      cursor_fg = "#F8F9FA",
      selection_bg = "#6CBF43",
      selection_fg = "#5C6773",
      ansi = {
        "#000000",
        "#F07171",
        "#86B300",
        "#F2AE49",
        "#399EE6",
        "#A37ACC",
        "#4CBF99",
        "#D9D8D7",
      },
      brights = {
        "#323232",
        "#F07171",
        "#86B300",
        "#F2AE49",
        "#399EE6",
        "#A37ACC",
        "#4CBF99",
        "#D9D8D7",
      },
      compose_cursor = "#F29718",
      tab_bar = {
        background = "#000000",
        active_tab = {
          bg_color = "#000000",
          fg_color = "#FFFFFF",
          intensity = "Bold",
        },
        inactive_tab = {
          bg_color = "#1B1F24",
          fg_color = "#5C6773",
        },
        inactive_tab_hover = {
          bg_color = "#1B1F24",
          fg_color = "#F8F9FA",
          italic = true,
        },
        new_tab = {
          bg_color = "#1B1F24",
          fg_color = "#5C6773",
        },
        new_tab_hover = {
          bg_color = "#1B1F24",
          fg_color = "#F8F9FA",
          italic = true,
        },
      },
    },
  }
end

return M
