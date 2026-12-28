---------------------------------------------------------------------------
-- SIGNATURE HELP
---------------------------------------------------------------------------
return {
	"ray-x/lsp_signature.nvim",
	event = "LspAttach",

	keys = function()
		local sig = require("lsp_signature")
		local k = require("config.keymaps").SignatureHelp

		return {
			{
				k.prefix .. k.show.key,
				function()
					sig.on_attach()
				end,
				mode = k.show.modes,
				desc = k.show.description,
			},

			{
				k.prefix .. k.toggle.key,
				function()
					vim.g.lsp_signature_enabled = not vim.g.lsp_signature_enabled
				end,
				mode = k.toggle.modes,
				desc = k.toggle.description,
			},

			{
				k.prefix .. k.peek.key,
				function()
					vim.lsp.buf.signature_help()
				end,
				mode = k.peek.modes,
				desc = k.peek.description,
			},

			{
				k.prefix .. k.reload.key,
				function()
					require("lsp_signature").setup({})
				end,
				mode = k.reload.modes,
				desc = k.reload.description,
			},
		}
	end,

	opts = {
		hint_enable = false,
		floating_window = true,
		handler_opts = {
			border = "rounded",
		},
	},
}
