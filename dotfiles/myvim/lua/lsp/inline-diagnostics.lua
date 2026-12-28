return
---------------------------------------------------------------------------
-- INLINE DIAGNOSTICS
---------------------------------------------------------------------------
{
	"rachartier/tiny-inline-diagnostic.nvim",
	event = "LspAttach",
	priority = 1000,

	keys = function()
		local k = require("config.keymaps").Diagnostics

		return {
			{
				k.prefix .. k.openFloat.key,
				vim.diagnostic.open_float,
				mode = k.openFloat.modes,
				desc = k.openFloat.description,
			},

			{
				k.prefix .. k.next.key,
				function()
					vim.diagnostic.jump({ count = 1 })
				end,
				mode = k.next.modes,
				desc = k.next.description,
			},

			{
				k.prefix .. k.prev.key,
				function()
					vim.diagnostic.jump({ count = -1 })
				end,
				mode = k.prev.modes,
				desc = k.prev.description,
			},

			{
				k.prefix .. k.list.key,
				function()
					vim.diagnostic.setloclist()
				end,
				mode = k.list.modes,
				desc = k.list.description,
			},

			{
				k.prefix .. k.toggle.key,
				function()
					local cfg = vim.diagnostic.config() or {}

					vim.diagnostic.config({
						virtual_text = not (cfg.virtual_text == true),
					})
				end,
				mode = k.toggle.modes,
				desc = k.toggle.description,
			},
		}
	end,

	config = function()
		require("tiny-inline-diagnostic").setup()

		-- IMPORTANT: disable default virtual text (you already did this)
		vim.diagnostic.config({
			virtual_text = false,
		})
	end,
}
