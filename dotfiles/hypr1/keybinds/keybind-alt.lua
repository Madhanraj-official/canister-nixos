-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- ALT WORKSPACE MOVES
-- =========================================================

hl.config.bind = {

    -- Workspaces (move active window)
    { mods = "$alt", key = "1", action = "movetoworkspace", arg = "1" },
    { mods = "$alt", key = "2", action = "movetoworkspace", arg = "2" },
    { mods = "$alt", key = "3", action = "movetoworkspace", arg = "3" },
    { mods = "$alt", key = "4", action = "movetoworkspace", arg = "4" },
    { mods = "$alt", key = "5", action = "movetoworkspace", arg = "5" },
    { mods = "$alt", key = "6", action = "movetoworkspace", arg = "6" },
    { mods = "$alt", key = "7", action = "movetoworkspace", arg = "7" },
    { mods = "$alt", key = "8", action = "movetoworkspace", arg = "8" },
    { mods = "$alt", key = "9", action = "movetoworkspace", arg = "9" },
    { mods = "$alt", key = "0", action = "movetoworkspace", arg = "10" },

    -- =====================================================
    -- SPECIAL KEYS
    -- =====================================================

    { mods = "$alt", key = "$escape", action = "exec", command = 'echo "escape"' },
    { mods = "$alt", key = "$backspace", action = "exec", command = "hyprlock" },
    { mods = "$alt", key = "$backtick", action = "togglespecialworkspace", arg = "dev" },

    { mods = "$alt", key = "$hyphen", action = "exec", command = 'echo "hyphen"' },
    { mods = "$alt", key = "$equal", action = "exec", command = 'echo "equal"' },
    { mods = "$alt", key = "$comma", action = "exec", command = 'echo "comma"' },
    { mods = "$alt", key = "$period", action = "exec", command = 'echo "period"' },
    { mods = "$alt", key = "$slash", action = "exec", command = 'echo "slash"' },
    { mods = "$alt", key = "$quote", action = "exec", command = 'echo "quote"' },
    { mods = "$alt", key = "$semicolon", action = "exec", command = 'echo "semicolon"' },
    { mods = "$alt", key = "$backslash", action = "exec", command = 'echo "backslash"' },
    { mods = "$alt", key = "$left_bracket", action = "exec", command = 'echo "left_bracket"' },
    { mods = "$alt", key = "$right_bracket", action = "exec", command = 'echo "right_bracket"' },

    { mods = "$alt", key = "$space", action = "exec", command = 'echo "space"' },
    { mods = "$alt", key = "$delete", action = "exit" },

    -- =====================================================
    -- FUNCTION KEYS
    -- =====================================================

    { mods = "$alt", key = "F1", action = "exec", command = 'echo "F1"' },
    { mods = "$alt", key = "F2", action = "exec", command = 'echo "F2"' },
    { mods = "$alt", key = "F3", action = "exec", command = 'echo "F3"' },
    { mods = "$alt", key = "F4", action = "exec", command = 'echo "F4"' },
    { mods = "$alt", key = "F5", action = "exec", command = 'echo "F5"' },
    { mods = "$alt", key = "F6", action = "exec", command = 'echo "F6"' },
    { mods = "$alt", key = "F7", action = "exec", command = 'echo "F7"' },
    { mods = "$alt", key = "F8", action = "exec", command = 'echo "F8"' },
    { mods = "$alt", key = "F9", action = "exec", command = 'echo "F9"' },
    { mods = "$alt", key = "F10", action = "exec", command = 'echo "F10"' },
    { mods = "$alt", key = "F11", action = "exec", command = 'echo "F11"' },
    { mods = "$alt", key = "F12", action = "exec", command = 'echo "F12"' },
}