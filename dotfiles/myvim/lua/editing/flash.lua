return {

	---------------------------------------------------------------------------
	-- MODERN MOTION ENGINE (REPLACES LEAP)
	---------------------------------------------------------------------------
	{
		"folke/flash.nvim",
		event = "VeryLazy",

		keys = function()
			local flash = require("flash")
			local k = require("config.keymaps").Flash

			return {
				{
					k.prefix .. k.jump.key,
					function()
						flash.jump()
					end,
					mode = k.jump.modes,
					desc = k.jump.description,
				},

				{
					k.prefix .. k.treesitter.key,
					function()
						flash.treesitter()
					end,
					mode = k.treesitter.modes,
					desc = k.treesitter.description,
				},

				{
					k.prefix .. k.search.key,
					function()
						flash.jump({
							search = {
								mode = "search",
							},
						})
					end,
					mode = k.search.modes,
					desc = k.search.description,
				},

				{
					k.prefix .. k.remote.key,
					function()
						flash.remote()
					end,
					mode = k.remote.modes,
					desc = k.remote.description,
				},

				{
					k.prefix .. k.toggle.key,
					function()
						flash.toggle()
					end,
					mode = k.toggle.modes,
					desc = k.toggle.description,
				},
			}
		end,

		opts = {},
	},
}
