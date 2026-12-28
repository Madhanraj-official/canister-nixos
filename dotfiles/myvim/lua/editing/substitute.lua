return {
	---------------------------------------------------------------------------
	-- SUBSTITUTION (better search/replace)
	---------------------------------------------------------------------------
	{
		"gbprod/substitute.nvim",

		keys = function()
			local substitute = require("substitute")
			local k = require("config.keymaps").Substitute

			return {
				{
					k.prefix .. k.operator.key,
					function()
						substitute.operator()
					end,
					mode = k.operator.modes,
					desc = k.operator.description,
				},

				{
					k.prefix .. k.line.key,
					function()
						substitute.line()
					end,
					mode = k.line.modes,
					desc = k.line.description,
				},

				{
					k.prefix .. k.eol.key,
					function()
						substitute.eol()
					end,
					mode = k.eol.modes,
					desc = k.eol.description,
				},

				{
					k.prefix .. k.visual.key,
					function()
						substitute.visual()
					end,
					mode = k.visual.modes,
					desc = k.visual.description,
				},
			}
		end,

		opts = {},
	},
}
