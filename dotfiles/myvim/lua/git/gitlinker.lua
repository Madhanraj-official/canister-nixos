return {
	---------------------------------------------------------------------------
	-- COPY GIT PERMALINKS
	---------------------------------------------------------------------------
	{
		"linrongbin16/gitlinker.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },

		config = function()
			require("gitlinker").setup()
		end,

		keys = function()
			local gitlinker = require("gitlinker")
			local k = require("config.keymaps").GitLinker

			return {
				{
					k.prefix .. k.yank_file.key,
					function()
						gitlinker.get_buf_range_url("n", { action_callback = gitlinker.actions.copy_to_clipboard })
					end,
					mode = k.yank_file.modes,
					desc = k.yank_file.description,
				},

				{
					k.prefix .. k.yank_line.key,
					function()
						gitlinker.get_buf_range_url("n", { action_callback = gitlinker.actions.copy_to_clipboard })
					end,
					mode = k.yank_line.modes,
					desc = k.yank_line.description,
				},

				{
					k.prefix .. k.yank_range.key,
					function()
						gitlinker.get_buf_range_url("v", { action_callback = gitlinker.actions.copy_to_clipboard })
					end,
					mode = k.yank_range.modes,
					desc = k.yank_range.description,
				},

				{
					k.prefix .. k.open.key,
					function()
						gitlinker.get_buf_range_url("n", { action_callback = gitlinker.actions.open_in_browser })
					end,
					mode = k.open.modes,
					desc = k.open.description,
				},
			}
		end,
	},
}
