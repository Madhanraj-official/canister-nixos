-- =========================================================
-- MISC SETTINGS
-- =========================================================

hl.config.misc = {

	-- -----------------------------------------------------
	-- Branding / Splash
	-- -----------------------------------------------------
	disable_hyprland_logo = false,
	disable_splash_rendering = true,

	col = {
		splash = "rgba(b3ff1aee)",
	},

	font_family = "Sans",
	splash_font_family = "Empty",

	force_default_wallpaper = -1,

	-- -----------------------------------------------------
	-- Rendering
	-- -----------------------------------------------------
	vfr = true,
	vrr = 1,

	render_ahead_of_time = true,
	render_ahead_safezone = 2,

	-- -----------------------------------------------------
	-- Focus / Input
	-- -----------------------------------------------------
	layers_hog_keyboard_focus = false,
	mouse_move_focuses_monitor = false,

	animate_manual_resizes = false,
	animate_mouse_windowdragging = false,

	-- -----------------------------------------------------
	-- Reload / Swallow
	-- -----------------------------------------------------
	disable_autoreload = false,
	enable_swallow = false,

	-- -----------------------------------------------------
	-- Power / Session
	-- -----------------------------------------------------
	focus_on_activate = false,

	mouse_move_enables_dpms = false,
	key_press_enables_dpms = false,

	allow_session_lock_restore = false,

	-- -----------------------------------------------------
	-- Appearance
	-- -----------------------------------------------------
	background_color = "rgba(0x111111)",

	-- -----------------------------------------------------
	-- Workspace / Windows
	-- -----------------------------------------------------
	close_special_on_empty = true,
	new_window_takes_over_fullscreen = 0,
	initial_workspace_tracking = 0,

	-- -----------------------------------------------------
	-- Clipboard
	-- -----------------------------------------------------
	middle_click_paste = true,
}
