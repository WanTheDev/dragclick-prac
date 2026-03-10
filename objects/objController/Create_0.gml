mb_target = mb_right
mb_drag = mb_left
mb_str = ["Left MB", "Right MB"]

dg_max_time = 250
dg_start_time = 0
dg_last_time = 0

dg_cps = 0
dg_time = 0
dg_range = [infinity, -infinity] // min & max of ms between clicks
dg_clicks = 0

dg_arr = []

window_x = 0
window_y = 0
drag_x = 0
drag_y = 0
dragging = false

scale_time = 0

draw_set_font(fFont)
text_clr = make_colour_rgb(220, 220, 220)
graph_clr = make_colour_rgb(120, 120, 120)
display_set_timing_method(tm_systemtiming)