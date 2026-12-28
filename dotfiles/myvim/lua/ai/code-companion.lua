---------------------------------------------------------------------------
--  SINGLE AI AGENT BRAIN (CODECOMPANION ONLY)
---------------------------------------------------------------------------
return {
	"olimorris/codecompanion.nvim",
	config = function()
		require("codecompanion").setup({
			adapters = {
				openai = {},
				anthropic = {},
			},
		})
	end,
}
