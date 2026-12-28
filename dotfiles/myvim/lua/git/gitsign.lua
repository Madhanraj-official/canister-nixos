return {

	---------------------------------------------------------------------------
	-- INLINE GIT SIGNS (CORE)
	---------------------------------------------------------------------------
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },

		keys = function()
			local gs = require("gitsigns")
			local k = require("config.keymaps").GitSigns

			return {
				---------------------------------------------------------------------
				-- NAVIGATION
				---------------------------------------------------------------------
				{
					k.prefix .. k.next_hunk.key,
					function()
						gs.nav_hunk("next")
					end,
					mode = k.next_hunk.modes,
					desc = k.next_hunk.description,
				},

				{
					k.prefix .. k.prev_hunk.key,
					function()
						gs.nav_hunk("prev")
					end,
					mode = k.prev_hunk.modes,
					desc = k.prev_hunk.description,
				},

				---------------------------------------------------------------------
				-- STAGING / RESET (MODERN API)
				---------------------------------------------------------------------
				{
					k.prefix .. k.stage_hunk.key,
					function()
						gs.actions.stage_hunk()
					end,
					mode = k.stage_hunk.modes,
					desc = k.stage_hunk.description,
				},

				{
					k.prefix .. k.reset_hunk.key,
					function()
						gs.actions.reset_hunk()
					end,
					mode = k.reset_hunk.modes,
					desc = k.reset_hunk.description,
				},

				{
					k.prefix .. k.stage_buffer.key,
					function()
						gs.actions.stage_buffer()
					end,
					mode = k.stage_buffer.modes,
					desc = k.stage_buffer.description,
				},

				{
					k.prefix .. k.reset_buffer.key,
					function()
						gs.actions.reset_buffer()
					end,
					mode = k.reset_buffer.modes,
					desc = k.reset_buffer.description,
				},

				---------------------------------------------------------------------
				-- INSPECTION
				---------------------------------------------------------------------
				{
					k.prefix .. k.preview_hunk.key,
					function()
						gs.preview_hunk()
					end,
					mode = k.preview_hunk.modes,
					desc = k.preview_hunk.description,
				},

				{
					k.prefix .. k.blame_line.key,
					function()
						gs.blame_line({ full = true })
					end,
					mode = k.blame_line.modes,
					desc = k.blame_line.description,
				},

				{
					k.prefix .. k.diffthis.key,
					function()
						gs.diffthis()
					end,
					mode = k.diffthis.modes,
					desc = k.diffthis.description,
				},

				---------------------------------------------------------------------
				-- UNDO
				---------------------------------------------------------------------
				{
					k.prefix .. k.undo_stage_hunk.key,
					function()
						gs.actions.undo_stage_hunk()
					end,
					mode = k.undo_stage_hunk.modes,
					desc = k.undo_stage_hunk.description,
				},
			}
		end,

		config = function()
			require("gitsigns").setup({
				signs = {
					add = { text = "+" },
					change = { text = "~" },
					delete = { text = "_" },
					topdelete = { text = "‾" },
					changedelete = { text = "~" },
				},
			})
		end,
	},
}
