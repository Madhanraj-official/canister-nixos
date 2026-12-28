-- =========================================================
-- ANIMATIONS : Moving
-- =========================================================

hl.config.animations = {
	enabled = true,

	-- -----------------------------------------------------
	-- Bezier Curves
	-- -----------------------------------------------------
	bezier = {

		overshot = { 0.05, 0.9, 0.1, 1.05 },
		smoothOut = { 0.5, 0.0, 0.99, 0.99 },
		smoothIn = { 0.5, -0.5, 0.68, 1.5 },
	},

	-- -----------------------------------------------------
	-- Animations
	-- -----------------------------------------------------
	animations = {

		{
			name = "windows",
			enabled = true,
			speed = 5,
			curve = "overshot",
			style = "slide",
		},

		{
			name = "windowsOut",
			enabled = true,
			speed = 3,
			curve = "smoothOut",
		},

		{
			name = "windowsIn",
			enabled = true,
			speed = 3,
			curve = "smoothOut",
		},

		{
			name = "windowsMove",
			enabled = true,
			speed = 4,
			curve = "smoothIn",
			style = "slide",
		},

		{
			name = "border",
			enabled = true,
			speed = 5,
			curve = "default",
		},

		{
			name = "fade",
			enabled = true,
			speed = 5,
			curve = "smoothIn",
		},

		{
			name = "fadeDim",
			enabled = true,
			speed = 5,
			curve = "smoothIn",
		},

		{
			name = "workspaces",
			enabled = true,
			speed = 6,
			curve = "default",
		},
	},
}
