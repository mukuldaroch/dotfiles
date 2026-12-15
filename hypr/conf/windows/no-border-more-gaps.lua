---@module 'hl'

-- -----------------------------------------------------
-- General window layout and colors
-- name: "No Border More Gaps"
-- -----------------------------------------------------

hl.config({
	general = {
		gaps_in = 20,
		gaps_out = 40,
		border_size = 0,
		layout = "dwindle",
		resize_on_border = true,
		col = {
			active_border = color11,
			inactive_border = "rgba(ffffffff)",
		},
	},
})
