return {
	---------------------------------------------------------------------------
	-- COMMENTS
	---------------------------------------------------------------------------
	{
		"numToStr/Comment.nvim",
		event = "VeryLazy",

		keys = function()
			local api = require("Comment.api")
			local k = require("config.keymaps").Comment

			return {
				{
					k.toggle_line.key,
					function()
						api.toggle.linewise.current()
					end,
					mode = k.toggle_line.modes,
					desc = k.toggle_line.description,
				},

				{
					k.toggle_block.key,
					function()
						api.toggle.blockwise.current()
					end,
					mode = k.toggle_block.modes,
					desc = k.toggle_block.description,
				},

				{
					k.toggle_visual.key,
					function()
						local esc = vim.api.nvim_replace_termcodes("<ESC>", true, false, true)
						vim.api.nvim_feedkeys(esc, "nx", false)

						api.toggle.linewise(vim.fn.visualmode())
					end,
					mode = k.toggle_visual.modes,
					desc = k.toggle_visual.description,
				},
			}
		end,

		opts = {},
	},
}
