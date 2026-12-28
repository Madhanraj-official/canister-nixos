return {
	---------------------------------------------------------------------------
	-- DIFF VIEW (PR / HISTORY / FILE DIFFS)
	---------------------------------------------------------------------------
	{
		"sindrets/diffview.nvim",

		cmd = { "DiffviewOpen", "DiffviewFileHistory" },

		keys = function()
			local diffview = require("diffview")
			local k = require("config.keymaps").Diffview

			return {
				{
					k.prefix .. k.open.key,
					"<cmd>DiffviewOpen<cr>",
					mode = k.open.modes,
					desc = k.open.description,
				},

				{
					k.prefix .. k.close.key,
					"<cmd>DiffviewClose<cr>",
					mode = k.close.modes,
					desc = k.close.description,
				},

				{
					k.prefix .. k.file_history.key,
					"<cmd>DiffviewFileHistory<cr>",
					mode = k.file_history.modes,
					desc = k.file_history.description,
				},

				{
					k.prefix .. k.project_history.key,
					"<cmd>DiffviewFileHistory %<cr>",
					mode = k.project_history.modes,
					desc = k.project_history.description,
				},

				{
					k.prefix .. k.refresh.key,
					function()
						diffview.refresh()
					end,
					mode = k.refresh.modes,
					desc = k.refresh.description,
				},

				{
					k.prefix .. k.file_panel.key,
					function()
						diffview.toggle_files()
					end,
					mode = k.file_panel.modes,
					desc = k.file_panel.description,
				},
			}
		end,

		config = function()
			require("diffview").setup({})
		end,
	},
}
