local gui = player.gui.top

  ------------------------------------------------------------------------------------
  -- Define GUI
  gui.add{
    type = "flow",
    name = "minime_gui",
    enabled = true,
    direction = "vertical"
  }



local guishit = {
    args = {type = "frame", name = "edited_gui", direction = "vertical"},
    style_mods = {natural_width = 448, maximal_height = 867},
    elem_mods = {auto_center = true},
    {
        args = {type = "flow"},
        style_mods = {horizontal_spacing = 8},
        drag_target = "edited_gui",
        {
            args = {type = "label", caption = "Violence Explorer", style = "frame_title"},
            style_mods = {top_margin = -3, bottom_margin = 3},
            drag_target = "edited_gui",
        },
        {
            args = {type = "empty-widget", style = "draggable_space_header"},
            style_mods = {right_margin = 4, horizontally_stretchable = true, height = 24},
            drag_target = "edited_gui",
        },
        {
            args = {type = "sprite-button", style = "close_button", sprite = "utility/close"},
        },
        {
            args = {type = "table", name = "table", caption = "tabler", draw_vertical_lines = true, draw_horizontal_lines = true, column_count = 1},
            style_mods = {natural_width = 1, natural_height = 50, width = 1, height = 50, padding = 1, margin = 1},
        },
    },
    {
        args = {type = "frame", style = "inside_shallow_frame_with_padding", direction = "vertical"},
        {
            args = {type = "button", caption = "display text"},
        },
        {
            args = {type = "button", caption = "display text"},
        },
    },
}