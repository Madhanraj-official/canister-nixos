return {
	"okuuva/auto-save.nvim",
	event = { "InsertLeave", "TextChanged" },
	config = function()
		require("auto-save").setup({
			enabled = true,
		})
	end,
}
