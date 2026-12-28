return {
	---------------------------------------------------------------------------
	-- DIAGNOSTICS PANEL
	---------------------------------------------------------------------------
	{
		"folke/trouble.nvim",
		cmd = "Trouble",

		keys = function()
			local trouble = require("trouble")
			local k = require("config.keymaps").Trouble

			return {
				{
					k.prefix .. k.toggle.key,
					function()
						trouble.toggle()
					end,
					mode = k.toggle.modes,
					desc = k.toggle.description,
				},

				{
					k.prefix .. k.document_diagnostics.key,
					function()
						trouble.toggle("document_diagnostics")
					end,
					mode = k.document_diagnostics.modes,
					desc = k.document_diagnostics.description,
				},

				{
					k.prefix .. k.workspace_diagnostics.key,
					function()
						trouble.toggle("workspace_diagnostics")
					end,
					mode = k.workspace_diagnostics.modes,
					desc = k.workspace_diagnostics.description,
				},

				{
					k.prefix .. k.lsp_references.key,
					function()
						trouble.toggle("lsp_references")
					end,
					mode = k.lsp_references.modes,
					desc = k.lsp_references.description,
				},

				{
					k.prefix .. k.lsp_definitions.key,
					function()
						trouble.toggle("lsp_definitions")
					end,
					mode = k.lsp_definitions.modes,
					desc = k.lsp_definitions.description,
				},

				{
					k.prefix .. k.lsp_implementations.key,
					function()
						trouble.toggle("lsp_implementations")
					end,
					mode = k.lsp_implementations.modes,
					desc = k.lsp_implementations.description,
				},

				{
					k.prefix .. k.quickfix.key,
					function()
						trouble.toggle("quickfix")
					end,
					mode = k.quickfix.modes,
					desc = k.quickfix.description,
				},

				{
					k.prefix .. k.loclist.key,
					function()
						trouble.toggle("loclist")
					end,
					mode = k.loclist.modes,
					desc = k.loclist.description,
				},
			}
		end,

		opts = {},
	},
}
