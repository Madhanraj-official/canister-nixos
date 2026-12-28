return {

	---------------------------------------------------------------------------
	-- FORMATTING ENGINE (PRIMARY)
	---------------------------------------------------------------------------
	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		config = function()
			require("conform").setup({
				format_on_save = {
					timeout_ms = 1000,
					lsp_fallback = true,
				},

				formatters_by_ft = {
					javascript = { "prettier" },
					typescript = { "prettier" },
					json = { "prettier" },
					html = { "prettier" },
					css = { "prettier" },

					python = { "black" },
					rust = { "rustfmt" },
					go = { "gofumpt" },
					lua = { "stylua" },
					nix = { "alejandra" },
					terraform = { "terraform_fmt" },
				},
			})

			vim.keymap.set("n", "<leader>f", function()
				require("conform").format({ async = true })
			end, { desc = "Format buffer" })
		end,
	},
}
