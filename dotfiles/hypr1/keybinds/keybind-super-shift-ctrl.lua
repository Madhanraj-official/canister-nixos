-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- SUPERSHIFTCTRL BINDS (NO LOOP / HARD CODED)
-- =========================================================

hl.config.bind = {

    -- -----------------------------------------------------
    -- NUMBERS
    -- -----------------------------------------------------
    { mods = "$supershiftctrl", key = "1", action = "exec", command = 'echo "1"' },
    { mods = "$supershiftctrl", key = "2", action = "exec", command = 'echo "2"' },
    { mods = "$supershiftctrl", key = "3", action = "exec", command = 'echo "3"' },
    { mods = "$supershiftctrl", key = "4", action = "exec", command = 'echo "4"' },
    { mods = "$supershiftctrl", key = "5", action = "exec", command = 'echo "5"' },
    { mods = "$supershiftctrl", key = "6", action = "exec", command = 'echo "6"' },
    { mods = "$supershiftctrl", key = "7", action = "exec", command = 'echo "7"' },
    { mods = "$supershiftctrl", key = "8", action = "exec", command = 'echo "8"' },
    { mods = "$supershiftctrl", key = "9", action = "exec", command = 'echo "9"' },
    { mods = "$supershiftctrl", key = "0", action = "exec", command = 'echo "0"' },

    -- -----------------------------------------------------
    -- ALPHABETS
    -- -----------------------------------------------------
    { mods = "$supershiftctrl", key = "A", action = "exec", command = 'echo "A"' },
    { mods = "$supershiftctrl", key = "B", action = "exec", command = 'echo "B"' },
    { mods = "$supershiftctrl", key = "C", action = "exec", command = 'echo "C"' },
    { mods = "$supershiftctrl", key = "D", action = "exec", command = 'echo "D"' },
    { mods = "$supershiftctrl", key = "E", action = "exec", command = 'echo "E"' },
    { mods = "$supershiftctrl", key = "F", action = "exec", command = 'echo "F"' },
    { mods = "$supershiftctrl", key = "G", action = "exec", command = 'echo "G"' },
    { mods = "$supershiftctrl", key = "H", action = "exec", command = 'echo "H"' },
    { mods = "$supershiftctrl", key = "I", action = "exec", command = 'echo "I"' },
    { mods = "$supershiftctrl", key = "J", action = "exec", command = 'echo "J"' },
    { mods = "$supershiftctrl", key = "K", action = "exec", command = 'echo "K"' },
    { mods = "$supershiftctrl", key = "L", action = "exec", command = 'echo "L"' },
    { mods = "$supershiftctrl", key = "M", action = "exec", command = 'echo "M"' },
    { mods = "$supershiftctrl", key = "N", action = "exec", command = 'echo "N"' },
    { mods = "$supershiftctrl", key = "O", action = "exec", command = 'echo "O"' },
    { mods = "$supershiftctrl", key = "P", action = "exec", command = 'echo "P"' },
    { mods = "$supershiftctrl", key = "Q", action = "exec", command = 'echo "Q"' },
    { mods = "$supershiftctrl", key = "R", action = "exec", command = 'echo "R"' },
    { mods = "$supershiftctrl", key = "S", action = "exec", command = 'echo "S"' },
    { mods = "$supershiftctrl", key = "T", action = "exec", command = 'echo "T"' },
    { mods = "$supershiftctrl", key = "U", action = "exec", command = 'echo "U"' },
    { mods = "$supershiftctrl", key = "V", action = "exec", command = 'echo "V"' },
    { mods = "$supershiftctrl", key = "W", action = "exec", command = 'echo "W"' },
    { mods = "$supershiftctrl", key = "X", action = "exec", command = 'echo "X"' },
    { mods = "$supershiftctrl", key = "Y", action = "exec", command = 'echo "Y"' },
    { mods = "$supershiftctrl", key = "Z", action = "exec", command = 'echo "Z"' },

    -- -----------------------------------------------------
    -- SPECIAL KEYS
    -- -----------------------------------------------------
    { mods = "$supershiftctrl", key = "$escape", action = "exec", command = 'echo "escape"' },
    { mods = "$supershiftctrl", key = "$backspace", action = "exec", command = 'echo "backspace"' },
    { mods = "$supershiftctrl", key = "$enter", action = "exec", command = 'echo "enter"' },
    { mods = "$supershiftctrl", key = "$backtick", action = "exec", command = 'echo "backtick"' },

    { mods = "$supershiftctrl", key = "$hyphen", action = "exec", command = 'echo "hyphen"' },
    { mods = "$supershiftctrl", key = "$equal", action = "exec", command = 'echo "equal"' },
    { mods = "$supershiftctrl", key = "$comma", action = "exec", command = 'echo "comma"' },
    { mods = "$supershiftctrl", key = "$period", action = "exec", command = 'echo "period"' },
    { mods = "$supershiftctrl", key = "$slash", action = "exec", command = 'echo "slash"' },
    { mods = "$supershiftctrl", key = "$quote", action = "exec", command = 'echo "quote"' },
    { mods = "$supershiftctrl", key = "$semicolon", action = "exec", command = 'echo "semicolon"' },
    { mods = "$supershiftctrl", key = "$backslash", action = "exec", command = 'echo "backslash"' },
    { mods = "$supershiftctrl", key = "$left_bracket", action = "exec", command = 'echo "left_bracket"' },
    { mods = "$supershiftctrl", key = "$right_bracket", action = "exec", command = 'echo "right_bracket"' },
    { mods = "$supershiftctrl", key = "$space", action = "exec", command = 'echo "space"' },
    { mods = "$supershiftctrl", key = "$delete", action = "exec", command = 'echo "delete"' },

    -- -----------------------------------------------------
    -- FUNCTION KEYS
    -- -----------------------------------------------------
    { mods = "$supershiftctrl", key = "F1", action = "exec", command = 'echo "F1"' },
    { mods = "$supershiftctrl", key = "F2", action = "exec", command = 'echo "F2"' },
    { mods = "$supershiftctrl", key = "F3", action = "exec", command = 'echo "F3"' },
    { mods = "$supershiftctrl", key = "F4", action = "exec", command = 'echo "F4"' },
    { mods = "$supershiftctrl", key = "F5", action = "exec", command = 'echo "F5"' },
    { mods = "$supershiftctrl", key = "F6", action = "exec", command = 'echo "F6"' },
    { mods = "$supershiftctrl", key = "F7", action = "exec", command = 'echo "F7"' },
    { mods = "$supershiftctrl", key = "F8", action = "exec", command = 'echo "F8"' },
    { mods = "$supershiftctrl", key = "F9", action = "exec", command = 'echo "F9"' },
    { mods = "$supershiftctrl", key = "F10", action = "exec", command = 'echo "F10"' },
    { mods = "$supershiftctrl", key = "F11", action = "exec", command = 'echo "F11"' },
    { mods = "$supershiftctrl", key = "F12", action = "exec", command = 'echo "F12"' },

}