---@module 'hl'

-- -----------------------------------------------------
-- Keyboard Layout
-- -----------------------------------------------------

hl.config({
	input = {
		kb_layout = "us",
		numlock_by_default = true,
		mouse_refocus = false,
		follow_mouse = 1,
		touchpad = {
			natural_scroll = false,
			scroll_factor = 1.0,
		},
		sensitivity = 0,
	},
})

hl.config({
	gestures = {
		workspace_swipe = true,
	},
})
