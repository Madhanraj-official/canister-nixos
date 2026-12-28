-- =========================================================
-- DECORATION SETTINGS
-- =========================================================

hl.config.decoration = {

	-- -----------------------------------------------------
	-- Window Appearance
	-- -----------------------------------------------------
	rounding = 3,

	active_opacity = 1.0,
	inactive_opacity = 0.85,
	fullscreen_opacity = 1.0,

	-- -----------------------------------------------------
	-- Dimming
	-- -----------------------------------------------------
	dim_inactive = true,
	dim_strength = 0.35,
	dim_special = 0.15,
	dim_around = 0.25,

	-- -----------------------------------------------------
	-- Blur
	-- -----------------------------------------------------
	blur = {

		enabled = true,

		size = 12,
		passes = 3,

		ignore_opacity = true,
		new_optimizations = true,
		xray = false,

		noise = 0.02,
		contrast = 0.9,
		brightness = 0.85,

		vibrancy = 0.2,
		vibrancy_darkness = 0.05,

		special = true,

		popups = true,
		popups_ignorealpha = 0.05,
	},
}

-- =========================================================
-- ANIMATIONS
-- =========================================================

hl.config.animations = {
	enabled = true,
}
