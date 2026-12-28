return {

	---------------------------------------------------------------------------
	--  WEB (HTML / CSS / UI)
	---------------------------------------------------------------------------
	{
		"mattn/emmet-vim",
		ft = {
			"html",
			"css",
			"javascriptreact",
			"typescriptreact",
		},
	},

	{
		"luckasRanarison/tailwind-tools.nvim",
		ft = {
			"html",
			"css",
			"javascriptreact",
			"typescriptreact",
		},
		config = function()
			require("tailwind-tools").setup()
		end,
	},
}
