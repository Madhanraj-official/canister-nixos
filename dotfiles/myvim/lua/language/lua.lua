---------------------------------------------------------------------------
--  LUA (NEOVIM DEV INTELLIGENCE)
---------------------------------------------------------------------------
return {
	"folke/lazydev.nvim",
	ft = "lua",
	config = function()
		require("lazydev").setup({
			library = {
				{ path = "LazyVim", words = { "LazyVim" } },
			},
		})
	end,
}
