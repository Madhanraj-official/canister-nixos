return {
	"j-hui/fidget.nvim",

	keys = function()
		local k = require("config.keymaps").Fidget

		return {
			{
				k.prefix .. k.history.key,
				"<cmd>Fidget history<cr>",
				mode = k.history.modes,
				desc = k.history.description,
			},

			{
				k.prefix .. k.clear.key,
				"<cmd>Fidget clear<cr>",
				mode = k.clear.modes,
				desc = k.clear.description,
			},

			{
				k.prefix .. k.suppress.key,
				"<cmd>Fidget suppress<cr>",
				mode = k.suppress.modes,
				desc = k.suppress.description,
			},

			{
				k.prefix .. k.unsuppress.key,
				"<cmd>Fidget unsuppress<cr>",
				mode = k.unsuppress.modes,
				desc = k.unsuppress.description,
			},
		}
	end,

	opts = {},
}
