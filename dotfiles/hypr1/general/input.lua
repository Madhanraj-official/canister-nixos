-- =========================================================
-- INPUT SETTINGS
-- =========================================================

hl.config.input = {

	-- -----------------------------------------------------
	-- Keyboard
	-- -----------------------------------------------------
	kb_layout = "us",

	-- kb_variant = "intl",
	-- kb_model = "pc105",
	-- kb_options = "terminate:ctrl_alt_bksp",
	-- kb_rules = "evdev",

	numlock_by_default = true,
	resolve_binds_by_sym = false,

	repeat_rate = 25,
	repeat_delay = 600,

	-- -----------------------------------------------------
	-- Mouse
	-- -----------------------------------------------------
	sensitivity = 6,

	accel_profile = "adaptive",
	force_no_accel = false,

	left_handed = false,

	scroll_points = "Empty",
	scroll_method = "Empty",

	scroll_button = 0,
	scroll_button_lock = false,

	scroll_factor = 1.0,
	natural_scroll = false,

	follow_mouse = 1,

	-- focus_on_close = 0,

	mouse_refocus = true,
	float_switch_override_focus = 1,
	special_fallthrough = false,

	off_window_axis_events = 1,

	-- emulate_discrete_scroll = 1,

	-- =====================================================
	-- TOUCHPAD SETTINGS
	-- =====================================================

	touchpad = {

		disable_while_typing = true,
		natural_scroll = true,

		scroll_factor = 2.0,

		middle_button_emulation = true,

		tap_button_map = "lrm",
		clickfinger_behavior = true,

		tap_to_click = true,
		tap_and_drag = true,

		drag_lock = false,

		-- sensitivity = 1,
	},

	-- =====================================================
	-- TOUCH DEVICE SETTINGS
	-- =====================================================

	touchdevice = {

		transform = 0,
		output = "Auto",
		enabled = true,
	},

	-- =====================================================
	-- TABLET SETTINGS
	-- =====================================================

	tablet = {

		transform = 0,

		output = "Empty",

		region_position = "0 0",
		region_size = "0 0",

		relative_input = false,
		left_handed = false,

		active_area_size = "0 0",
		active_area_position = "0 0",
	},
}

-- =========================================================
-- DEVICE SETTINGS
-- =========================================================

hl.config.device = {

	-- -----------------------------------------------------
	-- Specific Device
	-- -----------------------------------------------------
	{
		name = "epic-mouse-v1",

		sensitivity = 2.5,

		-- accel = 0.6,
		-- scroll_speed = 1.0,
		-- click_speed = 0.2,
	},

	-- -----------------------------------------------------
	-- Default Device Settings
	-- -----------------------------------------------------
	{
		name = "*",

		sensitivity = 2.5,

		-- accel = 0.5,
		-- scroll_speed = 0.8,
	},
}
