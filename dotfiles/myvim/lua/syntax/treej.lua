---------------------------------------------------------------------------
-- SPLIT / JOIN STRUCTURES
---------------------------------------------------------------------------
return {
	"Wansmer/treesj",
	keys = {
		{
			"<leader>m",
			function()
				require("treesj").toggle()
			end,
			desc = "Toggle split/join",
		},
	},
	config = function()
		require("treesj").setup({
			use_default_keymaps = false,
		})
	end,
}
