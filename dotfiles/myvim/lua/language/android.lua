-- dev_layers.lua

return {
	{
		"iamironz/android-nvim-plugin",

		cmd = { "AndroidRun", "AndroidBuild" },

		keys = function()
			local k = require("config.keymaps").Android

			return {
				{
					k.prefix .. k.build.key,
					"<cmd>AndroidBuild<CR>",
					mode = k.build.modes,
					desc = k.build.description,
				},

				{
					k.prefix .. k.run.key,
					"<cmd>AndroidRun<CR>",
					mode = k.run.modes,
					desc = k.run.description,
				},
			}
		end,
	},
}
