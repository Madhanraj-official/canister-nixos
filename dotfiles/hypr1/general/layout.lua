-- =========================================================
-- LAYOUT SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/key.conf")

-- =========================================================
-- LAYOUT KEYBINDS
-- =========================================================

-- Switch to Master Layout
-- hl.bind("$supershift", "M", "layout", "master")

-- Switch to Dwindle Layout
-- hl.bind("$supershift", "D", "layout", "dwindle")

-- Toggle Floating Layout
-- hl.bind("$supershift", "H", "togglefloating")

-- Toggle Fullscreen Layout
-- hl.bind("$supershift", "F", "fullscreen")

-- Switch to Stack Layout
-- hl.bind("$supershift", "S", "layout", "stack")

-- Switch to Monocle Layout
-- hl.bind("$supershift", "I", "layout", "monocle")

-- Switch to Tabbed Layout
-- hl.bind("$supershift", "T", "layout", "tabbed")

-- =========================================================
-- MASTER LAYOUT
-- =========================================================

hl.config.master = {

	size = 60,

	new_is_master = false,

	gaps_increase_factor = 1.05,
}

-- =========================================================
-- DWINDLE LAYOUT
-- =========================================================

hl.config.dwindle = {

	size = 60,

	spiral_factor = 1.05,
}

-- =========================================================
-- STACK LAYOUT
-- =========================================================

hl.config.stack = {

	new_is_master = false,
}

-- =========================================================
-- MONOCLE LAYOUT
-- =========================================================

hl.config.monocle = {

	full_screen = true,
}

-- =========================================================
-- TABBED LAYOUT
-- =========================================================

hl.config.tabbed = {

	tab_bar_height = 30,

	tab_bar_position = "top",

	tab_width = 100,
}

-- =========================================================
-- FLOATING WINDOW SETTINGS
-- =========================================================

hl.config.floating = {

	border_size = 2,

	border_color = "rgba(80, 80, 80, 1.0)",

	rounding = 10,
}
