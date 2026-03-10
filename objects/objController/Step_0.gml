if dragging {
	dragging = mouse_check_button(mb_drag)
	
	window_set_position(window_x - (drag_x - display_mouse_get_x()), window_y - (drag_y - display_mouse_get_y()))
}else {
	if mouse_check_button(mb_drag) {
		dragging = true
		drag_x = display_mouse_get_x()
		drag_y = display_mouse_get_y()
		window_x = window_get_x()
		window_y = window_get_y()
	}
	
	if mouse_check_button_pressed(mb_target) {
		var time_since_last = current_time - dg_last_time
		dg_last_time = current_time
		if time_since_last > dg_max_time {
			dg_start_time = current_time
			dg_clicks = 1
			dg_cps = 0
			dg_range = [infinity, -infinity]
			dg_arr = []
		}else {
			var time_since_start = current_time - dg_start_time
			var avg_time_per_click = time_since_start / dg_clicks
			
			array_push(dg_arr, time_since_last)
			dg_clicks++
			dg_cps = 1000/avg_time_per_click
			dg_range = [min(dg_range[0], time_since_last), max(dg_range[1], time_since_last)]
			dg_time = time_since_start
		}
	}
}

if keyboard_check_pressed(vk_space) {
	window_mouse_set_locked(!window_mouse_get_locked())	
}

if keyboard_check_pressed(vk_enter) {
	mb_target = mb_target == mb_left ? mb_right : mb_left
	mb_drag = mb_target == mb_left ? mb_right : mb_left
}

if keyboard_check_pressed(vk_escape) {
	game_end()	
}