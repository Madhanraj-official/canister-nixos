-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- SUPERSHIFT BINDS (HARD CODED / FULL)
-- =========================================================

hl.config.bind = {

    -- -----------------------------------------------------
    -- NUMBERS
    -- -----------------------------------------------------
    { mods = "$supershift", key = "1", action = "exec", command = 'echo "1"' },
    { mods = "$supershift", key = "2", action = "exec", command = 'echo "2"' },
    { mods = "$supershift", key = "3", action = "exec", command = 'echo "3"' },
    { mods = "$supershift", key = "4", action = "exec", command = 'echo "4"' },
    { mods = "$supershift", key = "5", action = "exec", command = 'echo "5"' },
    { mods = "$supershift", key = "6", action = "exec", command = 'echo "6"' },
    { mods = "$supershift", key = "7", action = "exec", command = 'echo "7"' },
    { mods = "$supershift", key = "8", action = "exec", command = 'echo "8"' },
    { mods = "$supershift", key = "9", action = "exec", command = 'echo "9"' },
    { mods = "$supershift", key = "0", action = "exec", command = 'echo "0"' },

    -- -----------------------------------------------------
    -- ALPHABETS
    -- -----------------------------------------------------
    { mods = "$supershift", key = "A", action = "exec", command = 'echo "A"' },
    { mods = "$supershift", key = "B", action = "exec", command = 'echo "B"' },
    { mods = "$supershift", key = "C", action = "exec", command = 'echo "C"' },
    -- D (commented out in original)
    { mods = "$supershift", key = "E", action = "exec", command = 'echo "E"' },
    { mods = "$supershift", key = "F", action = "fullscreen" },
    { mods = "$supershift", key = "G", action = "exec", command = 'echo "G"' },
    { mods = "$supershift", key = "H", action = "exec", command = 'echo "H"' },
    { mods = "$supershift", key = "I", action = "exec", command = 'echo "I"' },
    -- J (togglesplit commented out in original)
    { mods = "$supershift", key = "K", action = "exec", command = 'echo "K"' },
    { mods = "$supershift", key = "L", action = "exec", command = 'echo "L"' },
    { mods = "$supershift", key = "M", action = "exec", command = 'echo "M"' },
    { mods = "$supershift", key = "N", action = "exec", command = 'echo "N"' },
    { mods = "$supershift", key = "O", action = "exec", command = 'echo "O"' },
    { mods = "$supershift", key = "P", action = "exec", command = 'echo "P"' },
    { mods = "$supershift", key = "Q", action = "exec", command = 'echo "Q"' },
    { mods = "$supershift", key = "R", action = "exec", command = 'echo "R"' },
    { mods = "$supershift", key = "S", action = "exec", command = 'echo "S"' },
    { mods = "$supershift", key = "T", action = "togglefloating" },
    { mods = "$supershift", key = "U", action = "exec", command = 'echo "U"' },
    { mods = "$supershift", key = "V", action = "exec", command = 'echo "V"' },
    {
        mods = "$supershift",
        key = "W",
        action = "exec",
        command = "~/.config/hypr/wallpaper-engine/slidewall swww wallpaper 15ss"
    },
    { mods = "$supershift", key = "X", action = "exec", command = 'echo "X"' },
    { mods = "$supershift", key = "Y", action = "exec", command = 'echo "Y"' },
    { mods = "$supershift", key = "Z", action = "exec", command = 'echo "Z"' },

    -- -----------------------------------------------------
    -- SPECIAL KEYS
    -- -----------------------------------------------------
    { mods = "$supershift", key = "$escape", action = "exec", command = 'echo "escape"' },
    { mods = "$supershift", key = "$backspace", action = "exec", command = 'echo "backspace"' },
    { mods = "$supershift", key = "$enter", action = "exec", command = "kitty" },
    { mods = "$supershift", key = "$backtick", action = "exec", command = 'echo "backtick"' },

    { mods = "$supershift", key = "$hyphen", action = "exec", command = 'echo "hyphen"' },
    { mods = "$supershift", key = "$equal", action = "exec", command = 'echo "equal"' },
    { mods = "$supershift", key = "$comma", action = "exec", command = 'echo "comma"' },
    { mods = "$supershift", key = "$period", action = "exec", command = 'echo "period"' },
    { mods = "$supershift", key = "$slash", action = "exec", command = 'echo "slash"' },
    { mods = "$supershift", key = "$quote", action = "exec", command = 'echo "quote"' },
    { mods = "$supershift", key = "$semicolon", action = "exec", command = 'echo "semicolon"' },
    { mods = "$supershift", key = "$backslash", action = "exec", command = 'echo "backslash"' },
    { mods = "$supershift", key = "$left_bracket", action = "exec", command = 'echo "left_bracket"' },
    { mods = "$supershift", key = "$right_bracket", action = "exec", command = 'echo "right_bracket"' },
    { mods = "$supershift", key = "$space", action = "exec", command = 'echo "space"' },
    { mods = "$supershift", key = "$delete", action = "exec", command = 'echo "delete"' },

    -- -----------------------------------------------------
    -- FUNCTION KEYS
    -- -----------------------------------------------------
    { mods = "$supershift", key = "F1", action = "exec", command = 'echo "F1"' },
    { mods = "$supershift", key = "F2", action = "exec", command = 'echo "F2"' },
    { mods = "$supershift", key = "F3", action = "exec", command = 'echo "F3"' },
    { mods = "$supershift", key = "F4", action = "exec", command = 'echo "F4"' },
    { mods = "$supershift", key = "F5", action = "exec", command = 'echo "F5"' },
    { mods = "$supershift", key = "F6", action = "exec", command = 'echo "F6"' },
    { mods = "$supershift", key = "F7", action = "exec", command = 'echo "F7"' },
    { mods = "$supershift", key = "F8", action = "exec", command = 'echo "F8"' },
    { mods = "$supershift", key = "F9", action = "exec", command = 'echo "F9"' },
    { mods = "$supershift", key = "F10", action = "exec", command = 'echo "F10"' },
    { mods = "$supershift", key = "F11", action = "exec", command = 'echo "F11"' },
    { mods = "$supershift", key = "F12", action = "exec", command = 'echo "F12"' },
}