---------------------------------------------------------------------------
-- CODE ACTION PREVIEW
---------------------------------------------------------------------------
return {
	"aznhe21/actions-preview.nvim",

	keys = function()
		local ap = require("actions-preview")
		local k = require("config.keymaps").Actions

		return {
			{
				k.prefix .. k.codeAction.key,
				function()
					ap.code_actions()
				end,
				mode = k.codeAction.modes,
				desc = k.codeAction.description,
			},

			{
				k.prefix .. k.quickFix.key,
				function()
					vim.lsp.buf.code_action({
						context = {
							only = { "quickfix" },
						},
					})
				end,
				mode = k.quickFix.modes,
				desc = k.quickFix.description,
			},

			{
				k.prefix .. k.refactor.key,
				function()
					vim.lsp.buf.code_action({
						context = {
							only = { "refactor" },
						},
					})
				end,
				mode = k.refactor.modes,
				desc = k.refactor.description,
			},

			{
				k.prefix .. k.sourceAction.key,
				function()
					vim.lsp.buf.code_action({
						context = {
							only = { "source" },
						},
					})
				end,
				mode = k.sourceAction.modes,
				desc = k.sourceAction.description,
			},

			{
				k.prefix .. k.organizeImports.key,
				function()
					vim.lsp.buf.code_action({
						context = {
							only = { "source.organizeImports" },
						},
						apply = true,
					})
				end,
				mode = k.organizeImports.modes,
				desc = k.organizeImports.description,
			},
		}
	end,

	opts = {},
}
