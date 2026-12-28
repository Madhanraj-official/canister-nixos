-- =========================================================
-- GROUP SETTINGS
-- =========================================================

hl.config.group = {

	insert_after_current = true,
	focus_removed_window = true,

	col = {

		border_active = "rgba(b3ff1aee)",
		border_inactive = "rgba(b3ff1aee)",

		border_locked_active = "rgba(b3ff1aee)",
		border_locked_inactive = "rgba(b3ff1aee)",
	},

	-- =====================================================
	-- GROUPBAR SETTINGS
	-- =====================================================

	groupbar = {

		enabled = true,

		font_family = "Empty",
		font_size = 9,

		gradients = true,
		height = 14,

		stacked = false,
		priority = 3,

		render_titles = true,
		scrolling = true,

		text_color = "rgba(b3ff1aee)",

		col = {

			active = "rgba(b3ff1aee)",
			inactive = "rgba(b3ff1aee)",

			locked_active = "rgba(b3ff1aee)",
			locked_inactive = "rgba(b3ff1aee)",
		},
	},
}

-- =========================================================
-- SOURCES
-- =========================================================

hl.source("~/.config/hypr/general/input.conf")

-- hl.source("~/.config/hypr/layout.conf")
