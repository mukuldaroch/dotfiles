---@module 'hl'

-- Waypaper

hl.window_rule({
	name = "float_1_2",
	match = {
		class = "waypaper",
	},
	float = true,
})

hl.window_rule({
	name = "size_900_1100_3",
	match = {
		class = "waypaper",
	},
	size = { 900, 1100 },
})

-- hl.window_rule({
-- 	name = "opacity_0_9_4",
-- 	match = {
-- 		class = "waypaper",
-- 	},
-- 	opacity = { 0.9 },
-- })

hl.window_rule({
	name = "move_1050_0_5",
	match = {
		class = "waypaper",
	},
	move = { 1050, 0 },
})

-- XDG Desktop Portal

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")

hl.env("XDG_SESSION_TYPE", "wayland")

hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- GDK

hl.env("GDK_SCALE", 1)

-- Toolkit Backend

hl.env("GDK_BACKEND", "wayland,x11,*")

hl.env("CLUTTER_BACKEND", "wayland")

-- Mozilla

hl.env("MOZ_ENABLE_WAYLAND", 1)

-- Set the cursor size for xcursor

hl.env("XCURSOR_SIZE", 24)

-- Disable appimage launcher by default

hl.env("APPIMAGELAUNCHER_DISABLE", 1)

-- Ozone

hl.env("OZONE_PLATFORM", "wayland")

hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
