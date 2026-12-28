-- =========================================================
-- ANIMATIONS : Dynamic
-- =========================================================

-- Disable special workspace animation
hl.config.animation = {
	specialWorkspace = 0,
}

hl.config.animations = {
	enabled = true,

	-- -----------------------------------------------------
	-- Bezier Curves
	-- -----------------------------------------------------
	bezier = {
		wind = { 0.05, 0.9, 0.1, 1.05 },
		winIn = { 0.1, 1.1, 0.1, 1.1 },
		winOut = { 0.3, -0.3, 0.0, 1.0 },
		liner = { 1.0, 1.0, 1.0, 1.0 },
	},

	-- -----------------------------------------------------
	-- Animations
	-- -----------------------------------------------------
	animations = {

		{
			name = "windows",
			enabled = true,
			speed = 6,
			curve = "wind",
			style = "slide",
		},

		{
			name = "windowsIn",
			enabled = true,
			speed = 6,
			curve = "winIn",
			style = "slide",
		},

		{
			name = "windowsOut",
			enabled = true,
			speed = 5,
			curve = "winOut",
			style = "slide",
		},

		{
			name = "windowsMove",
			enabled = true,
			speed = 5,
			curve = "wind",
			style = "slide",
		},

		{
			name = "border",
			enabled = true,
			speed = 1,
			curve = "liner",
		},

		{
			name = "borderangle",
			enabled = true,
			speed = 30,
			curve = "liner",
			style = "loop",
		},

		{
			name = "fade",
			enabled = true,
			speed = 10,
			curve = "default",
		},

		{
			name = "workspaces",
			enabled = true,
			speed = 5,
			curve = "wind",
		},
	},
}
