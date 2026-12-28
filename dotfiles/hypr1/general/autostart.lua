-- =========================================================
-- AUTOSTART
-- File: ~/.config/hypr/autostart.lua
-- =========================================================

local HOME = os.getenv("HOME")

local scriptsDir = HOME .. "/.config/hypr/scripts"

-- =========================================================
-- Environment Variables
-- =========================================================

hl.config.env = {

	WAYLAND_DISPLAY = "wayland-0",
}

-- =========================================================
-- Top Bar and System Apps
-- =========================================================

hl.exec_once("waybar")
hl.exec_once("hypridle")

hl.exec_once('wayvibes "' .. HOME .. '/Music/soundpacks/Razer Green (Blackwidow Elite) - Akira"')

-- hl.exec_once(
--     'wayvibes "' ..
--     HOME ..
--     '/Music/soundpacks/cherrymx-black-pbt"'
-- )

-- =========================================================
-- Wallpaper
-- =========================================================

hl.exec_once("swww-daemon")

hl.exec_once(HOME .. "/.config/hypr/wallpaper-engine/slidewall swww wallpaper 15")

-- =========================================================
-- Notifications and Clipboard
-- =========================================================

hl.exec_once("dunst")
hl.exec_once("copyq")

hl.exec_once("/usr/lib/hyprpolkitagent/hyprpolkitagent")
hl.exec_once("/usr/libexec/polkit-gnome-authentication-agent-1")

-- =========================================================
-- Startup Script
-- =========================================================

hl.exec_once(scriptsDir .. "/startup.sh")

-- =========================================================
-- KDE Connect
-- =========================================================

hl.exec_once("/usr/lib/kdeconnectd")

-- =========================================================
-- Appearance Tweaks
-- =========================================================

hl.exec('gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"')
