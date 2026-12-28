-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- ALT + CTRL BINDS
-- =========================================================

hl.config.bind = {

	-- -----------------------------------------------------
	-- Numbers
	-- -----------------------------------------------------
	{ mods = "$altctrl", key = "1", action = "exec", command = 'echo " 1 "' },
	{ mods = "$altctrl", key = "2", action = "exec", command = 'echo " 2 "' },
	{ mods = "$altctrl", key = "3", action = "exec", command = 'echo " 3 "' },
	{ mods = "$altctrl", key = "4", action = "exec", command = 'echo " 4 "' },
	{ mods = "$altctrl", key = "5", action = "exec", command = 'echo " 5 "' },
	{ mods = "$altctrl", key = "6", action = "exec", command = 'echo " 6 "' },
	{ mods = "$altctrl", key = "7", action = "exec", command = 'echo " 7 "' },
	{ mods = "$altctrl", key = "8", action = "exec", command = 'echo " 8 "' },
	{ mods = "$altctrl", key = "9", action = "exec", command = 'echo " 9 "' },
	{ mods = "$altctrl", key = "0", action = "exec", command = 'echo " 0 "' },

	-- -----------------------------------------------------
	-- Alphabets
	-- -----------------------------------------------------
	{ mods = "$altctrl", key = "A", action = "exec", command = 'echo " A "' },
	{ mods = "$altctrl", key = "B", action = "exec", command = 'echo " B "' },
	{ mods = "$altctrl", key = "C", action = "exec", command = 'echo " C "' },
	{ mods = "$altctrl", key = "D", action = "exec", command = 'echo " D "' },
	{ mods = "$altctrl", key = "E", action = "exec", command = 'echo " E "' },
	{ mods = "$altctrl", key = "F", action = "exec", command = 'echo " F "' },
	{ mods = "$altctrl", key = "G", action = "exec", command = 'echo " G "' },
	{ mods = "$altctrl", key = "H", action = "exec", command = 'echo " H "' },
	{ mods = "$altctrl", key = "I", action = "exec", command = 'echo " I "' },
	{ mods = "$altctrl", key = "J", action = "exec", command = 'echo " J "' },
	{ mods = "$altctrl", key = "K", action = "exec", command = 'echo " K "' },
	{ mods = "$altctrl", key = "L", action = "exec", command = 'echo " L "' },
	{ mods = "$altctrl", key = "M", action = "exec", command = 'echo " M "' },
	{ mods = "$altctrl", key = "N", action = "exec", command = 'echo " N "' },
	{ mods = "$altctrl", key = "O", action = "exec", command = 'echo " O "' },
	{ mods = "$altctrl", key = "P", action = "exec", command = 'echo " P "' },
	{ mods = "$altctrl", key = "Q", action = "exec", command = 'echo " Q "' },
	{ mods = "$altctrl", key = "R", action = "exec", command = 'echo " R "' },
	{ mods = "$altctrl", key = "S", action = "exec", command = 'echo " S "' },
	{ mods = "$altctrl", key = "T", action = "exec", command = 'echo " T "' },
	{ mods = "$altctrl", key = "U", action = "exec", command = 'echo " U "' },
	{ mods = "$altctrl", key = "V", action = "exec", command = 'echo " V "' },
	{ mods = "$altctrl", key = "W", action = "exec", command = 'echo " W "' },
	{ mods = "$altctrl", key = "X", action = "exec", command = 'echo " X "' },
	{ mods = "$altctrl", key = "Y", action = "exec", command = 'echo " Y "' },
	{ mods = "$altctrl", key = "Z", action = "exec", command = 'echo " Z "' },

	-- -----------------------------------------------------
	-- Special Keys
	-- -----------------------------------------------------
	{ mods = "$altctrl", key = "$escape", action = "exec", command = 'echo " escape "' },
	{ mods = "$altctrl", key = "$backspace", action = "exec", command = 'echo " backspace "' },
	{ mods = "$altctrl", key = "$enter", action = "exec", command = 'echo " enter "' },
	{ mods = "$altctrl", key = "$backtick", action = "exec", command = 'echo " backtick "' },
	{ mods = "$altctrl", key = "$hyphen", action = "exec", command = 'echo " hyphen "' },
	{ mods = "$altctrl", key = "$equal", action = "exec", command = 'echo " equal "' },
	{ mods = "$altctrl", key = "$comma", action = "exec", command = 'echo " comma "' },
	{ mods = "$altctrl", key = "$period", action = "exec", command = 'echo " period "' },
	{ mods = "$altctrl", key = "$slash", action = "exec", command = 'echo " slash "' },
	{ mods = "$altctrl", key = "$quote", action = "exec", command = 'echo " quote "' },
	{ mods = "$altctrl", key = "$semicolon", action = "exec", command = 'echo " semicolon "' },
	{ mods = "$altctrl", key = "$backslash", action = "exec", command = 'echo " backslash "' },
	{ mods = "$altctrl", key = "$left_bracket", action = "exec", command = 'echo " left_bracket "' },
	{ mods = "$altctrl", key = "$right_bracket", action = "exec", command = 'echo " right_bracket "' },
	{ mods = "$altctrl", key = "$space", action = "exec", command = 'echo " space "' },
	{ mods = "$altctrl", key = "$delete", action = "exec", command = 'echo " delete "' },

	-- -----------------------------------------------------
	-- Function Keys
	-- -----------------------------------------------------
	{ mods = "$altctrl", key = "F1", action = "exec", command = 'echo " F1 "' },
	{ mods = "$altctrl", key = "F2", action = "exec", command = 'echo " F2 "' },
	{ mods = "$altctrl", key = "F3", action = "exec", command = 'echo " F3 "' },
	{ mods = "$altctrl", key = "F4", action = "exec", command = 'echo " F4 "' },
	{ mods = "$altctrl", key = "F5", action = "exec", command = 'echo " F5 "' },
	{ mods = "$altctrl", key = "F6", action = "exec", command = 'echo " F6 "' },
	{ mods = "$altctrl", key = "F7", action = "exec", command = 'echo " F7 "' },
	{ mods = "$altctrl", key = "F8", action = "exec", command = 'echo " F8 "' },
	{ mods = "$altctrl", key = "F9", action = "exec", command = 'echo " F9 "' },
	{ mods = "$altctrl", key = "F10", action = "exec", command = 'echo " F10 "' },
	{ mods = "$altctrl", key = "F11", action = "exec", command = 'echo " F11 "' },
	{ mods = "$altctrl", key = "F12", action = "exec", command = 'echo " F12 "' },
}
