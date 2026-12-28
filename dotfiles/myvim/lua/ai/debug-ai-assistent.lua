return {
	---------------------------------------------------------------------------
	--  DEBUG AI ASSISTANT
	---------------------------------------------------------------------------
	{
		"piersolenski/wtf.nvim",

		keys = function()
			local wtf = require("wtf")
			local k = require("config.keymaps").WTF

			return {
				{
					k.prefix .. k.debug.key,
					function()
						wtf.diagnose()
					end,
					mode = k.debug.modes,
					desc = k.debug.description,
				},

				{
					k.prefix .. k.fix.key,
					function()
						wtf.fix()
					end,
					mode = k.fix.modes,
					desc = k.fix.description,
				},

				{
					k.prefix .. k.search.key,
					function()
						wtf.search()
					end,
					mode = k.search.modes,
					desc = k.search.description,
				},

				{
					k.prefix .. k.popup.key,
					function()
						wtf.grep_history()
					end,
					mode = k.popup.modes,
					desc = k.popup.description,
				},
			}
		end,

		opts = {},
	},
}
