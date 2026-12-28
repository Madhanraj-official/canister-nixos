return {
	{
		"mikavilpas/yazi.nvim",

		keys = function()
			local k = require("config.keymaps").Yazi

			return {
				{
					k.prefix .. k.open.key,
					"<cmd>Yazi<CR>",
					mode = k.open.modes,
					desc = k.open.description,
				},

				{
					k.prefix .. k.cwd.key,
					"<cmd>Yazi cwd<CR>",
					mode = k.cwd.modes,
					desc = k.cwd.description,
				},

				{
					k.prefix .. k.file.key,
					"<cmd>Yazi toggle<CR>",
					mode = k.file.modes,
					desc = k.file.description,
				},

				{
					k.prefix .. k.toggle.key,
					function()
						require("yazi").yazi()
					end,
					mode = k.toggle.modes,
					desc = k.toggle.description,
				},
			}
		end,

		opts = {},
	},
}
