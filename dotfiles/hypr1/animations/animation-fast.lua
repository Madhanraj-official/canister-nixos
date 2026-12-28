-- =========================================================
-- ANIMATIONS : Fast
-- =========================================================

hl.config.animations = {
	enabled = true,

	-- -----------------------------------------------------
	-- Bezier Curves
	-- -----------------------------------------------------
	bezier = {

		linear = { 0.0, 0.0, 1.0, 1.0 },
		md3_standard = { 0.2, 0.0, 0.0, 1.0 },
		md3_decel = { 0.05, 0.7, 0.1, 1.0 },
		md3_accel = { 0.3, 0.0, 0.8, 0.15 },

		overshot = { 0.05, 0.9, 0.1, 1.1 },
		crazyshot = { 0.1, 1.5, 0.76, 0.92 },
		hyprnostretch = { 0.05, 0.9, 0.1, 1.0 },

		fluent_decel = { 0.1, 1.0, 0.0, 1.0 },

		easeInOutCirc = { 0.85, 0.0, 0.15, 1.0 },
		easeOutCirc = { 0.0, 0.55, 0.45, 1.0 },
		easeOutExpo = { 0.16, 1.0, 0.3, 1.0 },
	},

	-- -----------------------------------------------------
	-- Animations
	-- -----------------------------------------------------
	animations = {

		{
			name = "windows",
			enabled = true,
			speed = 3,
			curve = "md3_decel",
			style = "popin 60%",
		},

		{
			name = "border",
			enabled = true,
			speed = 10,
			curve = "default",
		},

		{
			name = "fade",
			enabled = true,
			speed = 2.5,
			curve = "md3_decel",
		},

		{
			name = "workspaces",
			enabled = true,
			speed = 3.5,
			curve = "easeOutExpo",
			style = "slide",
		},

		{
			name = "specialWorkspace",
			enabled = true,
			speed = 3,
			curve = "md3_decel",
			style = "slidevert",
		},
	},
}
