return {
	"rizukirr/droid-nvim",

	cmd = {
		"DroidChat",
		"DroidExplain",
		"DroidRefactor",
	},

	keys = function()
		local k = require("config.keymaps").DroidAI

		return {
			{
				k.prefix .. k.chat.key,
				"<cmd>DroidChat<CR>",
				mode = k.chat.modes,
				desc = k.chat.description,
			},

			{
				k.prefix .. k.explain.key,
				"<cmd>DroidExplain<CR>",
				mode = k.explain.modes,
				desc = k.explain.description,
			},

			{
				k.prefix .. k.refactor.key,
				"<cmd>DroidRefactor<CR>",
				mode = k.refactor.modes,
				desc = k.refactor.description,
			},
		}
	end,
}
