-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- ALT + SHIFT + CTRL BINDS
-- =========================================================

hl.config.bind = {

    -- -----------------------------------------------------
    -- NUMBERS
    -- -----------------------------------------------------
    { mods = "$altshiftctrl", key = "1", action = "exec", command = 'echo "1"' },
    { mods = "$altshiftctrl", key = "2", action = "exec", command = 'echo "2"' },
    { mods = "$altshiftctrl", key = "3", action = "exec", command = 'echo "3"' },
    { mods = "$altshiftctrl", key = "4", action = "exec", command = 'echo "4"' },
    { mods = "$altshiftctrl", key = "5", action = "exec", command = 'echo "5"' },
    { mods = "$altshiftctrl", key = "6", action = "exec", command = 'echo "6"' },
    { mods = "$altshiftctrl", key = "7", action = "exec", command = 'echo "7"' },
    { mods = "$altshiftctrl", key = "8", action = "exec", command = 'echo "8"' },
    { mods = "$altshiftctrl", key = "9", action = "exec", command = 'echo "9"' },
    { mods = "$altshiftctrl", key = "0", action = "exec", command = 'echo "0"' },

    -- -----------------------------------------------------
    -- ALPHABETS
    -- -----------------------------------------------------
    { mods = "$altshiftctrl", key = "A", action = "exec", command = 'echo "A"' },
    { mods = "$altshiftctrl", key = "B", action = "exec", command = 'echo "B"' },
    { mods = "$altshiftctrl", key = "C", action = "exec", command = 'echo "C"' },
    { mods = "$altshiftctrl", key = "D", action = "exec", command = 'echo "D"' },
    { mods = "$altshiftctrl", key = "E", action = "exec", command = 'echo "E"' },
    { mods = "$altshiftctrl", key = "F", action = "exec", command = 'echo "F"' },
    { mods = "$altshiftctrl", key = "G", action = "exec", command = 'echo "G"' },
    { mods = "$altshiftctrl", key = "H", action = "exec", command = 'echo "H"' },
    { mods = "$altshiftctrl", key = "I", action = "exec", command = 'echo "I"' },
    { mods = "$altshiftctrl", key = "J", action = "exec", command = 'echo "J"' },
    { mods = "$altshiftctrl", key = "K", action = "exec", command = 'echo "K"' },
    { mods = "$altshiftctrl", key = "L", action = "exec", command = 'echo "L"' },
    { mods = "$altshiftctrl", key = "M", action = "exec", command = 'echo "M"' },
    { mods = "$altshiftctrl", key = "N", action = "exec", command = 'echo "N"' },
    { mods = "$altshiftctrl", key = "O", action = "exec", command = 'echo "O"' },
    { mods = "$altshiftctrl", key = "P", action = "exec", command = 'echo "P"' },
    { mods = "$altshiftctrl", key = "Q", action = "exec", command = 'echo "Q"' },
    { mods = "$altshiftctrl", key = "R", action = "exec", command = 'echo "R"' },
    { mods = "$altshiftctrl", key = "S", action = "exec", command = 'echo "S"' },
    { mods = "$altshiftctrl", key = "T", action = "exec", command = 'echo "T"' },
    { mods = "$altshiftctrl", key = "U", action = "exec", command = 'echo "U"' },
    { mods = "$altshiftctrl", key = "V", action = "exec", command = 'echo "V"' },
    { mods = "$altshiftctrl", key = "W", action = "exec", command = 'echo "W"' },
    { mods = "$altshiftctrl", key = "X", action = "exec", command = 'echo "X"' },
    { mods = "$altshiftctrl", key = "Y", action = "exec", command = 'echo "Y"' },
    { mods = "$altshiftctrl", key = "Z", action = "exec", command = 'echo "Z"' },

    -- -----------------------------------------------------
    -- SPECIAL KEYS
    -- -----------------------------------------------------
    { mods = "$altshiftctrl", key = "$escape", action = "exec", command = 'echo "escape"' },
    { mods = "$altshiftctrl", key = "$backspace", action = "exec", command = 'echo "backspace"' },
    { mods = "$altshiftctrl", key = "$enter", action = "exec", command = 'echo "enter"' },
    { mods = "$altshiftctrl", key = "$backtick", action = "exec", command = 'echo "backtick"' },

    { mods = "$altshiftctrl", key = "$hyphen", action = "exec", command = 'echo "hyphen"' },
    { mods = "$altshiftctrl", key = "$equal", action = "exec", command = 'echo "equal"' },
    { mods = "$altshiftctrl", key = "$comma", action = "exec", command = 'echo "comma"' },
    { mods = "$altshiftctrl", key = "$period", action = "exec", command = 'echo "period"' },
    { mods = "$altshiftctrl", key = "$slash", action = "exec", command = 'echo "slash"' },
    { mods = "$altshiftctrl", key = "$quote", action = "exec", command = 'echo "quote"' },
    { mods = "$altshiftctrl", key = "$semicolon", action = "exec", command = 'echo "semicolon"' },
    { mods = "$altshiftctrl", key = "$backslash", action = "exec", command = 'echo "backslash"' },
    { mods = "$altshiftctrl", key = "$left_bracket", action = "exec", command = 'echo "left_bracket"' },
    { mods = "$altshiftctrl", key = "$right_bracket", action = "exec", command = 'echo "right_bracket"' },
    { mods = "$altshiftctrl", key = "$space", action = "exec", command = 'echo "space"' },
    { mods = "$altshiftctrl", key = "$delete", action = "exec", command = 'echo "delete"' },

    -- -----------------------------------------------------
    -- FUNCTION KEYS
    -- -----------------------------------------------------
    { mods = "$altshiftctrl", key = "F1", action = "exec", command = 'echo "F1"' },
    { mods = "$altshiftctrl", key = "F2", action = "exec", command = 'echo "F2"' },
    { mods = "$altshiftctrl", key = "F3", action = "exec", command = 'echo "F3"' },
    { mods = "$altshiftctrl", key = "F4", action = "exec", command = 'echo "F4"' },
    { mods = "$altshiftctrl", key = "F5", action = "exec", command = 'echo "F5"' },
    { mods = "$altshiftctrl", key = "F6", action = "exec", command = 'echo "F6"' },
    { mods = "$altshiftctrl", key = "F7", action = "exec", command = 'echo "F7"' },
    { mods = "$altshiftctrl", key = "F8", action = "exec", command = 'echo "F8"' },
    { mods = "$altshiftctrl", key = "F9", action = "exec", command = 'echo "F9"' },
    { mods = "$altshiftctrl", key = "F10", action = "exec", command = 'echo "F10"' },
    { mods = "$altshiftctrl", key = "F11", action = "exec", command = 'echo "F11"' },
    { mods = "$altshiftctrl", key = "F12", action = "exec", command = 'echo "F12"' },
}