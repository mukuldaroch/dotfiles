---@module 'hl'

-- -----------------------------------------------------
-- General window layout and colors
-- name: "No Border"
-- -----------------------------------------------------

hl.config({
	general = {
		gaps_in = 10,
		gaps_out = 14,
		border_size = 0,
		layout = "dwindle",
		resize_on_border = true,
		col = {
			active_border = color11,
			inactive_border = "rgba(ffffffff)",
		},
	},
})
