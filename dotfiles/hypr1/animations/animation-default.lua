-- =========================================================
-- ANIMATIONS : Default
-- =========================================================

hl.config.animations = {
	enabled = true,

	-- -----------------------------------------------------
	-- Bezier Curves
	-- -----------------------------------------------------
	bezier = {

		myBezier = { 0.05, 0.9, 0.1, 1.05 },
	},

	-- -----------------------------------------------------
	-- Animations
	-- -----------------------------------------------------
	animations = {

		{
			name = "windows",
			enabled = true,
			speed = 7,
			curve = "myBezier",
		},

		{
			name = "windowsOut",
			enabled = true,
			speed = 7,
			curve = "default",
			style = "popin 80%",
		},

		{
			name = "border",
			enabled = true,
			speed = 10,
			curve = "default",
		},

		{
			name = "borderangle",
			enabled = true,
			speed = 8,
			curve = "default",
		},

		{
			name = "fade",
			enabled = true,
			speed = 7,
			curve = "default",
		},

		{
			name = "workspaces",
			enabled = true,
			speed = 6,
			curve = "default",
		},
	},
}
