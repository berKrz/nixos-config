-- Program globals
terminal = "kitty"
fileManager = "nautilus"

-- Monitor
hl.monitor({
	output = "eDP-1",
	mode = "1920x1080",
	position = "0x0",
	scale = 1.2,
})

-- HDMI
hl.monitor({
	output = "HDMI-A-2",
	mirror = "eDP-1",
	mode = "1920x1080",
	position = "0x0",
	scale = 1.2,
})

-- Fixing Steam low Resolution
hl.config({
	xwayland = {
		force_zero_scaling = true,
	},

	render = {
		direct_scanout = false,
	},
})

-- Modules (this folder is linked as ~/.config/hypr/config)
require("config.visuals")
require("config.input")
require("config.rules")
require("config.binds")

-- For Noctalia Color templates (written by Noctalia to ~/.config/hypr/noctalia.lua)
require("noctalia").apply_theme()
