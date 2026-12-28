-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- SUPER + ARROWS → FOCUS MOVE
-- =========================================================

hl.config.bind = {

    { mods = "$super", key = "left",  action = "movefocus", arg = "l" },
    { mods = "$super", key = "right", action = "movefocus", arg = "r" },
    { mods = "$super", key = "up",    action = "movefocus", arg = "u" },
    { mods = "$super", key = "down",  action = "movefocus", arg = "d" },

    -- =====================================================
    -- ALT + ARROWS → RESIZE ACTIVE WINDOW
    -- =====================================================

    { mods = "$alt", key = "left",  action = "resizeactive", arg = "-100 0" },
    { mods = "$alt", key = "right", action = "resizeactive", arg = "100 0" },
    { mods = "$alt", key = "up",    action = "resizeactive", arg = "0 -100" },
    { mods = "$alt", key = "down",  action = "resizeactive", arg = "0 100" },
}