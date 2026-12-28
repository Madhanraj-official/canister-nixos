---------------------------------------------------------------------------
-- LSP REFERENCE JUMPING (OPTIONAL ADD-ON)
---------------------------------------------------------------------------
return {
	"mawkler/refjump.nvim",

	event = "LspAttach",

	keys = function()
		local k = require("config.keymaps").RefJump

		return {
			{
				k.prefix .. k.jump.key,
				"<cmd>Refjump<cr>",
				mode = k.jump.modes,
				desc = k.jump.description,
			},

			{
				k.prefix .. k.open.key,
				function()
					require("refjump").open()
				end,
				mode = k.open.modes,
				desc = k.open.description,
			},
		}
	end,

	opts = {},
}
