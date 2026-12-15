---@module 'hl'

hl.config({
	cursor = {
		inactive_timeout = 3.0,
		-- Hides the cursor after 3 seconds of inactivity
	},
})

hl.env("HYPRCURSOR_THEME", "...")
hl.env("XCURSOR_THEME", "...")

-- Autostart
hl.on("hyprland.start", function()
	hl.exec_cmd("hyprctl setcursor Adwaita 24")
end)
