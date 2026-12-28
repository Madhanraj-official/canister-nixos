return {
	{
		"dmmulroy/tsc.nvim",
		ft = { "typescript", "javascript" },

		keys = function()
			local k = require("config.keymaps").TS

			return {
				{
					k.prefix .. k.check.key,
					"<cmd>TSC<cr>",
					desc = k.check.description,
				},
				{
					k.prefix .. k.open.key,
					"<cmd>TSCOpen<cr>",
					desc = k.open.description,
				},
			}
		end,
	},
	{
		"pmizio/typescript-tools.nvim",
		ft = { "javascript", "typescript", "typescriptreact", "javascriptreact" },
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			require("typescript-tools").setup({})
		end,
	},

	{
		"vuki656/package-info.nvim",
		ft = { "json" },
		config = function()
			require("package-info").setup()
		end,
	},
	{
		"windwp/nvim-ts-autotag",
		event = "InsertEnter",
	},
}
