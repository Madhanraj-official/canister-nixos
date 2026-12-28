return {

	---------------------------------------------------------------------------
	-- YANK HISTORY
	---------------------------------------------------------------------------
	{
		"gbprod/yanky.nvim",
		event = "VeryLazy",

		keys = function()
			local k = require("config.keymaps").Yanky

			return {
				------------------------------------------------------------------
				-- HISTORY
				------------------------------------------------------------------
				{
					k.prefix .. k.history.key,
					"<cmd>YankyRingHistory<CR>",
					mode = k.history.modes,
					desc = k.history.description,
				},

				------------------------------------------------------------------
				-- CYCLE HISTORY
				------------------------------------------------------------------
				{
					k.prefix .. k.next.key,
					"<cmd>YankyCycleForward<CR>",
					mode = k.next.modes,
					desc = k.next.description,
				},

				{
					k.prefix .. k.prev.key,
					"<cmd>YankyCycleBackward<CR>",
					mode = k.prev.modes,
					desc = k.prev.description,
				},

				------------------------------------------------------------------
				-- PUT
				------------------------------------------------------------------
				{
					k.prefix .. k.put_after.key,
					"<Plug>(YankyPutAfter)",
					mode = k.put_after.modes,
					desc = k.put_after.description,
				},

				{
					k.prefix .. k.put_before.key,
					"<Plug>(YankyPutBefore)",
					mode = k.put_before.modes,
					desc = k.put_before.description,
				},
			}
		end,

		opts = {},
	},
}
