---@module 'hl'

-- -----------------------------------------------------
-- Monitor Setup
-- name: "Default"
-- -----------------------------------------------------

--monitor=,preferred,auto,1

hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred",
	position = "auto",
	scale = 1,
	mirror = "eDP-1",
})
