---@module 'hl'
--    ___       __           __           __
--   / _ |__ __/ /____  ___ / /____ _____/ /_
--  / __ / // / __/ _ \(_-</ __/ _ `/ __/ __/
-- /_/ |_\_,_/\__/\___/___/\__/\_,_/_/  \__/
--
--
hl.on("hyprland.start", function()
	-- Setup XDG for screen sharing and start waypaper and waybar
	hl.exec_cmd("~/.config/hypr/scripts/xdg.sh")
	-- Distraction protection
	hl.exec_cmd("~/.config/hypr/scripts/insta-guard.sh")
	-- Start Polkit
	hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
	-- Load Wallpaper
	hl.exec_cmd("~/.config/hypr/scripts/wallpaper-restore.sh")
	-- Load Notification Daemon
	hl.exec_cmd("dunst")
	-- exec-once = swaync
	hl.exec_cmd("awww-daemon -f xrgb")
	-- Load GTK settings
	hl.exec_cmd("~/.config/hypr/scripts/gtk.sh")

	-- Using hypridle to start hyprlock
	hl.exec_cmd("hypridle")
	-- Load cliphist history
	hl.exec_cmd("wl-paste --watch cliphist store")
	-- Start autostart cleanup
	hl.exec_cmd("~/.config/hypr/scripts/cleanup.sh")
end)

-- Exec (run every reload)
hl.on("config.reloaded", function()
	-- Load configuration from daroch shortcuts
	hl.exec_cmd("~/.config/daroch/hyprlandsettings/hyprctl.sh")
end)
