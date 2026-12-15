-- Monitor
local default = require("conf.monitors.default")

-- Cursor
local cursor = require("conf.cursor")

-- Environment
local default = require("conf.environments.default")

-- Keyboard
-- source = ~/.config/hypr/conf/keyboard.conf

-- Autostart
local autostart = require("conf.autostart")

-- Load configuration files
local default = require("conf.windows.custom")
local default = require("conf.decorations.default")
local default = require("conf.workspaces.default")
local default = require("conf.keybindings.default")
local misc = require("conf.misc")

-- Animation
local custom = require("conf.animations.disabled")

-- daroch Configuration
local daroch = require("conf.daroch")

-- Custom
local custom = require("conf.custom")

-- Autostart
hl.on("hyprland.start", function()
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)
