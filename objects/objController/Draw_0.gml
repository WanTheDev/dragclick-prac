if dg_clicks > 2 {
	var dg_min = dg_range[0], dg_max = dg_range[1], spacing = room_width / (dg_clicks-2);
	var last_x=-999, last_y=0;
	draw_set_color(graph_clr)
	for(var i = 0; i < dg_clicks-1; i++) {
		var cur_x = spacing * i
		var _y = (dg_arr[i]-dg_min) / (dg_max-dg_min)
		var cur_y = room_height - _y * room_height
		draw_circle(cur_x, cur_y, 2, false)
		draw_line(cur_x, cur_y, last_x, last_y)
		last_x = cur_x
		last_y = cur_y
	}
}

var target_pos = mb_target==mb_right
var target_mb_str = mb_str[target_pos], drag_mb_str = mb_str[!target_pos];

help_str = target_mb_str + " = Drag click\n" + drag_mb_str + " = Drag window\nEnter = Swap MB buttons\nSpace = Lock cursor"
stats_str = string(dg_cps) + " CPS\n" + string(dg_clicks) + " Clicks\n" + string(dg_time*0.001) + "s\n" + string(dg_range[0]*0.001) + " - " + string(dg_range[1]*0.001) + " | Fastest - Slowest"
draw_set_color(text_clr)
draw_set_valign(fa_top)
draw_text(4, 4, help_str)
draw_set_valign(fa_bottom)
draw_text(4, room_height-4, stats_str)