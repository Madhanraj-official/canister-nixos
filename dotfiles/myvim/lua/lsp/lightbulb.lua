---------------------------------------------------------------------------
-- LIGHTBULB
---------------------------------------------------------------------------
return {
	"kosayoda/nvim-lightbulb",
	event = "LspAttach",

	keys = function()
		local k = require("config.keymaps").Lightbulb

		return {
			{
				k.prefix .. k.show.key,
				function()
					require("nvim-lightbulb").update_lightbulb()
				end,
				mode = k.show.modes,
				desc = k.show.description,
			},

			{
				k.prefix .. k.run.key,
				function()
					vim.lsp.buf.code_action()
				end,
				mode = k.run.modes,
				desc = k.run.description,
			},

			{
				k.prefix .. k.line_actions.key,
				function()
					vim.lsp.buf.code_action()
				end,
				mode = k.line_actions.modes,
				desc = k.line_actions.description,
			},

			{
				k.prefix .. k.toggle.key,
				function()
					vim.g.lightbulb_enabled = not vim.g.lightbulb_enabled
					require("nvim-lightbulb").update_lightbulb()
				end,
				mode = k.toggle.modes,
				desc = k.toggle.description,
			},
		}
	end,

	opts = {
		autocmd = {
			enabled = true,
		},

		-- recommended for modern LSP UX
		sign = {
			enabled = false,
		},

		virtual_text = {
			enabled = true,
			text = "💡",
		},
	},
}
