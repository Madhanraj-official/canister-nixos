return {
	---------------------------------------------------------------------------
	-- TODO HIGHLIGHTING
	---------------------------------------------------------------------------
	{
		"folke/todo-comments.nvim",

		dependencies = {
			"nvim-lua/plenary.nvim",
		},

		event = "BufReadPost",

		keys = function()
			local todo = require("todo-comments")
			local telescope = require("telescope").extensions
			local k = require("config.keymaps").TodoComments

			return {
				{
					k.prefix .. k.todo.key,
					function()
						telescope.todo_comments.todo()
					end,
					mode = k.todo.modes,
					desc = k.todo.description,
				},

				{
					k.prefix .. k.quickfix.key,
					"<cmd>TodoQuickFix<CR>",
					mode = k.quickfix.modes,
					desc = k.quickfix.description,
				},

				{
					k.prefix .. k.loclist.key,
					"<cmd>TodoLocList<CR>",
					mode = k.loclist.modes,
					desc = k.loclist.description,
				},

				{
					k.prefix .. k.next.key,
					function()
						require("todo-comments").jump_next()
					end,
					mode = k.next.modes,
					desc = k.next.description,
				},

				{
					k.prefix .. k.prev.key,
					function()
						require("todo-comments").jump_prev()
					end,
					mode = k.prev.modes,
					desc = k.prev.description,
				},
			}
		end,

		opts = {},
	},
}
