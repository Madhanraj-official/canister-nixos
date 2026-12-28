-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- VARIABLES (kept for reference only)
-- =========================================================

-- $scriptsDir = $HOME/.config/hypr1/scripts
-- $fullmenu = $scriptsDir/fullmenu

-- =========================================================
-- SUPER BINDS (FULL HARD CODED)
-- =========================================================

hl.config.bind = {

    -- -----------------------------------------------------
    -- WORKSPACES (NUMBERS)
    -- -----------------------------------------------------
    { mods = "$super", key = "1", action = "workspace", arg = "1" },
    { mods = "$super", key = "2", action = "workspace", arg = "2" },
    { mods = "$super", key = "3", action = "workspace", arg = "3" },
    { mods = "$super", key = "4", action = "workspace", arg = "4" },
    { mods = "$super", key = "5", action = "workspace", arg = "5" },
    { mods = "$super", key = "6", action = "workspace", arg = "6" },
    { mods = "$super", key = "7", action = "workspace", arg = "7" },
    { mods = "$super", key = "8", action = "workspace", arg = "8" },
    { mods = "$super", key = "9", action = "workspace", arg = "9" },
    { mods = "$super", key = "0", action = "workspace", arg = "10" },

    -- -----------------------------------------------------
    -- APPS (ALPHABETS)
    -- -----------------------------------------------------
    { mods = "$super", key = "A", action = "exec", command = "android-studio" },
    { mods = "$super", key = "B", action = "exec", command = "midori" },
    { mods = "$super", key = "C", action = "exec", command = 'echo "C"' },
    {
        mods = "$super",
        key = "D",
        action = "exec",
        command = "~/.config/hypr/scripts/app-lancher.sh"
    },
    { mods = "$super", key = "E", action = "exec", command = "code" },
    { mods = "$super", key = "F", action = "exec", command = "thunar" },
    { mods = "$super", key = "G", action = "exec", command = "scrcpy" },
    { mods = "$super", key = "H", action = "exec", command = 'echo "H"' },
    { mods = "$super", key = "I", action = "exec", command = "insomnia" },
    { mods = "$super", key = "J", action = "exec", command = 'echo "J"' },
    { mods = "$super", key = "K", action = "exec", command = 'echo "K"' },
    { mods = "$super", key = "L", action = "exec", command = 'echo "L"' },
    {
        mods = "$super",
        key = "M",
        action = "exec",
        command = "brave --ozone-platform=wayland"
    },
    { mods = "$super", key = "N", action = "exec", command = 'echo "N"' },
    { mods = "$super", key = "O", action = "exec", command = 'echo "O"' },
    { mods = "$super", key = "P", action = "exec", command = 'echo "P"' },
    { mods = "$super", key = "Q", action = "exec", command = 'echo "Q"' },
    { mods = "$super", key = "R", action = "exec", command = 'echo "R"' },
    { mods = "$super", key = "S", action = "exec", command = "spotify" },
    { mods = "$super", key = "T", action = "exec", command = 'echo "T"' },
    { mods = "$super", key = "U", action = "exec", command = 'echo "U"' },
    { mods = "$super", key = "V", action = "exec", command = 'echo "V"' },
    { mods = "$super", key = "W", action = "exec", command = "webstorm" },
    { mods = "$super", key = "X", action = "exec", command = 'echo "X"' },
    { mods = "$super", key = "Y", action = "exec", command = 'echo "Y"' },
    { mods = "$super", key = "Z", action = "exec", command = 'echo "Z"' },

    -- -----------------------------------------------------
    -- SPECIAL KEYS
    -- -----------------------------------------------------
    { mods = "$super", key = "$escape", action = "killactive" },
    { mods = "$super", key = "$backspace", action = "exec", command = "hyprlock" },
    { mods = "$super", key = "$enter", action = "exec", command = "foot" },
    {
        mods = "$super",
        key = "$backtick",
        action = "togglespecialworkspace",
        arg = "magic"
    },

    { mods = "$super", key = "$hyphen", action = "exec", command = 'echo "hyphen"' },
    { mods = "$super", key = "$equal", action = "exec", command = 'echo "equal"' },
    { mods = "$super", key = "$comma", action = "exec", command = 'echo "comma"' },
    { mods = "$super", key = "$period", action = "exec", command = 'echo "period"' },
    { mods = "$super", key = "$slash", action = "exec", command = 'echo "slash"' },
    { mods = "$super", key = "$quote", action = "exec", command = 'echo "quote"' },
    { mods = "$super", key = "$semicolon", action = "exec", command = 'echo "semicolon"' },
    { mods = "$super", key = "$backslash", action = "exec", command = 'echo "backslash"' },
    { mods = "$super", key = "$left_bracket", action = "exec", command = 'echo "left_bracket"' },
    { mods = "$super", key = "$right_bracket", action = "exec", command = 'echo "right_bracket"' },
    { mods = "$super", key = "$space", action = "exec", command = 'echo "space"' },

    {
        mods = "$super",
        key = "$delete",
        action = "exec",
        command = "~/.config/hypr/scripts/power.sh"
    },

    { mods = "$super", key = "$tab", action = "togglefloating" },

    -- -----------------------------------------------------
    -- FUNCTION KEYS
    -- -----------------------------------------------------
    { mods = "$super", key = "F1", action = "exec", command = "nautilus" },
    { mods = "$super", key = "F9", action = "exec", command = 'echo "F9"' },
    { mods = "$super", key = "F10", action = "exec", command = 'echo "F10"' },
    { mods = "$super", key = "F11", action = "exec", command = 'echo "F11"' },
    { mods = "$super", key = "F12", action = "exec", command = 'echo "F12"' },

}