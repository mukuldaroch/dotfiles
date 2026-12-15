---@module 'hl'

-- -----------------------------------------------------
-- Layouts
-- -----------------------------------------------------
hl.config({
	dwindle = {
		pseudotile = true,
		preserve_split = true,
	},
})

hl.config({
	master = {
		-- new_status = master
	},
})

hl.config({
	gestures = {
		workspace_swipe = true,
		workspace_swipe_fingers = 3,
		workspace_swipe_distance = 500,
		workspace_swipe_invert = true,
		workspace_swipe_min_speed_to_force = 30,
		workspace_swipe_cancel_ratio = 0.5,
		workspace_swipe_create_new = true,
		workspace_swipe_forever = true,
	},
})

-- Global options (must be outside any block)

-- TODO: manual review: workspace_back_and_forth = true

-- TODO: manual review: allow_workspace_cycles = true
