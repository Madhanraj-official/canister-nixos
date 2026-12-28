return
---------------------------------------------------------------------------
--  HASKELL TOOLING
---------------------------------------------------------------------------
{
	"mrcjkb/haskell-tools.nvim",
	ft = { "haskell", "lhaskell" },
	config = function()
		require("haskell-tools").setup({})
	end,
}
