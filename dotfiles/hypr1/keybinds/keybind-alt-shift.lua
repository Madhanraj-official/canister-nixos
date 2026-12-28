-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- ALT + SHIFT BINDS
-- =========================================================

hl.config.bind = {

    -- -----------------------------------------------------
    -- NUMBERS
    -- -----------------------------------------------------
    { mods = "$altshift", key = "1", action = "exec", command = 'echo "1"' },
    { mods = "$altshift", key = "2", action = "exec", command = 'echo "2"' },
    { mods = "$altshift", key = "3", action = "exec", command = 'echo "3"' },
    { mods = "$altshift", key = "4", action = "exec", command = 'echo "4"' },
    { mods = "$altshift", key = "5", action = "exec", command = 'echo "5"' },
    { mods = "$altshift", key = "6", action = "exec", command = 'echo "6"' },
    { mods = "$altshift", key = "7", action = "exec", command = 'echo "7"' },
    { mods = "$altshift", key = "8", action = "exec", command = 'echo "8"' },
    { mods = "$altshift", key = "9", action = "exec", command = 'echo "9"' },
    { mods = "$altshift", key = "0", action = "exec", command = 'echo "0"' },

    -- -----------------------------------------------------
    -- ALPHABETS
    -- -----------------------------------------------------
    { mods = "$altshift", key = "A", action = "exec", command = 'echo "A"' },
    { mods = "$altshift", key = "B", action = "exec", command = 'echo "B"' },
    { mods = "$altshift", key = "C", action = "exec", command = 'echo "C"' },
    { mods = "$altshift", key = "D", action = "exec", command = 'echo "D"' },
    { mods = "$altshift", key = "E", action = "exec", command = 'echo "E"' },
    { mods = "$altshift", key = "F", action = "exec", command = 'echo "F"' },
    { mods = "$altshift", key = "G", action = "exec", command = 'echo "G"' },
    { mods = "$altshift", key = "H", action = "exec", command = 'echo "H"' },
    { mods = "$altshift", key = "I", action = "exec", command = 'echo "I"' },
    { mods = "$altshift", key = "J", action = "exec", command = 'echo "J"' },
    { mods = "$altshift", key = "K", action = "exec", command = 'echo "K"' },
    { mods = "$altshift", key = "L", action = "exec", command = 'echo "L"' },
    { mods = "$altshift", key = "M", action = "exec", command = 'echo "M"' },
    { mods = "$altshift", key = "N", action = "exec", command = 'echo "N"' },
    { mods = "$altshift", key = "O", action = "exec", command = 'echo "O"' },
    { mods = "$altshift", key = "P", action = "exec", command = 'echo "P"' },
    { mods = "$altshift", key = "Q", action = "exec", command = 'echo "Q"' },

    { mods = "$altshift", key = "R", action = "exec", command = "hyprctl reload" },

    { mods = "$altshift", key = "S", action = "exec", command = 'echo "S"' },
    { mods = "$altshift", key = "T", action = "exec", command = 'echo "T"' },
    { mods = "$altshift", key = "U", action = "exec", command = 'echo "U"' },
    { mods = "$altshift", key = "V", action = "exec", command = 'echo "V"' },
    { mods = "$altshift", key = "W", action = "exec", command = 'echo "W"' },
    { mods = "$altshift", key = "X", action = "exec", command = 'echo "X"' },
    { mods = "$altshift", key = "Y", action = "exec", command = 'echo "Y"' },
    { mods = "$altshift", key = "Z", action = "exec", command = 'echo "Z"' },

    -- -----------------------------------------------------
    -- SPECIAL KEYS
    -- -----------------------------------------------------
    { mods = "$altshift", key = "$escape", action = "exec", command = 'echo "escape"' },
    { mods = "$altshift", key = "$backspace", action = "exec", command = 'echo "backspace"' },
    { mods = "$altshift", key = "$enter", action = "exec", command = 'echo "enter"' },
    { mods = "$altshift", key = "$backtick", action = "exec", command = 'echo "backtick"' },

    { mods = "$altshift", key = "$hyphen", action = "exec", command = 'echo "hyphen"' },
    { mods = "$altshift", key = "$equal", action = "exec", command = 'echo "equal"' },
    { mods = "$altshift", key = "$comma", action = "exec", command = 'echo "comma"' },
    { mods = "$altshift", key = "$period", action = "exec", command = 'echo "period"' },
    { mods = "$altshift", key = "$slash", action = "exec", command = 'echo "slash"' },
    { mods = "$altshift", key = "$quote", action = "exec", command = 'echo "quote"' },
    { mods = "$altshift", key = "$semicolon", action = "exec", command = 'echo "semicolon"' },
    { mods = "$altshift", key = "$backslash", action = "exec", command = 'echo "backslash"' },
    { mods = "$altshift", key = "$left_bracket", action = "exec", command = 'echo "left_bracket"' },
    { mods = "$altshift", key = "$right_bracket", action = "exec", command = 'echo "right_bracket"' },
    { mods = "$altshift", key = "$space", action = "exec", command = 'echo "space"' },
    { mods = "$altshift", key = "$delete", action = "exec", command = 'echo "delete"' },

    -- -----------------------------------------------------
    -- FUNCTION KEYS
    -- -----------------------------------------------------
    { mods = "$altshift", key = "F1", action = "exec", command = 'echo "F1"' },
    { mods = "$altshift", key = "F2", action = "exec", command = 'echo "F2"' },
    { mods = "$altshift", key = "F3", action = "exec", command = 'echo "F3"' },
    { mods = "$altshift", key = "F4", action = "exec", command = 'echo "F4"' },
    { mods = "$altshift", key = "F5", action = "exec", command = 'echo "F5"' },
    { mods = "$altshift", key = "F6", action = "exec", command = 'echo "F6"' },
    { mods = "$altshift", key = "F7", action = "exec", command = 'echo "F7"' },
    { mods = "$altshift", key = "F8", action = "exec", command = 'echo "F8"' },
    { mods = "$altshift", key = "F9", action = "exec", command = 'echo "F9"' },
    { mods = "$altshift", key = "F10", action = "exec", command = 'echo "F10"' },
    { mods = "$altshift", key = "F11", action = "exec", command = 'echo "F11"' },
    { mods = "$altshift", key = "F12", action = "exec", command = 'echo "F12"' },
}