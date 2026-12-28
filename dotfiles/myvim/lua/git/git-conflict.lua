return {
	---------------------------------------------------------------------------
	-- CONFLICT RESOLUTION
	---------------------------------------------------------------------------
	{
		"akinsho/git-conflict.nvim",
		event = "BufReadPre",

		keys = function()
			local gc = require("git-conflict")
			local k = require("config.keymaps").GitConflict

			return {
				{
					k.prefix .. k.next.key,
					function()
						gc.nav_next()
					end,
					mode = k.next.modes,
					desc = k.next.description,
				},

				{
					k.prefix .. k.prev.key,
					function()
						gc.nav_prev()
					end,
					mode = k.prev.modes,
					desc = k.prev.description,
				},

				{
					k.prefix .. k.choose_ours.key,
					function()
						gc.choose_ours()
					end,
					mode = k.choose_ours.modes,
					desc = k.choose_ours.description,
				},

				{
					k.prefix .. k.choose_theirs.key,
					function()
						gc.choose_theirs()
					end,
					mode = k.choose_theirs.modes,
					desc = k.choose_theirs.description,
				},

				{
					k.prefix .. k.choose_both.key,
					function()
						gc.choose_both()
					end,
					mode = k.choose_both.modes,
					desc = k.choose_both.description,
				},

				{
					k.prefix .. k.choose_none.key,
					function()
						gc.choose_none()
					end,
					mode = k.choose_none.modes,
					desc = k.choose_none.description,
				},
			}
		end,

		config = function()
			require("git-conflict").setup({
				default_mappings = true,
				disable_diagnostics = false,
			})
		end,
	},
}
