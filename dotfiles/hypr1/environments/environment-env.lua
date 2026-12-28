-- =========================================================
-- ENVIRONMENT VARIABLES
-- =========================================================

hl.config.env = {

	-- -----------------------------------------------------
	-- Cursor Settings
	-- -----------------------------------------------------
	XCURSOR_SIZE = "10",
	HYPRCURSOR_SIZE = "10",

	-- -----------------------------------------------------
	-- Locale and Language
	-- -----------------------------------------------------
	LANG = "en_US.UTF-8",
	LC_CTYPE = "en_US.UTF-8",
	LC_ALL = "en_US.UTF-8",

	-- -----------------------------------------------------
	-- Display Settings
	-- -----------------------------------------------------
	DISPLAY = ":0",
	XDG_SESSION_TYPE = "wayland",
	WAYLAND_DISPLAY = "wayland-0",
	XDG_CURRENT_DESKTOP = "Hyprland",
	XDG_SESSION_DESKTOP = "Hyprland",

	-- -----------------------------------------------------
	-- GTK / QT Themes
	-- -----------------------------------------------------
	-- GTK_THEME = "Adwaita-dark",
	-- GTK_ICON_THEME = "Adwaita",
	-- QT_STYLE_OVERRIDE = "Adwaita",

	QT_SCALE_FACTOR = "1.0",
	QT_FONT_DPI = "96",

	GTK_THEME = "Adwaita:dark",
	XDG_DESKTOP_PORTAL = "gtk",

	QT_QPA_PLATFORMTHEME = "qt6ct",
	QT_QPA_PLATFORM = "wayland",
	QT_QPA_PLATFORMTHEME_QT5 = "qt5ct",
	QT_WAYLAND_DISABLE_WINDOWDECORATION = "1",
	QT_AUTO_SCREEN_SCALE_FACTOR = "1",
	QT_STYLE_OVERRIDE = "kvantum",

	-- -----------------------------------------------------
	-- Input and Keyboard
	-- -----------------------------------------------------
	XKB_DEFAULT_LAYOUT = "us",
	XKB_DEFAULT_VARIANT = "",
	XKB_DEFAULT_MODEL = "",
	XKB_DEFAULT_OPTIONS = "",
	XKB_RULES = "evdev",

	-- -----------------------------------------------------
	-- Scaling and DPI
	-- -----------------------------------------------------
	GDK_SCALE = "1",
	GDK_DPI_SCALE = "1",
	XFT_DPI = "96",

	-- -----------------------------------------------------
	-- Network
	-- -----------------------------------------------------
	NETWORK_MANAGER_APP = "NetworkManager",

	-- -----------------------------------------------------
	-- Hyprland / Compositor
	-- -----------------------------------------------------
	HYPRLAND_RELOAD_CONFIG = "",
	HYPRLAND_DISABLE_SOUNDS = "",
	HYPRLAND_RENDER_SCALE = "1.0",

	-- -----------------------------------------------------
	-- Optional Hyprland Variables
	-- -----------------------------------------------------
	-- HYPRLAND_WORKSPACE_COUNT = "4",
	-- HYPRLAND_LAYOUT = "dwindle",
	-- HYPRLAND_BORDER_SIZE = "1",
	-- HYPRLAND_GAPS_IN = "5",
	-- HYPRLAND_GAPS_OUT = "20",
	-- HYPRLAND_CURSORS_THEME = "Adwaita",
}
