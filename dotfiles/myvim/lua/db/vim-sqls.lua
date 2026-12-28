return { ---------------------------------------------------------------------------
	-- SQL LANGUAGE SERVER (OPTIONAL INTELLIGENCE)
	---------------------------------------------------------------------------
	{
		"nanotee/sqls.nvim",
		ft = { "sql" },

		config = function()
			require("lspconfig").sqls.setup({
				on_attach = function(client, bufnr)
					client.server_capabilities.documentFormattingProvider = false
				end,
			})
		end,
	},
}
