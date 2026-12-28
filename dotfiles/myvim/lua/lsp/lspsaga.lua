return {

	---------------------------------------------------------------------------
	-- CORE LSP UI
	---------------------------------------------------------------------------
	{
		"nvimdev/lspsaga.nvim",
		event = "LspAttach",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
		},
		opts = {
			ui = {
				border = "rounded",
			},
			lightbulb = {
				enable = false,
			},
			symbol_in_winbar = {
				enable = false,
			},
		},
	},
}
