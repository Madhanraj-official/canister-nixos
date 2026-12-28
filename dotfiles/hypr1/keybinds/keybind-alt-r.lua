-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- ALT + R BINDS
-- =========================================================

hl.config.bind = {

	-- -----------------------------------------------------
	-- WORKSPACES (MOVE WINDOWS)
	-- -----------------------------------------------------
	{ mods = "$altR", key = "1", action = "movetoworkspace", arg = "1" },
	{ mods = "$altR", key = "2", action = "movetoworkspace", arg = "2" },
	{ mods = "$altR", key = "3", action = "movetoworkspace", arg = "3" },
	{ mods = "$altR", key = "4", action = "movetoworkspace", arg = "4" },
	{ mods = "$altR", key = "5", action = "movetoworkspace", arg = "5" },
	{ mods = "$altR", key = "6", action = "movetoworkspace", arg = "6" },
	{ mods = "$altR", key = "7", action = "movetoworkspace", arg = "7" },
	{ mods = "$altR", key = "8", action = "movetoworkspace", arg = "8" },
	{ mods = "$altR", key = "9", action = "movetoworkspace", arg = "9" },
	{ mods = "$altR", key = "0", action = "movetoworkspace", arg = "10" },

	-- -----------------------------------------------------
	-- SPECIAL KEYS
	-- -----------------------------------------------------
	{ mods = "$altR", key = "$escape", action = "exec", command = 'echo "escape"' },
	{ mods = "$altR", key = "$backspace", action = "exec", command = "hyprlock" },

	-- { mods = "$altR", key = "$enter", action = "exec", command = "kitty" },

	{ mods = "$altR", key = "$backtick", action = "togglespecialworkspace", arg = "dev" },

	{ mods = "$altR", key = "$hyphen", action = "exec", command = 'echo "hyphen"' },
	{ mods = "$altR", key = "$equal", action = "exec", command = 'echo "equal"' },
	{ mods = "$altR", key = "$comma", action = "exec", command = 'echo "comma"' },
	{ mods = "$altR", key = "$period", action = "exec", command = 'echo "period"' },
	{ mods = "$altR", key = "$slash", action = "exec", command = 'echo "slash"' },
	{ mods = "$altR", key = "$quote", action = "exec", command = 'echo "quote"' },
	{ mods = "$altR", key = "$semicolon", action = "exec", command = 'echo "semicolon"' },
	{ mods = "$altR", key = "$backslash", action = "exec", command = 'echo "backslash"' },
	{ mods = "$altR", key = "$left_bracket", action = "exec", command = 'echo "left_bracket"' },
	{ mods = "$altR", key = "$right_bracket", action = "exec", command = 'echo "right_bracket"' },
	{ mods = "$altR", key = "$space", action = "exec", command = 'echo "space"' },

	{ mods = "$altR", key = "$delete", action = "exit" },

	-- -----------------------------------------------------
	-- FUNCTION KEYS
	-- -----------------------------------------------------
	{ mods = "$altR", key = "F1", action = "exec", command = 'echo "F1"' },
	{ mods = "$altR", key = "F2", action = "exec", command = 'echo "F2"' },
	{ mods = "$altR", key = "F3", action = "exec", command = 'echo "F3"' },
	{ mods = "$altR", key = "F4", action = "exec", command = 'echo "F4"' },
	{ mods = "$altR", key = "F5", action = "exec", command = 'echo "F5"' },
	{ mods = "$altR", key = "F6", action = "exec", command = 'echo "F6"' },
	{ mods = "$altR", key = "F7", action = "exec", command = 'echo "F7"' },
	{ mods = "$altR", key = "F8", action = "exec", command = 'echo "F8"' },
	{ mods = "$altR", key = "F9", action = "exec", command = 'echo "F9"' },
	{ mods = "$altR", key = "F10", action = "exec", command = 'echo "F10"' },
	{ mods = "$altR", key = "F11", action = "exec", command = 'echo "F11"' },
	{ mods = "$altR", key = "F12", action = "exec", command = 'echo "F12"' },
}
