return {

	---------------------------------------------------------------------------
	-- NONE-LS (LSP ENHANCER ONLY)
	---------------------------------------------------------------------------
	{
		"nvimtools/none-ls.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			local null_ls = require("null-ls")
			local k = require("config.keymaps").Lint

			vim.keymap.set(k.format.modes, k.prefix .. k.format.key, function()
				vim.lsp.buf.format({ async = true })
			end, { desc = k.format.description })
			null_ls.setup({
				sources = {

					-------------------------------------------------------------------
					-- CODE ACTIONS ONLY (safe use case)
					-------------------------------------------------------------------
					null_ls.builtins.code_actions.gitsigns,

					-------------------------------------------------------------------
					-- OPTIONAL: light diagnostics (ONLY if not conflicting with nvim-lint)
					-------------------------------------------------------------------
					-- null_ls.builtins.diagnostics.shellcheck,
					-- null_ls.builtins.diagnostics.markdownlint,
				},
			})
		end,
	},
}
