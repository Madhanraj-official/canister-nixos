return {
	---------------------------------------------------------------------------
	-- GITHUB (ISSUES / PRs)
	---------------------------------------------------------------------------
	{
		"pwntester/octo.nvim",

		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope.nvim",
			"nvim-tree/nvim-web-devicons",
		},

		cmd = "Octo",

		keys = function()
			local octo = require("octo")
			local k = require("config.keymaps").Octo

			return {
				{
					k.prefix .. k.issues.key,
					"<cmd>Octo issue list<cr>",
					mode = k.issues.modes,
					desc = k.issues.description,
				},

				{
					k.prefix .. k.prs.key,
					"<cmd>Octo pr list<cr>",
					mode = k.prs.modes,
					desc = k.prs.description,
				},

				{
					k.prefix .. k.review.key,
					"<cmd>Octo pr review<cr>",
					mode = k.review.modes,
					desc = k.review.description,
				},

				{
					k.prefix .. k.checkout_pr.key,
					"<cmd>Octo pr checkout<cr>",
					mode = k.checkout_pr.modes,
					desc = k.checkout_pr.description,
				},

				{
					k.prefix .. k.comments.key,
					"<cmd>Octo comment show<cr>",
					mode = k.comments.modes,
					desc = k.comments.description,
				},

				{
					k.prefix .. k.search.key,
					"<cmd>Octo search<cr>",
					mode = k.search.modes,
					desc = k.search.description,
				},

				{
					k.prefix .. k.actions.key,
					"<cmd>Octo actions<cr>",
					mode = k.actions.modes,
					desc = k.actions.description,
				},
			}
		end,

		config = function()
			require("octo").setup()
		end,
	},
}
