-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- SUPER + SCROLL → WORKSPACE NAVIGATION
-- =========================================================

hl.config.bind = {

    { mods = "$super", key = "mouse_down", action = "workspace", arg = "e+1" },
    { mods = "$super", key = "mouse_up",   action = "workspace", arg = "e-1" },

    -- =====================================================
    -- SUPER + MOUSE DRAG → WINDOW CONTROL
    -- =====================================================

    { mods = "$super", mouse = "left",  action = "movewindow" },
    { mods = "$super", mouse = "right", action = "resizewindow" },
}