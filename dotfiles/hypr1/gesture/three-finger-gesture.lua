-- =========================================================
-- GESTURE BINDS
-- =========================================================

hl.config.gestures_bind = {

	-- -----------------------------------------------------
	-- Workspace Switching
	-- -----------------------------------------------------
	{
		fingers = 3,
		direction = "horizontal",
		action = "workspace",
	},

	-- -----------------------------------------------------
	-- Close Active Window
	-- -----------------------------------------------------
	{
		fingers = 3,
		direction = "down",

		mod = "ALT",

		action = "close",
	},

	-- -----------------------------------------------------
	-- Scale + Fullscreen
	-- -----------------------------------------------------
	{
		fingers = 3,
		direction = "vertical",

		mod = "SUPER",

		scale = 1.5,

		action = "fullscreen",
	},

	-- -----------------------------------------------------
	-- Floating Window Toggle
	-- -----------------------------------------------------
	{
		fingers = 3,
		direction = "horizontal",

		mod = "SUPER",

		action = "float",
	},

	-- -----------------------------------------------------
	-- Pinch Gestures (Optional)
	-- -----------------------------------------------------

	-- {
	--     fingers = 3,
	--     direction = "pinchin",
	--
	--     scale = 0.8,
	--
	--     action = "float",
	-- },

	-- {
	--     fingers = 3,
	--     direction = "pinchout",
	--
	--     scale = 1.2,
	--
	--     action = "fullscreen",
	-- },
}
